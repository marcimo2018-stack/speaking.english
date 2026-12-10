import { readFileSync, writeFileSync, mkdirSync, existsSync, statSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { createClient } from '@supabase/supabase-js';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const dir = join(root, 'backup-total');
const dirAudio = join(dir, 'audios');
mkdirSync(dirAudio, { recursive: true });

const env = {};
for (const l of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
  const m = l.match(/^([A-Za-z0-9_]+)=(.*)$/);
  if (m) env[m[1]] = m[2].trim();
}

const db = createClient(env.VITE_SUPABASE_URL, env.VITE_SUPABASE_ANON_KEY);
const dormir = (ms) => new Promise((r) => setTimeout(r, ms));

console.log('');
console.log('=== BACKUP TOTAL ===');
console.log('');

async function baixarTabela(nome) {
  const todos = [];
  let de = 0;
  while (true) {
    const { data, error } = await db.from(nome).select('*').range(de, de + 999);
    if (error) throw new Error(nome + ': ' + error.message);
    if (!data?.length) break;
    todos.push(...data);
    if (data.length < 1000) break;
    de += 1000;
  }
  writeFileSync(join(dir, nome + '.json'), JSON.stringify(todos, null, 2), 'utf8');
  console.log(nome.padEnd(18) + todos.length + ' registros');
  return todos;
}

const modules = await baixarTabela('modules');
const lessons = await baixarTabela('lessons');
const exercises = await baixarTabela('exercises');

const conteudo = {
  app: 'english-ai',
  tipo: 'conteudo-completo',
  versao: 1,
  exportadoEm: new Date().toISOString(),
  modules, lessons, exercises
};
writeFileSync(join(dir, 'conteudo.json'), JSON.stringify(conteudo, null, 2), 'utf8');

if (process.env.TEST_EMAIL && process.env.TEST_PASSWORD) {
  const login = await db.auth.signInWithPassword({ email: process.env.TEST_EMAIL, password: process.env.TEST_PASSWORD });
  if (!login.error) {
    const { data: prog } = await db.from('user_progress').select('*').eq('user_id', login.data.user.id);
    writeFileSync(join(dir, 'meu-progresso.json'), JSON.stringify(prog ?? [], null, 2), 'utf8');
    console.log('progresso'.padEnd(18) + (prog?.length ?? 0) + ' registros');
  }
}

const urls = new Map();
for (const ex of exercises) {
  for (const campo of ['audio_url', 'audio_url_f', 'audio_url_m']) {
    const u = ex.data?.[campo];
    if (!u) continue;
    const nome = u.split('/').pop().split('?')[0];
    urls.set(nome, u);
  }
}

console.log('');
console.log('Audios para baixar: ' + urls.size);

const itens = [...urls.entries()];
let indice = 0, baixados = 0, jaTinham = 0, falhas = 0;
const inicio = Date.now();

async function worker() {
  while (indice < itens.length) {
    const [nome, url] = itens[indice++];
    const destino = join(dirAudio, nome);

    if (existsSync(destino) && statSync(destino).size > 500) { jaTinham += 1; continue; }

    let ok = false;
    for (let t = 1; t <= 4 && !ok; t += 1) {
      try {
        const res = await fetch(url);
        if (!res.ok) throw new Error('HTTP ' + res.status);
        writeFileSync(destino, Buffer.from(await res.arrayBuffer()));
        ok = true;
        baixados += 1;
      } catch {
        await dormir(1200 * t);
      }
    }
    if (!ok) falhas += 1;

    const feitos = baixados + jaTinham + falhas;
    if (feitos % 50 === 0 || feitos === itens.length) {
      const eta = Math.round((Date.now() - inicio) / Math.max(1, baixados) * (itens.length - feitos) / 60000);
      console.log('  ' + feitos + '/' + itens.length + ' (novos ' + baixados + ', ja tinha ' + jaTinham + ', falhas ' + falhas + ') resta ~' + eta + 'min');
    }
  }
}

await Promise.all([worker(), worker(), worker(), worker()]);

const bytes = require('node:fs').readdirSync(dirAudio).reduce((s, n) => s + statSync(join(dirAudio, n)).size, 0);

const manifesto = {
  geradoEm: new Date().toISOString(),
  projeto: env.VITE_SUPABASE_URL,
  modulos: modules.length,
  licoes: lessons.length,
  exercicios: exercises.length,
  licoesComAulaProfunda: lessons.filter((l) => l.teach_content).length,
  audios: urls.size,
  audiosBaixados: baixados + jaTinham,
  audiosFalhas: falhas,
  tamanhoAudiosMB: Math.round(bytes / 1048576)
};
writeFileSync(join(dir, 'manifesto.json'), JSON.stringify(manifesto, null, 2), 'utf8');

console.log('');
console.log('Modulos:            ' + manifesto.modulos);
console.log('Licoes:             ' + manifesto.licoes);
console.log('Com aula profunda:  ' + manifesto.licoesComAulaProfunda);
console.log('Exercicios:         ' + manifesto.exercicios);
console.log('Audios no backup:   ' + manifesto.audiosBaixados + '/' + manifesto.audios);
console.log('Tamanho dos audios: ' + manifesto.tamanhoAudiosMB + ' MB');
console.log('');
console.log('Backup em: backup-total/');