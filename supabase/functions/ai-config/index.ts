import { createClient } from 'npm:@supabase/supabase-js@2';
import { encryptKey, callAI } from '../_shared/ai.ts';

const cors = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS'
};

function json(payload: unknown, status = 200) {
  return new Response(JSON.stringify(payload), { status, headers: { ...cors, 'Content-Type': 'application/json' } });
}

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: cors });
  if (req.method !== 'POST') return json({ error: 'Metodo nao permitido.' }, 405);

  try {
    const url = Deno.env.get('SUPABASE_URL')!;
    const anon = Deno.env.get('SUPABASE_ANON_KEY')!;
    const service = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;
    const authHeader = req.headers.get('Authorization') ?? '';

    const userClient = createClient(url, anon, { global: { headers: { Authorization: authHeader } } });
    const { data: userData, error: userError } = await userClient.auth.getUser();
    if (userError || !userData?.user) return json({ error: 'Faca login.' }, 401);

    const admin = createClient(url, service);
    const { data: adminRow } = await admin.from('admin_users').select('user_id').eq('user_id', userData.user.id).maybeSingle();
    if (!adminRow) return json({ error: 'Apenas administradores.' }, 403);

    const body = await req.json();
    const action = String(body?.action ?? 'get');

    if (action === 'get') {
      const { data } = await admin.from('ai_settings').select('provider, model, base_url, key_hint, updated_at').eq('id', 1).maybeSingle();
      return json({ ok: true, config: data ?? null });
    }

    if (action === 'clear') {
      await admin.from('ai_settings').upsert({ id: 1, provider: 'gemini', model: 'gemini-2.5-flash', base_url: null, api_key_enc: null, key_hint: null, updated_by: userData.user.id, updated_at: new Date().toISOString() });
      return json({ ok: true });
    }

    if (action === 'models') {
      const provider = String(body?.provider ?? 'gemini');
      const baseUrl = body?.baseUrl ? String(body.baseUrl).trim().replace(/\/$/, '') : null;
      const apiKey = String(body?.apiKey ?? '').trim();
      if (!apiKey) return json({ error: 'Informe a chave para listar modelos.' }, 400);

      try {
        let lista: string[] = [];

        if (provider === 'gemini') {
          const res = await fetch('https://generativelanguage.googleapis.com/v1beta/models?key=' + apiKey);
          if (!res.ok) return json({ error: 'HTTP ' + res.status + ': ' + (await res.text()).slice(0, 200) }, 400);
          const data = await res.json();
          lista = (data?.models ?? []).map((m: any) => String(m.name ?? '').replace('models/', ''));
        } else if (provider === 'anthropic') {
          const res = await fetch((baseUrl || 'https://api.anthropic.com/v1') + '/models', {
            headers: { 'x-api-key': apiKey, 'anthropic-version': '2023-06-01' }
          });
          if (!res.ok) return json({ error: 'HTTP ' + res.status + ': ' + (await res.text()).slice(0, 200) }, 400);
          const data = await res.json();
          lista = (data?.data ?? []).map((m: any) => String(m.id ?? ''));
        } else {
          const base = baseUrl || (provider === 'openai' ? 'https://api.openai.com/v1' : provider === 'groq' ? 'https://api.groq.com/openai/v1' : 'https://api.deepseek.com/v1');
          const res = await fetch(base + '/models', { headers: { Authorization: 'Bearer ' + apiKey } });
          if (!res.ok) return json({ error: 'HTTP ' + res.status + ': ' + (await res.text()).slice(0, 200) }, 400);
          const data = await res.json();
          lista = (data?.data ?? data?.models ?? []).map((m: any) => String(m.id ?? m.name ?? ''));
        }

        lista = lista.filter(Boolean).sort();
        return json({ ok: true, models: lista });
      } catch (error) {
        return json({ error: String(error?.message ?? 'Falha ao listar').slice(0, 300) }, 400);
      }
    }
    if (action === 'set' || action === 'test') {
      const provider = String(body?.provider ?? 'gemini');
      const model = String(body?.model ?? '').trim();
      const baseUrl = body?.baseUrl ? String(body.baseUrl).trim() : null;
      const apiKey = String(body?.apiKey ?? '').trim();

      if (!apiKey) return json({ error: 'Informe a chave.' }, 400);
      if (!model) return json({ error: 'Informe o nome do modelo.' }, 400);
      if ((provider === 'custom' || provider === 'groq' || provider === 'deepseek') && !baseUrl && provider === 'custom') {
        return json({ error: 'Provedor custom exige Base URL.' }, 400);
      }

      try {
        const reply = await callAI({ provider, model, baseUrl, apiKey }, {
          system: 'Responda apenas a palavra OK.',
          messages: [{ role: 'user', content: 'Responda OK.' }],
          maxTokens: 512,
          temperature: 0
        });

        if (!String(reply).trim()) {
          return json({ error: 'O modelo respondeu vazio. Verifique o nome do modelo. Se for um modelo de raciocinio, tente a versao instruct ou plus.' }, 400);
        }

        if (action === 'test') return json({ ok: true, valid: true, resposta: String(reply).slice(0, 120) });
      } catch (error) {
        return json({ error: String(error?.message ?? 'Falha').slice(0, 400) }, 400);
      }

      const enc = await encryptKey(apiKey);
      const hint = apiKey.slice(-4);

      const { error } = await admin.from('ai_settings').upsert({
        id: 1, provider, model, base_url: baseUrl, api_key_enc: enc, key_hint: hint,
        updated_by: userData.user.id, updated_at: new Date().toISOString()
      });

      if (error) return json({ error: error.message }, 500);
      return json({ ok: true, config: { provider, model, base_url: baseUrl, key_hint: hint } });
    }

    return json({ error: 'Acao desconhecida.' }, 400);
  } catch (error) {
    return json({ error: String(error?.message ?? 'Erro interno.') }, 500);
  }
});