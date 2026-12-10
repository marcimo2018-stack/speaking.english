import { readFileSync, writeFileSync, existsSync, mkdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { createHash } from 'node:crypto';
import { createClient } from '@supabase/supabase-js';
import { gerarWav, criarTts } from './kokoro-local.mjs';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const outDir = join(root, 'supabase', 'gerados');
mkdirSync(outDir, { recursive: true });

const env = {};
for (const l of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
  const m = l.match(/^([A-Za-z0-9_]+)=(.*)$/);
  if (m) env[m[1]] = m[2].trim();
}

const SUPA = env.VITE_SUPABASE_URL;
const ANON = env.VITE_SUPABASE_ANON_KEY;
const vozF = process.env.KOKORO_VOZ_F || 'af_heart';
const vozM = process.env.KOKORO_VOZ_M || 'am_adam';
const vozes = [{ chave: 'f', nome: vozF }, { chave: 'm', nome: vozM }];

const args = { limite: 0, forcar: false };
for (let i = 2; i < process.argv.length; i += 1) {
  const a = process.argv[i];
  if (a === '--forcar') args.forcar = true;
  else if (a === '--limite') args.limite = Number(process.argv[++i]) || 0;
}

const email = process.env.TEST_EMAIL;
const senha = process.env.TEST_PASSWORD;
if (!email || !senha) { console.log('Defina TEST_EMAIL e TEST_PASSWORD.'); process.exit(1); }

const db = createClient(SUPA, ANON);
const login = await db.auth.signInWithPassword({ email, password: senha });
if (login.error) { console.log('Login falhou: ' + login.error.message); process.exit(1); }

const dormir = (ms) => new Promise((r) => setTimeout(r, ms));
const hashDe = (t) => createHash('sha1').update(String(t).toLowerCase().trim()).digest('hex').slice(0, 20);

async function subir(nome, buffer) {
  let ultimo = '';
  for (let t = 1; t <= 5; t += 1) {
    const { error } = await db.storage.from('audios').upload(nome, new Blob([buffer], { type: 'audio/wav' }), { contentType: 'audio/wav', upsert: true });
    if (!error) return db.storage.from('audios').getPublicUrl(nome).data.publicUrl;
    ultimo = error.message;
    await dormir(1500 * t);
  }
  throw new Error('upload: ' + ultimo);
}

async function atualizarEx(id, novo) {
  let ultimo = '';
  for (let t = 1; t <= 5; t += 1) {
    const { error } = await db.from('exercises').update({ data: novo }).eq('id', id);
    if (!error) return;
    ultimo = error.message;
    await dormir(1500 * t);
  }
  throw new Error('exercicio: ' + ultimo);
}

console.log('Login OK | feminina ' + vozF + ' | masculina ' + vozM);
console.log('Carregando modelo...');
await criarTts();
console.log('Modelo pronto.');

console.log('Gerando amostras...');
for (const v of vozes) {
  try {
    const buf = await gerarWav('Hello, how are you today?', v.nome);
    await subir('amostra-' + v.chave + '.wav', buf);
    console.log('  amostra-' + v.chave + '.wav OK');
  } catch (e) {
    console.log('  amostra ' + v.chave + ' falhou: ' + String(e.message).slice(0, 80));
  }
}

const { data: exs, error } = await db.from('exercises').select('id,type,data').in('type', ['dictation', 'pronunciation']);
if (error) { console.log('Erro ao ler exercicios: ' + error.message); process.exit(1); }

const mapa = new Map();
for (const ex of exs ?? []) {
  const texto = ex.type === 'dictation' ? ex.data?.text : ex.data?.phrase;
  if (!texto) continue;
  if (!args.forcar && ex.data?.audio_url_f && ex.data?.audio_url_m) continue;
  const h = hashDe(texto);
  if (!mapa.has(h)) mapa.set(h, { texto, exercicios: [] });
  mapa.get(h).exercicios.push(ex);
}

let itens = [...mapa.entries()];
if (args.limite) itens = itens.slice(0, args.limite);

console.log('Frases pendentes: ' + itens.length + ' | geracoes: ' + (itens.length * 2));
console.log('');
if (!itens.length) { console.log('Nada pendente.'); process.exit(0); }

const cachePath = join(outDir, 'audios-cache.json');
const cache = existsSync(cachePath) ? JSON.parse(readFileSync(cachePath, 'utf8')) : {};
const falhas = [];
let feitas = 0;
const inicio = Date.now();

for (const [h, info] of itens) {
  try {
    const urls = {};

    for (const v of vozes) {
      const chaveCache = h + '-' + v.chave;
      let url = cache[chaveCache];

      if (!url) {
        const buffer = await gerarWav(info.texto, v.nome);
        url = await subir(h + '-' + v.chave + '.wav', buffer);
        cache[chaveCache] = url;
        writeFileSync(cachePath, JSON.stringify(cache, null, 2), 'utf8');
      }

      urls['audio_url_' + v.chave] = url;
    }

    for (const ex of info.exercicios) {
      await atualizarEx(ex.id, { ...ex.data, ...urls, audio_url: urls.audio_url_f });
    }

    feitas += 1;
    const resta = itens.length - feitas - falhas.length;
    const eta = Math.round((Date.now() - inicio) / feitas * resta / 60000);
    console.log('[' + (feitas + falhas.length) + '/' + itens.length + '] OK ' + info.texto.slice(0, 34) + ' resta ~' + eta + 'min');
  } catch (e) {
    falhas.push({ texto: info.texto, erro: String(e?.message ?? e) });
    console.log('[' + (feitas + falhas.length) + '/' + itens.length + '] FALHA ' + info.texto.slice(0, 24) + ' -> ' + String(e?.message ?? e).slice(0, 80));
  }

  await dormir(30);
}

writeFileSync(join(outDir, 'audios-falhas.json'), JSON.stringify(falhas, null, 2), 'utf8');
console.log('');
console.log('Tempo: ' + Math.round((Date.now() - inicio) / 60000) + ' min | Sucesso: ' + feitas + ' | Falhas: ' + falhas.length);