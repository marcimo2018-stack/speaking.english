import { readFileSync, existsSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { createHash } from 'node:crypto';
import { createClient } from '@supabase/supabase-js';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const env = {};
for (const l of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
  const m = l.match(/^([A-Za-z0-9_]+)=(.*)$/);
  if (m) env[m[1]] = m[2].trim();
}

const db = createClient(env.VITE_SUPABASE_URL, env.VITE_SUPABASE_ANON_KEY);
const hashDe = (t) => createHash('sha1').update(String(t).toLowerCase().trim()).digest('hex').slice(0, 20);

const { data: exs, error } = await db.from('exercises').select('id,type,data').in('type', ['dictation', 'pronunciation']);
if (error) { console.log('Erro: ' + error.message); process.exit(1); }

const total = exs.length;
let comF = 0, comM = 0, comAmbos = 0, semAudio = 0;
const frases = new Map();

for (const ex of exs) {
  const f = Boolean(ex.data?.audio_url_f);
  const m = Boolean(ex.data?.audio_url_m);
  if (f) comF += 1;
  if (m) comM += 1;
  if (f && m) comAmbos += 1;
  if (!f && !m && !ex.data?.audio_url) semAudio += 1;

  const texto = ex.type === 'dictation' ? ex.data?.text : ex.data?.phrase;
  if (!texto) continue;
  const h = hashDe(texto);
  const atual = frases.get(h) ?? { texto, f: false, m: false };
  atual.f = atual.f || f;
  atual.m = atual.m || m;
  frases.set(h, atual);
}

const unicas = frases.size;
let prontas = 0, pendentes = 0;
for (const [, v] of frases) {
  if (v.f && v.m) prontas += 1;
  else pendentes += 1;
}

const pct = unicas ? Math.round(prontas / unicas * 100) : 0;
const barra = '#'.repeat(Math.round(pct / 4)).padEnd(25, '.');

console.log('');
console.log('=== STATUS DOS AUDIOS ===');
console.log('');
console.log('Frases unicas:      ' + unicas);
console.log('Com as 2 vozes:     ' + prontas);
console.log('Pendentes:          ' + pendentes);
console.log('Progresso:          [' + barra + '] ' + pct + '%');
console.log('');
console.log('--- exercicios (' + total + ' no total) ---');
console.log('voz feminina:       ' + comF);
console.log('voz masculina:      ' + comM);
console.log('ambas:              ' + comAmbos);
console.log('sem audio nenhum:   ' + semAudio);

const cachePath = join(root, 'supabase', 'gerados', 'audios-cache.json');
if (existsSync(cachePath)) {
  const cache = JSON.parse(readFileSync(cachePath, 'utf8'));
  console.log('');
  console.log('Cache local:        ' + Object.keys(cache).length + ' arquivos ja enviados');
}

const falhasPath = join(root, 'supabase', 'gerados', 'audios-falhas.json');
if (existsSync(falhasPath)) {
  const falhas = JSON.parse(readFileSync(falhasPath, 'utf8'));
  console.log('Ultima execucao:    ' + falhas.length + ' falhas registradas');
}

if (process.env.TEST_EMAIL && process.env.TEST_PASSWORD) {
  const login = await db.auth.signInWithPassword({ email: process.env.TEST_EMAIL, password: process.env.TEST_PASSWORD });
  if (!login.error) {
    let arquivos = 0;
    let offset = 0;
    while (true) {
      const { data, error: e } = await db.storage.from('audios').list('', { limit: 1000, offset });
      if (e || !data?.length) break;
      arquivos += data.length;
      if (data.length < 1000) break;
      offset += 1000;
    }
    console.log('');
    console.log('Arquivos no Storage: ' + arquivos);
    console.log('Espaco estimado:     ~' + Math.round(arquivos * 90 / 1024) + ' MB');
  }
}

console.log('');
if (pendentes) {
  console.log('Para continuar: node scripts/gerar-audios-kokoro.mjs');
  console.log('');
  console.log('Primeiras pendentes:');
  let n = 0;
  for (const [, v] of frases) {
    if ((!v.f || !v.m) && n < 5) { console.log('  ' + v.texto.slice(0, 60)); n += 1; }
  }
} else {
  console.log('Todos os audios prontos.');
}
console.log('');