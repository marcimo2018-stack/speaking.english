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
    const lessonId = String(body?.lessonId ?? '');
    const passe = Number(body?.pass ?? 1);
    if (!lessonId) return json({ error: 'Informe lessonId.' }, 400);

    const { data: licao } = await admin.from('lessons').select('*').eq('id', lessonId).maybeSingle();
    if (!licao) return json({ error: 'Licao nao encontrada.' }, 404);

    const nivel = String(licao.cefr_level ?? 'a1').toLowerCase();
    const idioma = ['a1', 'a2'].includes(nivel) ? 'portugues' : 'ingles';
    const cfg = await loadConfig(admin);

    const contexto = [
      'LICAO: ' + licao.title,
      'NIVEL CEFR: ' + nivel.toUpperCase(),
      'DESCRICAO: ' + (licao.description ?? ''),
      'OBJETIVO: ' + (licao.can_do ?? '')
    ].join('\n');

    const regras = [
      'Voce e um professor de ingles para brasileiros escrevendo uma AULA LONGA.',
      'O aluno nunca viu este assunto. Explique do zero.',
      'Explicacoes em ' + idioma + '. Exemplos em ingles com traducao em portugues.',
      'PROIBIDO apostrofo simples em ingles: use do not, I am, it is.',
      'PROIBIDO frases de uma linha. Cada explicacao tem 2 a 4 frases.',
      'Responda SOMENTE JSON valido, sem markdown.'
    ].join('\n');

    let pedido = '';
    let tokens = 2600;

    if (passe === 1) {
      pedido = 'Produza JSON: {"objetivo":"3 a 4 frases","situacao":"4 a 6 frases de uma cena real","regra":"6 a 10 frases explicando a logica e comparando com o portugues","formula":"formula da estrutura","passos":[{"titulo":"...","texto":"3 frases"}],"tabela":{"colunas":["..."],"linhas":[["..."]]}}\nGere exatamente 5 passos: escolher a forma, afirmativa, negativa, pergunta, resposta curta. Tabela com no minimo 5 linhas.';
    } else if (passe === 2) {
      pedido = 'Produza JSON: {"exemplos":[{"en":"...","pt":"..."}],"diaadia":[{"contexto":"...","en":"...","pt":"..."}],"vocabulario":[{"en":"...","pt":"...","exemplo":"..."}]}\nGere exatamente 14 exemplos variados, 7 situacoes reais (trabalho, viagem, WhatsApp, reuniao, compras, saude, estudo) e 12 palavras uteis com frase de exemplo.';
      tokens = 3000;
    } else {
      pedido = 'Produza JSON: {"erros":[{"errado":"...","certo":"...","porque":"2 a 3 frases"}],"contraste":"4 a 6 frases comparando com a estrutura mais confundida","pronuncia":"3 a 5 frases sobre sons e ritmo","resumo":["4 frases curtas"],"checklist":["5 perguntas de autoavaliacao"]}\nGere exatamente 7 erros tipicos de brasileiros, sem repetir o mesmo tipo.';
    }

    const texto = await callAI(cfg, {
      system: regras + '\n\n' + contexto,
      messages: [{ role: 'user', content: pedido }],
      json: true,
      temperature: 0.7,
      maxTokens: tokens
    });

    const parte = extrairJson(texto);
    if (!parte) return json({ error: 'Parte ' + passe + ': a IA nao retornou JSON valido. Tente novamente.' }, 502);

    return json({ ok: true, pass: passe, provider: cfg.provider, model: cfg.model, lessonTitle: licao.title, parte });
  } catch (error) {
    return json({ error: String(error?.message ?? 'Erro interno.').slice(0, 300) }, 500);
  }
});