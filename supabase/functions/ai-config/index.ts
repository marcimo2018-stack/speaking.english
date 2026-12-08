import { createClient } from 'npm:@supabase/supabase-js@2';
import { encryptKey, loadConfig, callAI } from '../_shared/ai.ts';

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

    if (action === 'set' || action === 'test') {
      const provider = String(body?.provider ?? 'gemini');
      const model = String(body?.model ?? 'gemini-2.5-flash');
      const baseUrl = body?.baseUrl ? String(body.baseUrl) : null;
      const apiKey = String(body?.apiKey ?? '');

      if (!apiKey) return json({ error: 'Informe a chave.' }, 400);

      try {
        const reply = await callAI({ provider, model, baseUrl, apiKey }, {
          system: 'Responda apenas OK.',
          messages: [{ role: 'user', content: 'teste' }],
          maxTokens: 20
        });
        if (!reply) throw new Error('Resposta vazia.');
      } catch (error) {
        return json({ error: 'Chave ou modelo invalido: ' + String(error?.message ?? '').slice(0, 200) }, 400);
      }

      if (action === 'test') return json({ ok: true, valid: true });

      const enc = await encryptKey(apiKey);
      const hint = apiKey.slice(-4);

      const { error } = await admin.from('ai_settings').upsert({
        id: 1, provider, model, base_url: baseUrl, api_key_enc: enc, key_hint: hint,
        updated_by: userData.user.id, updated_at: new Date().toISOString()
      });

      if (error) return json({ error: error.message }, 500);
      return json({ ok: true, config: { provider, model, base_url: baseUrl, key_hint: hint } });
    }

    if (action === 'status') {
      try {
        const cfg = await loadConfig(admin);
        return json({ ok: true, provider: cfg.provider, model: cfg.model, source: 'ok' });
      } catch (error) {
        return json({ ok: false, error: String(error?.message ?? '') });
      }
    }

    return json({ error: 'Acao desconhecida.' }, 400);
  } catch (error) {
    return json({ error: String(error?.message ?? 'Erro interno.') }, 500);
  }
});