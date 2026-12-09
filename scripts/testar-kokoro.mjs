import { writeFileSync, mkdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { gerarWav, criarTts } from './kokoro-local.mjs';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const outDir = join(root, 'supabase', 'gerados');
mkdirSync(outDir, { recursive: true });

const texto = 'I am happy to see you today. How are you?';
const vozes = ['af_heart', 'af_bella', 'am_adam', 'bf_emma'];

console.log('Baixando modelo (uma vez, pode demorar)...');
const t = await criarTts();
console.log('Modelo pronto.');

try {
  const lista = t.list_voices?.();
  if (lista) console.log('Vozes disponiveis: ' + Object.keys(lista).join(', '));
} catch { /* ignora */ }

for (const voz of vozes) {
  process.stdout.write('[' + voz + '] ');
  try {
    const buf = await gerarWav(texto, voz);
    const nome = 'kokoro-' + voz + '.wav';
    writeFileSync(join(outDir, nome), buf);
    console.log('OK ' + buf.length + ' bytes -> ' + nome);
  } catch (e) {
    console.log('FALHA ' + e.message);
  }
}

console.log('');
console.log('Ouça em supabase/gerados e escolha a voz.');