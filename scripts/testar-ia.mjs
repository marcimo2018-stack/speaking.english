import { readFileSync, existsSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { createClient } from '@supabase/supabase-js';

const here = dirname(fileURLToPath(import.meta.url));
const root = join(here, '..');

function lerEnv() {
  const arquivo = join(root, '.env');
  if (!existsSync(arquivo)) throw new Error('.env nao encontrado');
  const out = {};
  for (const linha of readFileSync(arquivo, 'utf8').split(/\r?\n/)) {
    const m = linha.match(/^([A-Za-z0-9_]+)=(.*)$/);
    if (m) out[m[1]] = m[2].trim();
  }
  return out;
}

const env = lerEnv();
const url = env.VITE_SUPABASE_URL;
const anon = env.VITE_SUPABASE_ANON_KEY;

if (!url || !anon) throw new Error('VITE_SUPABASE_URL / ANON_KEY ausentes no .env');

const ref = new URL(url).host.split('.')[0];
const email = process.env.TEST_EMAIL || '';
const senha = process.env.TEST_PASSWORD || '';

let passou = 0;
let falhou = 0;

function ok(nome, detalhe) { passou += 1; console.log('  [OK]   ' + nome + (detalhe ? ' -> ' + detalhe : '')); }
function bad(nome, detalhe) { falhou += 1; console.log('  [FALHA] ' + nome + ' -> ' + detalhe); }

async function chamar(fn, body, token) {
  const headers = { 'Content-Type': 'application/json', apikey: anon, Authorization: 'Bearer ' + (token || anon) };
  const res = await fetch(url + '/functions/v1/' + fn, { method: 'POST', headers, body: JSON.stringify(body) });
  let data = null;
  try { data = await res.json(); } catch { data = null; }
  return { status: res.status, data };
}

console.log('');
console.log('Projeto: ' + ref);
console.log('');
console.log('TESTE 1 - funcoes existem e exigem autenticacao');

for (const fn of ['ai-config', 'ai-generate']) {
  const r = await chamar(fn, { action: 'get' });
  if (r.status === 404) bad(fn + ' publicada', '404 - funcao nao encontrada');
  else if (r.status === 401 || r.status === 403) ok(fn + ' publicada e protegida', 'status ' + r.status);
  else bad(fn + ' protegida', 'status inesperado ' + r.status + ' ' + JSON.stringify(r.data));
}

console.log('');
console.log('TESTE 2 - tabela ai_settings nao e legivel pelo cliente');

const clienteAnon = createClient(url, anon);
const leitura = await clienteAnon.from('ai_settings').select('*');
if (leitura.error || !leitura.data || leitura.data.length === 0) ok('ai_settings bloqueada para cliente', leitura.error?.message ?? 'sem linhas retornadas');
else bad('ai_settings bloqueada', 'cliente conseguiu ler ' + leitura.data.length + ' linhas');

if (!email || !senha) {
  console.log('');
  console.log('TESTES 3 a 7 exigem login de administrador.');
  console.log('Rode assim:');
  console.log('  $env:TEST_EMAIL="seu@email.com"; $env:TEST_PASSWORD="suasenha"; node scripts/testar-ia.mjs');
  console.log('');
  console.log('Resultado parcial: ' + passou + ' OK, ' + falhou + ' falhas');
  process.exit(falhou ? 1 : 0);
}

console.log('');
console.log('TESTE 3 - login e permissao de admin');

const cliente = createClient(url, anon);
const login = await cliente.auth.signInWithPassword({ email, password: senha });
if (login.error) { bad('login', login.error.message); process.exit(1); }
const token = login.data.session.access_token;
ok('login', email);

const adminCheck = await cliente.from('admin_users').select('user_id').eq('user_id', login.data.user.id).maybeSingle();
if (adminCheck.data) ok('usuario e admin');
else { bad('usuario e admin', 'nao esta em admin_users'); process.exit(1); }

console.log('');
console.log('TESTE 4 - ai-config get');

const atual = await chamar('ai-config', { action: 'get' }, token);
if (atual.status === 200 && atual.data?.ok) ok('get config', JSON.stringify(atual.data.config ?? 'sem chave propria'));
else bad('get config', 'status ' + atual.status + ' ' + JSON.stringify(atual.data));

console.log('');
console.log('TESTE 5 - chave invalida deve ser rejeitada');

const invalida = await chamar('ai-config', { action: 'test', provider: 'gemini', model: 'gemini-2.5-flash', apiKey: 'CHAVE_INVALIDA_TESTE_123' }, token);
if (invalida.status === 400 && invalida.data?.error) ok('chave invalida rejeitada', String(invalida.data.error).slice(0, 80));
else bad('chave invalida rejeitada', 'status ' + invalida.status + ' ' + JSON.stringify(invalida.data));

console.log('');
console.log('TESTE 6 - ai-generate usando a chave do servidor');

const gerado = await chamar('ai-generate', {
  mode: 'sentences',
  topic: 'present simple daily routines',
  level: 'a1',
  quantity: 4,
  lessonTitle: 'Simple Present'
}, token);

if (gerado.status === 200 && Array.isArray(gerado.data?.sentences) && gerado.data.sentences.length) {
  ok('geracao de frases', gerado.data.sentences.length + ' frases via ' + gerado.data.provider + '/' + gerado.data.model);
  const exemplo = gerado.data.sentences[0];
  console.log('         exemplo EN: ' + exemplo.en);
  console.log('         exemplo PT: ' + exemplo.pt);
  const semApostrofo = gerado.data.sentences.every((f) => !f.en.includes("'"));
  if (semApostrofo) ok('frases sem apostrofo');
  else bad('frases sem apostrofo', 'alguma frase contem apostrofo');
} else {
  bad('geracao de frases', 'status ' + gerado.status + ' ' + JSON.stringify(gerado.data).slice(0, 200));
}

console.log('');
console.log('TESTE 7 - ai-generate modo licao completa');

const licao = await chamar('ai-generate', {
  mode: 'lesson',
  topic: 'prepositions of place in on at',
  level: 'a1',
  quantity: 3,
  lessonTitle: 'Prepositions'
}, token);

if (licao.status === 200 && licao.data?.lesson?.title && licao.data?.lesson?.structure_content) {
  ok('geracao de licao', licao.data.lesson.title);
  console.log('         estrutura: ' + String(licao.data.lesson.structure_content).slice(0, 90) + '...');
} else {
  bad('geracao de licao', 'status ' + licao.status + ' ' + JSON.stringify(licao.data).slice(0, 200));
}

console.log('');
console.log('TESTE 8 - chave nunca volta ao cliente');

const depois = await chamar('ai-config', { action: 'get' }, token);
const bruto = JSON.stringify(depois.data ?? {});
const vazou = /api_key|apiKey|api_key_enc|sk-|AIza/.test(bruto);
if (!vazou) ok('nenhuma chave exposta no retorno');
else bad('nenhuma chave exposta', 'retorno contem material sensivel');

console.log('');
console.log('Resultado: ' + passou + ' OK, ' + falhou + ' falhas');
process.exit(falhou ? 1 : 0);