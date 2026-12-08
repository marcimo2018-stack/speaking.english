import { createClient } from 'npm:@supabase/supabase-js@2';
import { decryptKey, callAI } from '../_shared/ai.ts';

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
    const authHeader = req.headers.get('Authorization') ?? '';

    const db = createClient(url, anon, { global: { headers: { Authorization: authHeader } } });

    const { data: userData, error: userError } = await db.auth.getUser();
    if (userError || !userData?.user) return json({ error: 'Faca login.' }, 401);

    const { data: adminRow } = await db.from('admin_users').select('user_id').eq('user_id', userData.user.id).maybeSingle();
    if (!adminRow) return json({ error: 'Apenas administradores.' }, 403);

    const body = await req.json();
    const mode = String(body?.mode ?? 'sentences');
    const topico = String(body?.topic ?? '').slice(0, 300);
    const nivel = String(body?.level ?? 'a1').toLowerCase();
    const quantidade = Math.max(1, Math.min(30, Number(body?.quantity) || 8));
    const tituloLicao = String(body?.lessonTitle ?? '').slice(0, 200);

    if (!topico) return json({ error: 'Informe o topico.' }, 400);

    const cfg = await obterConfig(db);
    const usaPortugues = ['a1', 'a2'].includes(nivel);

    const regras = [
      'Voce cria material de estudo de ingles para brasileiros, alinhado ao CEFR.',
      'Nivel alvo: ' + nivel.toUpperCase() + '.',
      'NUNCA use apostrofo simples nas frases em ingles: use do not, I am, it is.',
      'Frases em ingles com 3 a 14 palavras, naturais e corretas.',
      'Traducoes em portugues naturais.',
      'hint e dica de pronuncia aproximada em portugues (opcional).'
    ].join('\n');

    let sistema = '';
    let pedido = '';

    if (mode === 'lesson') {
      sistema = regras + '\n' + [
        'Crie uma LICAO COMPLETA.',
        'input_content: dialogo ou texto curto em ingles (4 a 8 linhas).',
        'structure_content: explicacao do ponto gramatical e vocabulario. ' + (usaPortugues ? 'Em portugues com exemplos em ingles.' : 'Em ingles.'),
        'explanation_pt: resumo de 1 a 2 frases em portugues.',
        'can_do: objetivo comunicativo curto.',
        'Responda somente JSON: {"lesson":{"title":"...","description":"...","can_do":"...","input_content":"...","structure_content":"...","explanation_pt":"..."},"sentences":[{"pt":"...","en":"...","hint":"..."}]}'
      ].join('\n');
      pedido = 'Crie uma licao completa sobre: ' + topico + '. Inclua ' + quantidade + ' frases de pratica variadas.';
    } else {
      sistema = regras + '\nResponda somente JSON: {"sentences":[{"pt":"...","en":"...","hint":"..."}]}';
      pedido = 'Licao: ' + tituloLicao + '. Gere ' + quantidade + ' frases sobre: ' + topico + '. Varie sujeito, tempo e vocabulario.';
    }

    const texto = await callAI(cfg, {
      system: sistema,
      messages: [{ role: 'user', content: pedido }],
      json: true,
      temperature: 0.8,
      maxTokens: mode === 'lesson' ? 3500 : 2200
    });

    const dados = extrairJson(texto);
    if (!dados) return json({ error: 'A IA nao retornou JSON valido.' }, 502);

    const frases = (Array.isArray(dados?.sentences) ? dados.sentences : [])
      .filter((f: any) => f?.pt && f?.en)
      .map((f: any) => ({ pt: String(f.pt).trim(), en: String(f.en).trim(), hint: String(f.hint ?? '').trim() }))
      .filter((f: any) => !f.en.includes("'") && f.en.split(/\s+/).length >= 2);

    if (!frases.length) return json({ error: 'Nenhuma frase valida retornada.' }, 502);

    if (mode === 'lesson') {
      const l = dados?.lesson ?? {};
      if (!l.title) return json({ error: 'Licao incompleta retornada.' }, 502);
      return json({
        ok: true, provider: cfg.provider, model: cfg.model,
        lesson: {
          title: String(l.title).slice(0, 160),
          description: String(l.description ?? '').slice(0, 400),
          can_do: String(l.can_do ?? '').slice(0, 300),
          input_content: String(l.input_content ?? ''),
          structure_content: String(l.structure_content ?? ''),
          explanation_pt: String(l.explanation_pt ?? '').slice(0, 500)
        },
        sentences: frases
      });
    }

    return json({ ok: true, provider: cfg.provider, model: cfg.model, sentences: frases });
  } catch (error) {
    return json({ error: String(error?.message ?? 'Erro interno.').slice(0, 300) }, 500);
  }
});