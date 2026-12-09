import { readFileSync, writeFileSync, mkdirSync, existsSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const outDir = join(root, 'supabase', 'gerados');
mkdirSync(outDir, { recursive: true });

const progressoPath = join(outDir, 'aulas-progresso.json');
const backupPath = join(outDir, 'aulas-backup.json');
const falhasPath = join(outDir, 'aulas-falhas.json');

function lerEnv() {
  const out = {};
  if (!existsSync(join(root, '.env'))) return out;
  for (const linha of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
    const m = linha.match(/^([A-Za-z0-9_]+)=(.*)$/);
    if (m) out[m[1]] = m[2].trim();
  }
  return out;
}

const env = lerEnv();
const SUPA = env.VITE_SUPABASE_URL;
const ANON = env.VITE_SUPABASE_ANON_KEY;

const provider = process.env.AI_PROVIDER || 'gemini';
const baseUrl = (process.env.AI_BASE_URL || '').replace(/\/$/, '');
const modelo = process.env.AI_MODEL || env.VITE_GEMINI_MODEL || 'gemini-2.5-flash';
const chave = process.env.AI_KEY || env.VITE_GEMINI_API_KEY;

if (!SUPA || !ANON) throw new Error('Supabase ausente no .env');
if (!chave) throw new Error('Defina AI_KEY ou VITE_GEMINI_API_KEY');

const args = { nivel: null, limite: 0, forcar: false, concorrencia: 3, pausa: 1200, lote: 5, dry: false, semRetry: false };
for (let i = 2; i < process.argv.length; i += 1) {
  const a = process.argv[i];
  if (a === '--forcar') args.forcar = true;
  else if (a === '--dry-run') args.dry = true;
  else if (a === '--sem-retry') args.semRetry = true;
  else if (a === '--nivel') args.nivel = process.argv[++i];
  else if (a === '--limite') args.limite = Number(process.argv[++i]) || 0;
  else if (a === '--concorrencia') args.concorrencia = Math.max(1, Number(process.argv[++i]) || 3);
  else if (a === '--pausa') args.pausa = Number(process.argv[++i]) || 1200;
  else if (a === '--lote') args.lote = Number(process.argv[++i]) || 5;
}

const dormir = (ms) => new Promise((r) => setTimeout(r, ms));

function extrairJson(texto) {
  const limpo = String(texto).replace(/```json/gi, '').replace(/```/g, '').trim();
  try { return JSON.parse(limpo); } catch {
    const m = limpo.match(/\{[\s\S]*\}/);
    if (m) { try { return JSON.parse(m[0]); } catch { return null; } }
    return null;
  }
}

async function chamarBruto(sistema, pedido, tokens) {
  if (provider === 'gemini') {
    const res = await fetch('https://generativelanguage.googleapis.com/v1beta/models/' + modelo + ':generateContent?key=' + chave, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        systemInstruction: { parts: [{ text: sistema }] },
        contents: [{ role: 'user', parts: [{ text: pedido }] }],
        generationConfig: { temperature: 0.7, maxOutputTokens: tokens, responseMimeType: 'application/json' }
      })
    });
    if (!res.ok) throw new Error('HTTP ' + res.status + ': ' + (await res.text()).slice(0, 160));
    const d = await res.json();
    return (d?.candidates?.[0]?.content?.parts ?? []).map((p) => p?.text ?? '').join('');
  }

  const base = baseUrl || (provider === 'openai' ? 'https://api.openai.com/v1' : provider === 'groq' ? 'https://api.groq.com/openai/v1' : 'https://api.deepseek.com/v1');
  const corpo = { model: modelo, messages: [{ role: 'system', content: sistema }, { role: 'user', content: pedido }], temperature: 0.7, max_tokens: tokens };
  if (provider === 'openai') corpo.response_format = { type: 'json_object' };

  const res = await fetch(base + '/chat/completions', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: 'Bearer ' + chave },
    body: JSON.stringify(corpo)
  });
  if (!res.ok) throw new Error('HTTP ' + res.status + ': ' + (await res.text()).slice(0, 160));
  const d = await res.json();
  return String(d?.choices?.[0]?.message?.content ?? '');
}

async function chamarJson(sistema, pedido, tokens) {
  let ultimo = '';
  for (let t = 1; t <= 4; t += 1) {
    try {
      const texto = await chamarBruto(sistema, pedido + '\n\nResponda apenas o JSON.', tokens);
      const json = extrairJson(texto);
      if (json && Object.keys(json).length) return json;
      ultimo = 'JSON vazio ou truncado';
    } catch (e) {
      ultimo = String(e?.message ?? e);
    }
    await dormir(2500 * t);
  }
  throw new Error(ultimo || 'falha apos 4 tentativas');
}

