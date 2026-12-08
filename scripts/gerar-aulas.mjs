import { readFileSync, writeFileSync, mkdirSync, existsSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));
const root = join(here, '..');
const outDir = join(root, 'supabase', 'gerados');

function lerEnv() {
  const out = {};
  for (const linha of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
    const m = linha.match(/^([A-Za-z0-9_]+)=(.*)$/);
    if (m) out[m[1]] = m[2].trim();
  }
  return out;
}

const env = lerEnv();
const SUPA = env.VITE_SUPABASE_URL;
const ANON = env.VITE_SUPABASE_ANON_KEY;
const KEY = env.VITE_GEMINI_API_KEY;
const MODEL = env.VITE_GEMINI_MODEL || 'gemini-2.5-flash';

if (!SUPA || !ANON) throw new Error('Supabase ausente no .env');
if (!KEY) throw new Error('VITE_GEMINI_API_KEY ausente no .env');

const args = { nivel: null, limite: 0, forcar: false, id: null };
for (let i = 2; i < process.argv.length; i += 1) {
  const a = process.argv[i];
  if (a === '--forcar') args.forcar = true;
  else if (a === '--nivel') args.nivel = process.argv[++i];
  else if (a === '--limite') args.limite = Number(process.argv[++i]) || 0;
  else if (a === '--id') args.id = process.argv[++i];
}

const headers = { apikey: ANON, Authorization: 'Bearer ' + ANON };

function dormir(ms) { return new Promise((r) => setTimeout(r, ms)); }

function extrairJson(texto) {
  const limpo = String(texto).replace(/```json/gi, '').replace(/```/g, '').trim();
  try { return JSON.parse(limpo); } catch {
    const m = limpo.match(/\{[\s\S]*\}/);
    if (m) { try { return JSON.parse(m[0]); } catch { return null; } }
    return null;
  }
}

async function gemini(sistema, pedido, tokens) {
  const modelos = [MODEL, 'gemini-2.0-flash', 'gemini-flash-latest'];
  let ultimo = '';

  for (const modelo of modelos) {
    for (let tentativa = 0; tentativa < 3; tentativa += 1) {
      const res = await fetch(
        'https://generativelanguage.googleapis.com/v1beta/models/' + modelo + ':generateContent?key=' + KEY,
        {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            systemInstruction: { parts: [{ text: sistema }] },
            contents: [{ role: 'user', parts: [{ text: pedido }] }],
            generationConfig: { temperature: 0.75, maxOutputTokens: tokens, responseMimeType: 'application/json' }
          })
        }
      );

      if (res.ok) {
        const data = await res.json();
        const texto = (data?.candidates?.[0]?.content?.parts ?? []).map((p) => p?.text ?? '').join('');
        const json = extrairJson(texto);
        if (json) return json;
        ultimo = 'JSON invalido em ' + modelo;
        break;
      }

      ultimo = 'HTTP ' + res.status + ' em ' + modelo + ': ' + (await res.text()).slice(0, 160);
      if (![429, 500, 502, 503, 504].includes(res.status)) break;
      await dormir(1500 * (tentativa + 1));
    }
  }

  throw new Error(ultimo || 'falha na chamada');
}

function contexto(licao) {
  const nivel = String(licao.cefr_level ?? 'a1').toLowerCase();
  const idioma = ['a1', 'a2'].includes(nivel) ? 'portugues' : 'ingles';

  const regras = [
    'Voce e um professor de ingles para brasileiros escrevendo uma AULA LONGA E COMPLETA.',
    'O aluno nunca viu este assunto. Explique do zero, sem pressupor conhecimento.',
    'Escreva as explicacoes em ' + idioma + '. Exemplos em ingles com traducao em portugues.',
    'PROIBIDO apostrofo simples em ingles: escreva do not, I am, it is, she is.',
    'PROIBIDO respostas de uma linha. Cada explicacao tem 2 a 4 frases.',
    'Portugues simples, sem acentos problematicos.',
    'Responda SOMENTE JSON valido, sem markdown.',
    '',
    'LICAO: ' + licao.title,
    'NIVEL: ' + nivel.toUpperCase(),
    'DESCRICAO: ' + (licao.description ?? ''),
    'OBJETIVO: ' + (licao.can_do ?? '')
  ].join('\n');

  return regras;
}

