import { writeFileSync, mkdirSync, existsSync, readdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';
import { EXTRAS, INSTRUCOES, DIFICULDADE, uuidFrom, rngFrom, shuffle, limparPalavras, sqlString, jsonSql } from './lib-gerador.mjs';

const here = dirname(fileURLToPath(import.meta.url));
const dataDir = join(here, 'dados-exercicios');
const outDir = join(here, '..', 'supabase', 'gerados');

const opts = { nivel: null, todos: false, porLicao: 15, inicio: 11, dryRun: false };
for (let i = 2; i < process.argv.length; i += 1) {
  const a = process.argv[i];
  if (a === '--todos') opts.todos = true;
  else if (a === '--dry-run') opts.dryRun = true;
  else if (a === '--nivel') opts.nivel = process.argv[++i];
  else if (a === '--por-licao') opts.porLicao = Number(process.argv[++i]) || 15;
  else if (a === '--inicio') opts.inicio = Number(process.argv[++i]) || 11;
}

function montar(licao, nivel) {
  const rng = rngFrom(licao.lessonId);
  const vistas = new Set();
  const frases = [];
  for (const item of licao.sentences || []) {
    if (!item || !item.pt || !item.en) continue;
    if (item.en.includes("'") || limparPalavras(item.en).length < 2) continue;
    const chave = item.en.toLowerCase().trim();
    if (vistas.has(chave)) continue;
    vistas.add(chave);
    frases.push(item);
  }
  const escolhidas = shuffle(frases, rng).slice(0, Math.ceil(opts.porLicao / 3));
  const idioma = ['a1','a2'].includes(nivel) ? 'pt' : 'en';
  const instr = INSTRUCOES[idioma];
  const linhas = [];
  let pos = opts.inicio;
  for (const frase of escolhidas) {
    const palavras = limparPalavras(frase.en);
    const lower = new Set(palavras.map((w) => w.toLowerCase()));
    const extras = shuffle(EXTRAS.filter((w) => !lower.has(w.toLowerCase())), rng).slice(0, 4);
    const tipos = [
      ['drag_drop', idioma === 'pt' ? 'Monte a frase' : 'Build the sentence', instr.drag, { prompt: frase.pt, answer: palavras.join(' '), answerWords: palavras, wordBank: shuffle([...palavras, ...extras], rng) }],
      ['dictation', idioma === 'pt' ? 'Ditado' : 'Dictation', instr.dict, { prompt: idioma === 'pt' ? 'Ouça e escreva exatamente em ingles.' : 'Listen and write exactly in English.', text: frase.en, translation: frase.pt }],
      ['pronunciation', idioma === 'pt' ? 'Pronuncia' : 'Pronunciation', instr.pron, { phrase: frase.en, translation: frase.pt, hint: frase.hint || '' }]
    ];
    for (const [type, title, instructions, data] of tipos) {
      if (linhas.length >= opts.porLicao) break;
      const id = uuidFrom(licao.lessonId + '|' + type + '|' + frase.en);
      linhas.push('(' + [sqlString(id), sqlString(licao.lessonId), sqlString(type), sqlString(title), sqlString(instructions), DIFICULDADE[nivel] || 2, pos, jsonSql(data), 'true'].join(',') + ')');
      pos += 1;
    }
  }
  return linhas;
}

function gravar(nivel, linhas) {
  mkdirSync(outDir, { recursive: true });
  const nomes = [];
  for (let i = 0; i < linhas.length; i += 200) {
    const bloco = linhas.slice(i, i + 200);
    const parte = Math.floor(i / 200) + 1;
    const nome = 'exercicios-' + nivel + '-parte' + parte + '.sql';
    const texto = 'begin;\n\ninsert into public.exercises (id, lesson_id, type, title, instructions, difficulty, position, data, published)\nvalues\n' + bloco.join(',\n') + '\non conflict (id) do update\nset lesson_id=excluded.lesson_id, type=excluded.type, title=excluded.title, instructions=excluded.instructions, difficulty=excluded.difficulty, position=excluded.position, data=excluded.data, published=excluded.published;\n\ncommit;\n';
    writeFileSync(join(outDir, nome), texto, 'utf8');
    nomes.push(nome + ' (' + bloco.length + ')');
  }
  return nomes;
}

const niveisDisp = existsSync(dataDir) ? readdirSync(dataDir).filter((f) => f.endsWith('.mjs')).map((f) => f.replace('.mjs','')) : [];
if (!niveisDisp.length) { console.error('Nenhum banco em scripts/dados-exercicios'); process.exit(1); }
const niveis = opts.todos ? niveisDisp : [opts.nivel || niveisDisp[0]];
let total = 0;
for (const nivel of niveis) {
  const arquivo = join(dataDir, nivel + '.mjs');
  if (!existsSync(arquivo)) { console.warn('Sem banco: ' + nivel); continue; }
  const dados = (await import(pathToFileURL(arquivo).href)).default;
  console.log('Nivel ' + nivel.toUpperCase());
  const linhas = [];
  for (const licao of dados.lessons || []) {
    const g = montar(licao, nivel);
    console.log('  ' + licao.lessonId.slice(-4) + ' -> ' + g.length);
    linhas.push(...g);
  }
  total += linhas.length;
  if (!opts.dryRun) gravar(nivel, linhas).forEach((n) => console.log('  arquivo: ' + n));
}
console.log('TOTAL: ' + total + (opts.dryRun ? ' (dry-run)' : ''));