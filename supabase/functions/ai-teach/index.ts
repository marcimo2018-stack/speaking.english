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

const MIN = { exemplos: 14, erros: 7, diaadia: 7, vocabulario: 12, passos: 5, resumo: 4, checklist: 5 };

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
    const idioma = ['a1', 'a2'].includes(nivel) ? 'portugues' : 'ingles';
    const cfg = await loadConfig(admin);

    const contexto = [
      'LICAO: ' + licao.title,
      'NIVEL CEFR: ' + nivel.toUpperCase(),
      'DESCRICAO: ' + (licao.description ?? ''),
      'OBJETIVO COMUNICATIVO: ' + (licao.can_do ?? '')
    ].join('\n');

    const regras = [
      'Voce e um professor de ingles para brasileiros escrevendo uma AULA LONGA E COMPLETA.',
      'O aluno NUNCA viu este assunto. Explique do zero, sem pressupor conhecimento.',
      'Escreva as explicacoes em ' + idioma + '. Exemplos em ingles com traducao em portugues.',
      'PROIBIDO apostrofo simples em ingles: escreva do not, I am, it is, she is.',
      'PROIBIDO respostas de uma linha. Cada explicacao deve ter 2 a 4 frases.',
      'Use portugues simples, sem caracteres problemáticos.',
      'Responda SOMENTE JSON valido, sem markdown.'
    ].join('\n');

    async function passe(sistema: string, pedido: string, maxTokens: number) {
      const texto = await callAI(cfg, {
        system: sistema + '\n\n' + contexto,
        messages: [{ role: 'user', content: pedido }],
        json: true,
        temperature: 0.7,
        maxTokens
      });
      return extrairJson(texto) ?? {};
    }

    const p1 = await passe(
      regras + '\nPARTE 1 de 3: fundamentos e mecanismo da regra.',
      'Produza JSON: {"objetivo":"3 a 4 frases dizendo para que serve e quando usar","situacao":"4 a 6 frases descrevendo uma cena real em que o aluno precisaria disso","regra":"6 a 10 frases explicando a logica da estrutura, comparando com o portugues","formula":"a formula da estrutura em texto","passos":[{"titulo":"...","texto":"3 frases"}],"tabela":{"colunas":["..."],"linhas":[["..."]]}}\nGere exatamente 5 passos numerados cobrindo: escolher a forma, montar a afirmativa, montar a negativa, montar a pergunta, resposta curta. A tabela deve ter no minimo 5 linhas cobrindo todas as pessoas ou formas.',
      3200
    );

    const p2 = await passe(
      regras + '\nPARTE 2 de 3: exemplos, uso real e vocabulario.',
      'Produza JSON: {"exemplos":[{"en":"...","pt":"..."}],"diaadia":[{"contexto":"...","en":"...","pt":"..."}],"vocabulario":[{"en":"...","pt":"...","exemplo":"..."}]}\nGere exatamente 14 exemplos variando sujeito, tempo e contexto. Gere exatamente 7 situacoes de dia a dia com contextos como trabalho, viagem, WhatsApp, reuniao, compras, saude, estudo. Gere exatamente 12 palavras ou expressoes uteis para este tema, cada uma com uma frase de exemplo em ingles.',
      3400
    );

    const p3 = await passe(
      regras + '\nPARTE 3 de 3: erros, contrastes, pronuncia e fixacao.',
      'Produza JSON: {"erros":[{"errado":"...","certo":"...","porque":"2 a 3 frases explicando a causa do erro"}],"contraste":"4 a 6 frases comparando com a estrutura mais confundida","pronuncia":"3 a 5 frases sobre sons, ligacoes e ritmo","resumo":["4 frases curtas de fixacao"],"checklist":["5 perguntas de autoavaliacao que o aluno deve conseguir responder"]}\nGere exatamente 7 erros tipicos de brasileiros. Nao repita o mesmo tipo de erro.',
      3200
    );

    const aula: any = {
      objetivo: String(p1.objetivo ?? ''),
      situacao: String(p1.situacao ?? ''),
      regra: String(p1.regra ?? ''),
      formula: String(p1.formula ?? ''),
      passos: Array.isArray(p1.passos) ? p1.passos.filter((x: any) => x?.texto) : [],
      tabela: p1.tabela?.linhas ? { colunas: p1.tabela.colunas ?? [], linhas: p1.tabela.linhas } : null,
      exemplos: Array.isArray(p2.exemplos) ? p2.exemplos.filter((x: any) => x?.en && x?.pt) : [],
      diaadia: Array.isArray(p2.diaadia) ? p2.diaadia.filter((x: any) => x?.en) : [],
      vocabulario: Array.isArray(p2.vocabulario) ? p2.vocabulario.filter((x: any) => x?.en && x?.pt) : [],
      erros: Array.isArray(p3.erros) ? p3.erros.filter((x: any) => x?.certo) : [],
      contraste: String(p3.contraste ?? ''),
      pronuncia: String(p3.pronuncia ?? ''),
      resumo: Array.isArray(p3.resumo) ? p3.resumo.map((x: any) => String(x)) : [],
      checklist: Array.isArray(p3.checklist) ? p3.checklist.map((x: any) => String(x)) : []
    };

    const faltas: string[] = [];
    if (aula.exemplos.length < MIN.exemplos) faltas.push('exemplos');
    if (aula.diaadia.length < MIN.diaadia) faltas.push('diaadia');
    if (aula.vocabulario.length < MIN.vocabulario) faltas.push('vocabulario');
    if (aula.erros.length < MIN.erros) faltas.push('erros');

    if (faltas.length) {
      const reforco = await passe(
        regras + '\nREFORCO: complete apenas o que faltou, sem repetir o que ja existe.',
        'Produza JSON com as chaves: ' + faltas.join(', ') + '.\n' +
        faltas.map((k) => k + ': gere ' + (MIN as any)[k] + ' itens novos e diferentes.').join('\n') +
        '\nFormatos: exemplos [{en,pt}], diaadia [{contexto,en,pt}], vocabulario [{en,pt,exemplo}], erros [{errado,certo,porque}].\n' +
        'Ja existentes (nao repita): ' + JSON.stringify(faltas.reduce((acc: any, k) => { acc[k] = aula[k].slice(0, 6); return acc; }, {})).slice(0, 1200),
        3000
      );

      for (const chave of faltas) {
        const novos = Array.isArray(reforco[chave]) ? reforco[chave] : [];
        const vistos = new Set(aula[chave].map((x: any) => String(x.en ?? x.certo ?? '').toLowerCase()));
        for (const item of novos) {
          const chaveUnica = String(item?.en ?? item?.certo ?? '').toLowerCase();
          if (chaveUnica && !vistos.has(chaveUnica)) { aula[chave].push(item); vistos.add(chaveUnica); }
        }
      }
    }

    const contagem = {
      exemplos: aula.exemplos.length,
      diaadia: aula.diaadia.length,
      vocabulario: aula.vocabulario.length,
      erros: aula.erros.length,
      passos: aula.passos.length,
      tabela: aula.tabela?.linhas?.length ?? 0,
      resumo: aula.resumo.length,
      checklist: aula.checklist.length
    };

    if (!aula.regra) return json({ error: 'A IA nao entregou a regra. Tente novamente ou troque o modelo.' }, 502);

    return json({ ok: true, provider: cfg.provider, model: cfg.model, lessonTitle: licao.title, teach_content: aula, contagem });
  } catch (error) {
    return json({ error: String(error?.message ?? 'Erro interno.').slice(0, 300) }, 500);
  }
});