import { readFileSync, writeFileSync, existsSync, mkdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { createHash } from 'node:crypto';
import { createClient } from '@supabase/supabase-js';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const outDir = join(root, 'supabase', 'gerados');
mkdirSync(outDir, { recursive: true });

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
const chave = process.env.AI_KEY || env.VITE_GEMINI_API_KEY;
const baseUrl = (process.env.AI_BASE_URL || 'https://api.openai.com/v1').replace(/\/$/, '');
const ttsModelo = process.env.AI_TTS_MODEL || 'qwen-audio-3.0-tts-plus';
const voz = process.env.AI_TTS_VOICE || 'alloy';

const args = { limite: 0, concorrencia: 2, pausa: 700, teste: false, forcar: false };
for (let i = 2; i < process.argv.length; i += 1) {
  const a = process.argv[i];
  if (a === '--teste') args.teste = true;
  else if (a === '--forcar') args.forcar = true;
  else if (a === '--limite') args.limite = Number(process.argv[++i]) || 0;
  else if (a === '--concorrencia') args.concorrencia = Math.max(1, Number(process.argv[++i]) || 2);
  else if (a === '--pausa') args.pausa = Number(process.argv[++i]) || 700;
}

const email = process.env.TEST_EMAIL;
const senha = process.env.TEST_PASSWORD;
if (!email || !senha) { console.log('Defina TEST_EMAIL e TEST_PASSWORD (login de admin).'); process.exit(1); }
if (!chave) { console.log('Defina AI_KEY.'); process.exit(1); }

const db = createClient(SUPA, ANON);
const login = await db.auth.signInWithPassword({ email, password: senha });
if (login.error) { console.log('Login falhou: ' + login.error.message); process.exit(1); }
console.log('Login OK: ' + email);

const dormir = (ms) => new Promise((r) => setTimeout(r, ms));
const hashDe = (t) => createHash('sha1').update(String(t).toLowerCase().trim()).digest('hex').slice(0, 20);

async function gerarMp3(texto) {
  const res = await fetch(baseUrl + '/audio/speech', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: 'Bearer ' + chave },
    body: JSON.stringify({ model: ttsModelo, input: texto, voice: voz, response_format: 'mp3' })
  });

  if (!res.ok) throw new Error('HTTP ' + res.status + ': ' + (await res.text()).slice(0, 200));

  const tipo = res.headers.get('content-type') ?? '';
  const buffer = Buffer.from(await res.arrayBuffer());
  if (tipo.includes('json') || buffer.length < 800) throw new Error('Resposta nao parece audio: ' + buffer.slice(0, 120).toString());
  return buffer;
}

if (args.teste) {
  console.log('Testando TTS: ' + ttsModelo + ' voz ' + voz);
  try {
    const b = await gerarMp3('I am happy to see you today.');
    writeFileSync(join(outDir, 'teste-tts.mp3'), b);
    console.log('OK: ' + b.length + ' bytes salvos em supabase/gerados/teste-tts.mp3');
    console.log('Ouça o arquivo para conferir a voz.');
  } catch (e) {
    console.log('FALHOU: ' + e.message);
  }
  process.exit(0);
}

const { data: exercicios, error } = await db.from('exercises').select('id,type,data').in('type', ['dictation', 'pronunciation']);
if (error) { console.log('Erro ao ler exercicios: ' + error.message); process.exit(1); }

const mapa = new Map();
for (const ex of exercicios ?? []) {
  const texto = ex.type === 'dictation' ? ex.data?.text : ex.data?.phrase;
  if (!texto) continue;
  if (!args.forcar && ex.data?.audio_url) continue;
  const h = hashDe(texto);
  if (!mapa.has(h)) mapa.set(h, { texto, exercicios: [] });
  mapa.get(h).exercicios.push(ex);
}

let itens = [...mapa.entries()];
if (args.limite) itens = itens.slice(0, args.limite);

console.log('Frases unicas para gerar: ' + itens.length);
console.log('Exercicios afetados: ' + itens.reduce((s, [, v]) => s + v.exercicios.length, 0));
console.log('');

const cachePath = join(outDir, 'audios-cache.json');
const cache = existsSync(cachePath) ? JSON.parse(readFileSync(cachePath, 'utf8')) : {};
const falhas = [];
let indice = 0, feitas = 0;
const inicio = Date.now();

async function worker() {
  while (indice < itens.length) {
    const meu = indice++;
    const [h, info] = itens[meu];
    const arquivo = h + '.mp3';

    try {
      let url = cache[h];

      if (!url) {
        const buffer = await gerarMp3(info.texto);
        const { error: upErr } = await db.storage.from('audios').upload(arquivo, new Blob([buffer], { type: 'audio/mpeg' }), { contentType: 'audio/mpeg', upsert: true });
        if (upErr) throw new Error('upload: ' + upErr.message);
        url = db.storage.from('audios').getPublicUrl(arquivo).data.publicUrl;
        cache[h] = url;
        writeFileSync(cachePath, JSON.stringify(cache, null, 2), 'utf8');
      }

      for (const ex of info.exercicios) {
        const { error: upEx } = await db.from('exercises').update({ data: { ...ex.data, audio_url: url } }).eq('id', ex.id);
        if (upEx) throw new Error('exercicio: ' + upEx.message);
      }

      feitas += 1;
      const resta = itens.length - feitas - falhas.length;
      const eta = Math.round((Date.now() - inicio) / feitas * resta / 60000);
      console.log('[' + (feitas + falhas.length) + '/' + itens.length + '] OK ' + info.texto.slice(0, 40) + ' resta ~' + eta + 'min');
    } catch (e) {
      falhas.push({ texto: info.texto, erro: String(e?.message ?? e) });
      console.log('[' + (feitas + falhas.length) + '/' + itens.length + '] FALHA ' + info.texto.slice(0, 30) + ' -> ' + String(e?.message ?? e).slice(0, 90));
    }

    await dormir(args.pausa);
  }
}

await Promise.all(Array.from({ length: args.concorrencia }, () => worker()));

writeFileSync(join(outDir, 'audios-falhas.json'), JSON.stringify(falhas, null, 2), 'utf8');
console.log('');
console.log('Tempo: ' + Math.round((Date.now() - inicio) / 60000) + ' min | Sucesso: ' + feitas + ' | Falhas: ' + falhas.length);
if (falhas.length) console.log('Falhas em supabase/gerados/audios-falhas.json. Rode de novo para tentar apenas elas.');