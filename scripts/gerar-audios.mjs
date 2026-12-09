import { readFileSync, writeFileSync, existsSync, mkdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { createHash } from 'node:crypto';
import { createClient } from '@supabase/supabase-js';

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
const chave = process.env.AI_KEY || env.VITE_GEMINI_API_KEY;
const modelo = process.env.TTS_MODELO || 'gemini-3.8-flash-tts';
const voz = process.env.TTS_VOZ || 'Charon';

const args = { limite: 0, concorrencia: 3, pausa: 400, forcar: false };
for (let i = 2; i < process.argv.length; i += 1) {
  const a = process.argv[i];
  if (a === '--forcar') args.forcar = true;
  else if (a === '--limite') args.limite = Number(process.argv[++i]) || 0;
  else if (a === '--concorrencia') args.concorrencia = Math.max(1, Number(process.argv[++i]) || 3);
  else if (a === '--pausa') args.pausa = Number(process.argv[++i]) || 400;
}

const email = process.env.TEST_EMAIL;
const senha = process.env.TEST_PASSWORD;
if (!email || !senha) { console.log('Defina TEST_EMAIL e TEST_PASSWORD.'); process.exit(1); }
if (!chave) { console.log('Sem chave Gemini.'); process.exit(1); }

const db = createClient(SUPA, ANON);
const login = await db.auth.signInWithPassword({ email, password: senha });
if (login.error) { console.log('Login falhou: ' + login.error.message); process.exit(1); }
console.log('Login OK | modelo ' + modelo + ' | voz ' + voz);

const dormir = (ms) => new Promise((r) => setTimeout(r, ms));
const hashDe = (t) => createHash('sha1').update(String(t).toLowerCase().trim()).digest('hex').slice(0, 20);

function wav(pcmB64, taxa) {
  const pcm = Buffer.from(pcmB64, 'base64');
  const h = Buffer.alloc(44);
  h.write('RIFF', 0);
  h.writeUInt32LE(36 + pcm.length, 4);
  h.write('WAVE', 8);
  h.write('fmt ', 12);
  h.writeUInt32LE(16, 16);
  h.writeUInt16LE(1, 20);
  h.writeUInt16LE(1, 22);
  h.writeUInt32LE(taxa, 24);
  h.writeUInt32LE(taxa * 2, 28);
  h.writeUInt16LE(2, 32);
  h.writeUInt16LE(16, 34);
  h.write('data', 36);
  h.writeUInt32LE(pcm.length, 40);
  return Buffer.concat([h, pcm]);
}

async function gerarWav(texto) {
  let ultimo = '';

  for (let t = 1; t <= 4; t += 1) {
    try {
      const res = await fetch('https://generativelanguage.googleapis.com/v1beta/models/' + modelo + ':generateContent?key=' + chave, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          contents: [{ role: 'user', parts: [{ text: texto }] }],
          generationConfig: {
            responseModalities: ['AUDIO'],
            speechConfig: { voiceConfig: { prebuiltVoiceConfig: { voiceName: voz } } }
          }
        })
      });

      if (!res.ok) { ultimo = 'HTTP ' + res.status + ': ' + (await res.text()).slice(0, 140); }
      else {
        const d = await res.json();
        const parte = (d?.candidates?.[0]?.content?.parts ?? []).find((p) => p?.inlineData?.data);
        if (parte) {
          const achou = (parte.inlineData.mimeType ?? '').match(/rate=(\d+)/);
          return wav(parte.inlineData.data, achou ? Number(achou[1]) : 24000);
        }
        ultimo = 'resposta sem audio';
      }
    } catch (e) {
      ultimo = String(e?.message ?? e);
    }
    await dormir(2000 * t);
  }

  throw new Error(ultimo || 'falha apos 4 tentativas');
}

const { data: exs, error } = await db.from('exercises').select('id,type,data').in('type', ['dictation', 'pronunciation']);
if (error) { console.log('Erro ao ler exercicios: ' + error.message); process.exit(1); }

const mapa = new Map();
for (const ex of exs ?? []) {
  const texto = ex.type === 'dictation' ? ex.data?.text : ex.data?.phrase;
  if (!texto) continue;
  if (!args.forcar && ex.data?.audio_url) continue;
  const h = hashDe(texto);
  if (!mapa.has(h)) mapa.set(h, { texto, exercicios: [] });
  mapa.get(h).exercicios.push(ex);
}

let itens = [...mapa.entries()];
if (args.limite) itens = itens.slice(0, args.limite);

console.log('Frases unicas: ' + itens.length + ' | exercicios afetados: ' + itens.reduce((s, [, v]) => s + v.exercicios.length, 0));
console.log('');
if (!itens.length) { console.log('Nada pendente.'); process.exit(0); }

const cachePath = join(outDir, 'audios-cache.json');
const cache = existsSync(cachePath) ? JSON.parse(readFileSync(cachePath, 'utf8')) : {};
const falhas = [];
let indice = 0, feitas = 0;
const inicio = Date.now();

async function worker() {
  while (indice < itens.length) {
    const meu = indice++;
    const [h, info] = itens[meu];
    const arquivo = h + '.wav';

    try {
      let url = cache[h];

      if (!url) {
        const buffer = await gerarWav(info.texto);
        const { error: upErr } = await db.storage.from('audios').upload(arquivo, new Blob([buffer], { type: 'audio/wav' }), { contentType: 'audio/wav', upsert: true });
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
      console.log('[' + (feitas + falhas.length) + '/' + itens.length + '] FALHA ' + info.texto.slice(0, 28) + ' -> ' + String(e?.message ?? e).slice(0, 90));
    }

    await dormir(args.pausa);
  }
}

await Promise.all(Array.from({ length: args.concorrencia }, () => worker()));
writeFileSync(join(outDir, 'audios-falhas.json'), JSON.stringify(falhas, null, 2), 'utf8');

console.log('');
console.log('Tempo: ' + Math.round((Date.now() - inicio) / 60000) + ' min | Sucesso: ' + feitas + ' | Falhas: ' + falhas.length);
if (falhas.length) console.log('Rode de novo: ele processa apenas o que falta.');