async function gerarAula(licao) {
  const sistema = contexto(licao);

  const p1 = await gemini(sistema,
    'Produza JSON: {"objetivo":"3 a 4 frases sobre para que serve","situacao":"4 a 6 frases de uma cena real","regra":"6 a 10 frases explicando a logica e comparando com o portugues","formula":"a formula da estrutura","passos":[{"titulo":"...","texto":"3 frases"}],"tabela":{"colunas":["..."],"linhas":[["..."]]}}\nGere exatamente 5 passos: escolher a forma, afirmativa, negativa, pergunta, resposta curta. Tabela com no minimo 5 linhas.',
    3000);

  const p2 = await gemini(sistema,
    'Produza JSON: {"exemplos":[{"en":"...","pt":"..."}],"diaadia":[{"contexto":"...","en":"...","pt":"..."}],"vocabulario":[{"en":"...","pt":"...","exemplo":"..."}]}\nGere exatamente 14 exemplos variados, 7 situacoes reais (trabalho, viagem, WhatsApp, reuniao, compras, saude, estudo) e 12 palavras uteis com frase de exemplo.',
    3200);

  const p3 = await gemini(sistema,
    'Produza JSON: {"erros":[{"errado":"...","certo":"...","porque":"2 a 3 frases"}],"contraste":"4 a 6 frases comparando com a estrutura mais confundida","pronuncia":"3 a 5 frases sobre sons e ritmo","resumo":["4 frases curtas"],"checklist":["5 perguntas de autoavaliacao"]}\nGere exatamente 7 erros tipicos de brasileiros, sem repetir o mesmo tipo.',
    3000);

  return {
    objetivo: String(p1.objetivo ?? ''),
    situacao: String(p1.situacao ?? ''),
    regra: String(p1.regra ?? ''),
    formula: String(p1.formula ?? ''),
    passos: Array.isArray(p1.passos) ? p1.passos.filter((x) => x?.texto) : [],
    tabela: p1.tabela?.linhas ? { colunas: p1.tabela.colunas ?? [], linhas: p1.tabela.linhas } : null,
    exemplos: Array.isArray(p2.exemplos) ? p2.exemplos.filter((x) => x?.en && x?.pt) : [],
    diaadia: Array.isArray(p2.diaadia) ? p2.diaadia.filter((x) => x?.en) : [],
    vocabulario: Array.isArray(p2.vocabulario) ? p2.vocabulario.filter((x) => x?.en && x?.pt) : [],
    erros: Array.isArray(p3.erros) ? p3.erros.filter((x) => x?.certo) : [],
    contraste: String(p3.contraste ?? ''),
    pronuncia: String(p3.pronuncia ?? ''),
    resumo: Array.isArray(p3.resumo) ? p3.resumo.map(String) : [],
    checklist: Array.isArray(p3.checklist) ? p3.checklist.map(String) : []
  };
}

function sqlDe(licaoId, aula) {
  const json = JSON.stringify(aula, null, 2).replace(/\$aula\$/g, '');
  return "update public.lessons set teach_content = $aula$" + json + "$aula$::jsonb where id = '" + licaoId + "';";
}

const resp = await fetch(SUPA + '/rest/v1/lessons?select=id,title,description,cefr_level,can_do,teach_content&order=cefr_level,position', { headers });
if (!resp.ok) throw new Error('Falha ao ler licoes: HTTP ' + resp.status);
let licoes = await resp.json();

if (args.id) licoes = licoes.filter((l) => l.id === args.id);
if (args.nivel) licoes = licoes.filter((l) => String(l.cefr_level ?? '').toLowerCase() === args.nivel);
if (!args.forcar) licoes = licoes.filter((l) => !l.teach_content);
if (args.limite) licoes = licoes.slice(0, args.limite);

console.log('');
console.log('Modelo: ' + MODEL);
console.log('Licoes para processar: ' + licoes.length);
console.log('');

mkdirSync(outDir, { recursive: true });

const blocos = [];
const falhas = [];
let atual = [];
let contador = 0;

for (const licao of licoes) {
  contador += 1;
  process.stdout.write('[' + contador + '/' + licoes.length + '] ' + licao.title + ' ... ');

  try {
    const aula = await gerarAula(licao);
    atual.push(sqlDe(licao.id, aula));
    console.log('OK (' + aula.exemplos.length + ' exemplos, ' + aula.erros.length + ' erros, ' + aula.vocabulario.length + ' palavras)');
  } catch (e) {
    falhas.push({ licao: licao.title, erro: String(e?.message ?? e) });
    console.log('FALHOU: ' + String(e?.message ?? e).slice(0, 120));
  }

  if (atual.length >= 5) {
    blocos.push(atual);
    atual = [];
  }

  await dormir(600);
}

if (atual.length) blocos.push(atual);

const arquivos = [];
blocos.forEach((bloco, i) => {
  const nome = 'aulas-parte' + (i + 1) + '.sql';
  const texto = 'begin;\n\n' + bloco.join('\n\n') + '\n\nnotify pgrst, ' + "'reload schema'" + ';\n\ncommit;\n';
  writeFileSync(join(outDir, nome), texto, 'utf8');
  arquivos.push(nome + ' (' + bloco.length + ' aulas)');
});

console.log('');
console.log('Arquivos gerados em supabase/gerados:');
arquivos.forEach((a) => console.log('  ' + a));

if (falhas.length) {
  console.log('');
  console.log('Falhas (' + falhas.length + '):');
  falhas.forEach((f) => console.log('  ' + f.licao + ' -> ' + f.erro.slice(0, 140)));
  writeFileSync(join(outDir, 'aulas-falhas.json'), JSON.stringify(falhas, null, 2), 'utf8');
}

console.log('');
console.log('Importe cada arquivo no Supabase SQL Editor.');