function sistemaDe(licao) {
  const nivel = String(licao.cefr_level ?? 'a1').toLowerCase();
  const idioma = ['a1', 'a2'].includes(nivel) ? 'portugues' : 'ingles';
  return [
    'Voce e um professor de ingles para brasileiros escrevendo uma AULA LONGA E COMPLETA.',
    'O aluno nunca viu este assunto. Explique do zero.',
    'Escreva as explicacoes em ' + idioma + '. Exemplos em ingles com traducao em portugues.',
    'PROIBIDO apostrofo simples em ingles: use do not, I am, it is.',
    'PROIBIDO frases de uma linha. Cada explicacao tem 2 a 4 frases.',
    'Portugues simples, sem acentos problematicos.',
    'Responda SOMENTE JSON valido.',
    '',
    'LICAO: ' + licao.title,
    'NIVEL: ' + nivel.toUpperCase(),
    'DESCRICAO: ' + (licao.description ?? ''),
    'OBJETIVO: ' + (licao.can_do ?? '')
  ].join('\n');
}

async function gerarAula(licao) {
  const sis = sistemaDe(licao);

  const p1 = await chamarJson(sis,
    'JSON: {"objetivo":"3 a 4 frases","situacao":"4 a 6 frases de cena real","regra":"6 a 10 frases explicando a logica e comparando com o portugues","formula":"formula da estrutura","passos":[{"titulo":"...","texto":"3 frases"}],"tabela":{"colunas":["..."],"linhas":[["..."]]}}\n5 passos: escolher forma, afirmativa, negativa, pergunta, resposta curta. Tabela com 5 linhas.',
    2600);

  const p2 = await chamarJson(sis,
    'JSON: {"exemplos":[{"en":"...","pt":"..."}],"diaadia":[{"contexto":"...","en":"...","pt":"..."}],"vocabulario":[{"en":"...","pt":"...","exemplo":"..."}]}\n14 exemplos variados, 7 situacoes reais (trabalho, viagem, WhatsApp, reuniao, compras, saude, estudo), 12 palavras com frase de exemplo.',
    3000);

  const p3 = await chamarJson(sis,
    'JSON: {"erros":[{"errado":"...","certo":"...","porque":"2 frases"}],"contraste":"4 frases comparando com a estrutura mais confundida","pronuncia":"3 frases sobre sons e ritmo","resumo":["4 frases curtas"],"checklist":["5 perguntas de autoavaliacao"]}\n7 erros tipicos de brasileiros, tipos diferentes entre si.',
    2600);

  return {
    objetivo: String(p1.objetivo ?? ''), situacao: String(p1.situacao ?? ''),
    regra: String(p1.regra ?? ''), formula: String(p1.formula ?? ''),
    passos: Array.isArray(p1.passos) ? p1.passos.filter((x) => x?.texto) : [],
    tabela: p1.tabela?.linhas ? { colunas: p1.tabela.colunas ?? [], linhas: p1.tabela.linhas } : null,
    exemplos: Array.isArray(p2.exemplos) ? p2.exemplos.filter((x) => x?.en && x?.pt) : [],
    diaadia: Array.isArray(p2.diaadia) ? p2.diaadia.filter((x) => x?.en) : [],
    vocabulario: Array.isArray(p2.vocabulario) ? p2.vocabulario.filter((x) => x?.en && x?.pt) : [],
    erros: Array.isArray(p3.erros) ? p3.erros.filter((x) => x?.certo) : [],
    contraste: String(p3.contraste ?? ''), pronuncia: String(p3.pronuncia ?? ''),
    resumo: Array.isArray(p3.resumo) ? p3.resumo.map(String) : [],
    checklist: Array.isArray(p3.checklist) ? p3.checklist.map(String) : []
  };
}

function sqlDe(id, aula) {
  return "update public.lessons set teach_content = $aula$" + JSON.stringify(aula, null, 2).replace(/\$aula\$/g, '') + "$aula$::jsonb where id = '" + id + "';";
}

const progresso = existsSync(progressoPath) ? JSON.parse(readFileSync(progressoPath, 'utf8')) : { feitas: [] };
const backup = existsSync(backupPath) ? JSON.parse(readFileSync(backupPath, 'utf8')) : [];
let buffer = [];
let parte = existsSync(join(outDir, 'aulas-parte1.sql')) ? 1 : 1;
while (existsSync(join(outDir, 'aulas-parte' + parte + '.sql'))) parte += 1;

