import { readFileSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const env = {};
for (const l of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
  const m = l.match(/^([A-Za-z0-9_]+)=(.*)$/);
  if (m) env[m[1]] = m[2].trim();
}

const chave = env.VITE_GEMINI_API_KEY;
const res = await fetch('https://generativelanguage.googleapis.com/v1beta/models?key=' + chave + '&pageSize=200');
console.log('Status: ' + res.status);
if (!res.ok) { console.log((await res.text()).slice(0, 300)); process.exit(1); }

const d = await res.json();
const todos = (d.models ?? []).map((m) => m.name.replace('models/', ''));

console.log('');
console.log('--- modelos com tts/audio/live ---');
todos.filter((n) => /tts|audio|live/i.test(n)).forEach((n) => console.log('  ' + n));

console.log('');
console.log('--- todos os modelos (' + todos.length + ') ---');
todos.forEach((n) => console.log('  ' + n));