import { createClient } from 'npm:@supabase/supabase-js@2';
import { loadConfig, callAI } from '../_shared/ai.ts';

const cors = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS'
};

function json(payload: unknown, status = 200) {
  return new Response(JSON.stringify(payload), { status, headers: { ...cors, 'Content-Type': 'application/json' } });
}

function extrairJson(texto: string) {
  const limpo = String(texto).replace(/\u0060{3}json/gi, '').replace(/\u0060{3}/g, '').replace(/\u0060/g, '').trim();
  try { return JSON.parse(limpo); } catch {
    const m = limpo.match(/\{[\s\S]*\}/);
    if (m) { try { return JSON.parse(m[0]); } catch { return null; } }
    return null;
  }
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
    const topico = String(body?.topic ?? '').slice(0, 300);
    const nivel = String(body?.level ?? 'a1').toLowerCase();
    const quantidade = Math.max(1, Math.min(30, Number(body?.quantity) || 8));
    const tituloLicao = String(body?.lessonTitle ?? '').slice(0, 200);

    if (!topico) return json({ error: 'Informe o topico.' }, 400);

    const cfg = await loadConfig(admin);

    const sistema = [
      'Voce cria material de estudo de ingles para brasileiros, alinhado ao CEFR.',
      'Nivel alvo: ' + nivel.toUpperCase() + '.',
      'Licao: ' + tituloLicao + '.',
      'Gere frases naturais, gramaticalmente corretas e adequadas ao nivel.',
      'NUNCA use apostrofo simples nas frases em ingles (use do not, I am, it is).',
      'Cada frase em ingles deve ter de 3 a 14 palavras.',
      'A traducao em portugues deve ser natural, sem acentos problematicos.',
      'hint e uma dica de pronuncia aproximada em portugues (opcional).',
      'Responda somente JSON valido no formato: {"sentences":[{"pt":"...","en":"...","hint":"..."}]}'
    ].join('\n');

    const pedido = 'Gere ' + quantidade + ' frases sobre: ' + topico + '. Variacao de sujeito, tempo e vocabulario. Sem repetir frases.';

    const texto = await callAI(cfg, {
      system: sistema,
      messages: [{ role: 'user', content: pedido }],
      json: true,
      temperature: 0.8,
      maxTokens: 2200
    });

    const dados = extrairJson(texto);
    const bruto = Array.isArray(dados?.sentences) ? dados.sentences : [];

    const frases = bruto
      .filter((f: any) => f?.pt && f?.en)
      .map((f: any) => ({ pt: String(f.pt).trim(), en: String(f.en).trim(), hint: String(f.hint ?? '').trim() }))
      .filter((f: any) => !f.en.includes("'") && f.en.split(/\s+/).length >= 2);

    if (!frases.length) return json({ error: 'A IA nao retornou frases validas. Tente outro topico ou modelo.' }, 502);

    return json({ ok: true, provider: cfg.provider, model: cfg.model, sentences: frases });
  } catch (error) {
    return json({ error: String(error?.message ?? 'Erro interno.').slice(0, 300) }, 500);
  }
});