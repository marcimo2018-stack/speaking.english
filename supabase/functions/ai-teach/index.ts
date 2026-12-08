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
    if (!lessonId) return json({ error: 'Informe lessonId.' }, 400);

    const { data: licao } = await admin.from('lessons').select('*').eq('id', lessonId).maybeSingle();
    if (!licao) return json({ error: 'Licao nao encontrada.' }, 404);

    const nivel = String(licao.cefr_level ?? 'a1').toLowerCase();
    const idiomaExplicacao = ['a1', 'a2'].includes(nivel) ? 'portugues' : 'ingles';

    const cfg = await loadConfig(admin);

    const sistema = [
      'Voce e um professor de ingles para brasileiros e escreve AULAS COMPLETAS, nao resumos.',
      'O aluno precisa APRENDER a regra antes de praticar. Seja explicito, concreto e util.',
      'Nivel CEFR: ' + nivel.toUpperCase() + '.',
      'Escreva objetivo, situacao, regra, contraste, pronuncia e resumo em ' + idiomaExplicacao + '.',
      'Exemplos sempre em ingles com traducao em portugues.',
      'NUNCA use apostrofo simples nas frases em ingles: escreva do not, I am, it is.',
      'Nao use acentos problematicos; escreva portugues simples e correto.',
      'Requisitos minimos: 10 exemplos, 5 erros de brasileiros com explicacao do porque, 5 situacoes de dia a dia, 3 itens de resumo.',
      'A tabela deve cobrir afirmativa, negativa e pergunta quando o topico for verbal.',
      'Responda SOMENTE JSON valido, sem markdown, neste formato exato:',
      '{"objetivo":"...","situacao":"...","regra":"...","formula":"...","tabela":{"colunas":["..."],"linhas":[["..."]]},"exemplos":[{"en":"...","pt":"..."}],"erros":[{"errado":"...","certo":"...","porque":"..."}],"diaadia":[{"contexto":"...","en":"...","pt":"..."}],"contraste":"...","pronuncia":"...","resumo":["...","...","..."]}'
    ].join('\n');

    const pedido = [
      'Escreva a aula completa desta licao.',
      'Titulo: ' + licao.title,
      'Descricao: ' + (licao.description ?? ''),
      'Objetivo comunicativo: ' + (licao.can_do ?? ''),
      'Resumo atual (insuficiente, use apenas como pista): ' + String(licao.structure_content ?? '').slice(0, 600),
      'Explique a regra passo a passo, mostre as formas, de exemplos variados e aponte erros tipicos.'
    ].join('\n');

    const texto = await callAI(cfg, {
      system: sistema,
      messages: [{ role: 'user', content: pedido }],
      json: true,
      temperature: 0.6,
      maxTokens: 4000
    });

    const dados = extrairJson(texto);
    if (!dados || !dados.regra) return json({ error: 'A IA nao retornou aula valida. Tente novamente ou troque o modelo.' }, 502);

    const aula = {
      objetivo: String(dados.objetivo ?? ''),
      situacao: String(dados.situacao ?? ''),
      regra: String(dados.regra ?? ''),
      formula: String(dados.formula ?? ''),
      tabela: dados.tabela?.linhas ? { colunas: dados.tabela.colunas ?? [], linhas: dados.tabela.linhas } : null,
      exemplos: Array.isArray(dados.exemplos) ? dados.exemplos.filter((e: any) => e?.en && e?.pt) : [],
      erros: Array.isArray(dados.erros) ? dados.erros.filter((e: any) => e?.certo) : [],
      diaadia: Array.isArray(dados.diaadia) ? dados.diaadia.filter((d: any) => d?.en) : [],
      contraste: String(dados.contraste ?? ''),
      pronuncia: String(dados.pronuncia ?? ''),
      resumo: Array.isArray(dados.resumo) ? dados.resumo.map((r: any) => String(r)) : []
    };

    return json({ ok: true, provider: cfg.provider, model: cfg.model, lessonTitle: licao.title, teach_content: aula });
  } catch (error) {
    return json({ error: String(error?.message ?? 'Erro interno.').slice(0, 300) }, 500);
  }
});