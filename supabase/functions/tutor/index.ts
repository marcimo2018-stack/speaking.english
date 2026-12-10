import { createClient } from 'npm:@supabase/supabase-js@2';
import { decryptKey, callAI } from '../_shared/ai.ts';

const cors = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS'
};

function json(p: unknown, s = 200) {
  return new Response(JSON.stringify(p), { status: s, headers: { ...cors, 'Content-Type': 'application/json' } });
}

async function obterConfig(db: any) {
  const { data } = await db.from('ai_runtime_config').select('*').eq('id', 1).maybeSingle();
  if (data?.api_key_enc) {
    return { provider: data.provider, model: data.model, baseUrl: data.base_url, apiKey: await decryptKey(data.api_key_enc) };
  }
  const fallback = Deno.env.get('GEMINI_API_KEY');
  if (!fallback) throw new Error('Nenhuma chave de IA configurada.');
  return { provider: 'gemini', model: Deno.env.get('GEMINI_MODEL') ?? 'gemini-2.5-flash', baseUrl: null, apiKey: fallback };
}

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: cors });
  if (req.method !== 'POST') return json({ error: 'Metodo nao permitido.' }, 405);

  try {
    const url = Deno.env.get('SUPABASE_URL')!;
    const anon = Deno.env.get('SUPABASE_ANON_KEY')!;
    const db = createClient(url, anon, { global: { headers: { Authorization: req.headers.get('Authorization') ?? '' } } });

    const { data: userData, error: userError } = await db.auth.getUser();
    if (userError || !userData?.user) return json({ error: 'Faca login para usar o tutor.' }, 401);

    const body = await req.json();
    const fonte = Array.isArray(body?.history) ? body.history : Array.isArray(body?.messages) ? body.messages : [];
    const mensagem = String(body?.message ?? body?.question ?? body?.prompt ?? (fonte.length ? fonte[fonte.length - 1]?.content : '') ?? '').slice(0, 2000);
    if (!mensagem) return json({ error: 'Mensagem vazia.' }, 400);

    const cfg = await obterConfig(db);
    const nivel = String(body?.context?.cefrLevel ?? body?.level ?? 'a1').toLowerCase();
    const tema = String(body?.context?.currentLesson?.title ?? body?.lessonTitle ?? '').slice(0, 200);
    const idioma = ['a1', 'a2'].includes(nivel) ? 'portugues' : 'ingles';

    const sistema = [
      'Voce e um tutor de ingles paciente e didatico para brasileiros.',
      'Nivel do aluno: ' + nivel.toUpperCase() + '. Responda em ' + idioma + '.',
      'Tema atual: ' + (tema || 'geral') + '.',
      'Explique com exemplos curtos em ingles e traducao em portugues.',
      'Seja conciso: no maximo 6 frases.'
    ].join('\n');

    const historico = fonte.slice(0, -1).slice(-6).map((h: any) => ({ role: h.role === 'assistant' ? 'assistant' : 'user', content: String(h.content ?? '') }));
    const messages = [...historico, { role: 'user', content: mensagem }];

    const rapido = /plus|max|thinking|pro$/i.test(cfg.model) && ['custom', 'openai', 'groq', 'deepseek'].includes(cfg.provider);
    const cfgRapido = rapido ? { ...cfg, model: 'qwen3.8-flash' } : cfg;

    let reply = await callAI(cfgRapido, { system: sistema, messages, temperature: 0.6, maxTokens: 2000 });

    if (!String(reply).trim()) {
      reply = await callAI(cfgRapido, { system: 'Responda em portugues, em ate 4 frases, como tutor de ingles.', messages: [{ role: 'user', content: mensagem }], temperature: 0.6, maxTokens: 2000 });
    }

    if (!String(reply).trim()) return json({ error: 'O modelo respondeu vazio duas vezes. Troque o modelo em Administracao.' }, 502);

    return json({ ok: true, reply, provider: cfgRapido.provider, model: cfgRapido.model });
  } catch (error) {
    return json({ error: String(error?.message ?? 'Erro interno.').slice(0, 300) }, 500);
  }
});