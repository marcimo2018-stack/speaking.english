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

function extrairJson(t: string) {
  const limpo = String(t).replace(/```json/gi, '').replace(/```/g, '').trim();
  try { return JSON.parse(limpo); } catch { const m = limpo.match(/\{[\s\S]*\}/); if (m) { try { return JSON.parse(m[0]); } catch { return null; } } return null; }
}

async function obterConfig(db: any) {
  const { data } = await db.from('ai_runtime_config').select('*').eq('id', 1).maybeSingle();
  if (data?.api_key_enc) return { provider: data.provider, model: data.model, baseUrl: data.base_url, apiKey: await decryptKey(data.api_key_enc) };
  const g = Deno.env.get('GEMINI_API_KEY');
  if (!g) throw new Error('Nenhuma chave configurada.');
  return { provider: 'gemini', model: Deno.env.get('GEMINI_MODEL') ?? 'gemini-2.5-flash', baseUrl: null, apiKey: g };
}

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: cors });
  if (req.method !== 'POST') return json({ error: 'Metodo nao permitido.' }, 405);

  try {
    const url = Deno.env.get('SUPABASE_URL')!;
    const anon = Deno.env.get('SUPABASE_ANON_KEY')!;
    const db = createClient(url, anon, { global: { headers: { Authorization: req.headers.get('Authorization') ?? '' } } });

    const { data: userData, error: userError } = await db.auth.getUser();
    if (userError || !userData?.user) return json({ error: 'Faca login.' }, 401);

    const body = await req.json();
    const cenario = String(body?.scenario ?? 'cafe');
    const nivel = String(body?.level ?? 'a1').toLowerCase();
    const audio = String(body?.audioBase64 ?? '');
    const mime = String(body?.mime ?? 'audio/wav');

    let studentText = String(body?.message ?? '').slice(0, 1500);

    if (audio) {
      const g = Deno.env.get('GEMINI_API_KEY');
      if (!g) return json({ error: 'Transcricao exige chave Gemini no servidor.' }, 400);
      const t = await callAI({ provider: 'gemini', model: Deno.env.get('GEMINI_MODEL') ?? 'gemini-2.5-flash', baseUrl: null, apiKey: g }, {
        system: 'Transcreva exatamente o que o aluno disse em ingles. Responda SOMENTE JSON: {"transcript":"..."}',
        messages: [{ role: 'user', content: 'Transcreva este audio.' }],
        audioBase64: audio, audioMime: mime, json: true, temperature: 0, maxTokens: 300
      });
      const d = extrairJson(t);
      studentText = String(d?.transcript ?? '').trim();
      if (!studentText) return json({ error: 'Nao entendi o audio. Tente de novo.' }, 400);
    }

    if (!studentText) return json({ error: 'Mensagem vazia.' }, 400);

    const cfg = await obterConfig(db);
    const rapido = /plus|max|thinking|pro$/i.test(cfg.model) && ['custom', 'openai', 'groq', 'deepseek'].includes(cfg.provider);
    const cfgUse = rapido ? { ...cfg, model: 'qwen3.8-flash' } : cfg;

    const sistema = [
      'Voce e um interlocutor numa simulacao de conversacao em ingles.',
      'Cenario: ' + cenario + '. Nivel do aluno: ' + nivel.toUpperCase() + '.',
      'Fique NO PERSONAGEM o tempo todo. Nunca explique gramatica nem saia do papel.',
      'Fale ingles natural, com contracoes e reducoes (I\'m, gonna, wanna).',
      'Respostas curtas: 1 a 3 frases. Sempre termine com uma pergunta ou gancho para o aluno continuar.',
      'Se o aluno errar, responda naturalmente como um nativo faria (sem corrigir explicitamente).'
    ].join('\n');

    const historico = Array.isArray(body?.history) ? body.history.slice(-8).map((h: any) => ({ role: h.role === 'assistant' ? 'assistant' : 'user', content: String(h.content ?? '') })) : [];
    const messages = [...historico, { role: 'user', content: studentText }];

    const reply = await callAI(cfgUse, { system: sistema, messages, temperature: 0.8, maxTokens: 400 });
    if (!reply) return json({ error: 'O modelo respondeu vazio.' }, 502);

    return json({ ok: true, reply, studentText });
  } catch (error) {
    return json({ error: String(error?.message ?? 'Erro interno.').slice(0, 300) }, 500);
  }
});