function flush(forcar) {
  if (!buffer.length) return;
  if (!forcar && buffer.length < args.lote) return;
  const nome = 'aulas-parte' + parte + '.sql';
  writeFileSync(join(outDir, nome), 'begin;\n\n' + buffer.join('\n\n') + '\n\ncommit;\n', 'utf8');
  console.log('  >> gravado ' + nome + ' (' + buffer.length + ' aulas)');
  buffer = [];
  parte += 1;
}

const resp = await fetch(SUPA + '/rest/v1/lessons?select=id,title,description,cefr_level,can_do,teach_content&order=cefr_level,position', {
  headers: { apikey: ANON, Authorization: 'Bearer ' + ANON }
});
if (!resp.ok) throw new Error('Falha ao ler licoes: HTTP ' + resp.status);

let lista = await resp.json();
if (args.nivel) lista = lista.filter((l) => String(l.cefr_level ?? '').toLowerCase() === args.nivel);
if (!args.forcar) lista = lista.filter((l) => !l.teach_content && !progresso.feitas.includes(l.id));
if (args.limite) lista = lista.slice(0, args.limite);

console.log('');
console.log('Provedor: ' + provider + ' | Modelo: ' + modelo);
console.log('Pendentes: ' + lista.length + ' | Concorrencia: ' + args.concorrencia + ' | Pausa: ' + args.pausa + 'ms');
console.log('Ja geradas localmente: ' + progresso.feitas.length);
console.log('');

if (args.dry) { lista.forEach((l) => console.log('  ' + (l.cefr_level ?? '?') + ' - ' + l.title)); process.exit(0); }
if (!lista.length) { console.log('Nada pendente. Use --forcar para regerar.'); process.exit(0); }

const inicio = Date.now();
let indice = 0;
let concluidas = 0;
const falhas = [];

async function worker() {
  while (indice < lista.length) {
    const meu = indice++;
    const licao = lista[meu];
    const t0 = Date.now();

    try {
      const aula = await gerarAula(licao);
      buffer.push(sqlDe(licao.id, aula));
      backup.push({ id: licao.id, titulo: licao.title, aula });
      progresso.feitas.push(licao.id);
      concluidas += 1;

      writeFileSync(progressoPath, JSON.stringify(progresso, null, 2), 'utf8');
      writeFileSync(backupPath, JSON.stringify(backup, null, 2), 'utf8');
      flush(false);

      const seg = Math.round((Date.now() - t0) / 1000);
      const restante = lista.length - concluidas - falhas.length;
      const eta = Math.round((Date.now() - inicio) / concluidas * restante / 60000);
      console.log('[' + (concluidas + falhas.length) + '/' + lista.length + '] OK ' + seg + 's ' + licao.title.slice(0, 38) + ' (' + aula.exemplos.length + 'ex ' + aula.erros.length + 'er) resta ~' + eta + 'min');
    } catch (e) {
      falhas.push({ id: licao.id, licao: licao.title, erro: String(e?.message ?? e) });
      console.log('[' + (concluidas + falhas.length) + '/' + lista.length + '] FALHA ' + licao.title.slice(0, 38) + ' -> ' + String(e?.message ?? e).slice(0, 90));
    }

    await dormir(args.pausa);
  }
}

await Promise.all(Array.from({ length: args.concorrencia }, () => worker()));
flush(true);

if (falhas.length && !args.semRetry) {
  console.log('');
  console.log('Repetindo ' + falhas.length + ' falhas em serie...');
  const ainda = [];

  for (const f of falhas) {
    const licao = lista.find((l) => l.id === f.id);
    try {
      const aula = await gerarAula(licao);
      buffer.push(sqlDe(licao.id, aula));
      backup.push({ id: licao.id, titulo: licao.title, aula });
      progresso.feitas.push(licao.id);
      concluidas += 1;
      writeFileSync(progressoPath, JSON.stringify(progresso, null, 2), 'utf8');
      writeFileSync(backupPath, JSON.stringify(backup, null, 2), 'utf8');
      flush(false);
      console.log('  recuperada: ' + licao.title);
    } catch (e) {
      ainda.push({ id: f.id, licao: f.licao, erro: String(e?.message ?? e) });
    }
    await dormir(3000);
  }

  flush(true);
  falhas.length = 0;
  falhas.push(...ainda);
}

writeFileSync(falhasPath, JSON.stringify(falhas, null, 2), 'utf8');

console.log('');
console.log('Tempo total: ' + Math.round((Date.now() - inicio) / 60000) + ' min');
console.log('Sucesso: ' + concluidas + ' | Falhas finais: ' + falhas.length);
console.log('Arquivos SQL em supabase/gerados/aulas-parteN.sql');
if (falhas.length) console.log('Falhas em aulas-falhas.json. Rode o script de novo para tentar apenas elas.');