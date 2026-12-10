import { readFileSync, writeFileSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { createClient } from '@supabase/supabase-js';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const env = {};
for (const l of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
  const m = l.match(/^([A-Za-z0-9_]+)=(.*)$/);
  if (m) env[m[1]] = m[2].trim();
}

const db = createClient(env.VITE_SUPABASE_URL, env.VITE_SUPABASE_ANON_KEY);

async function tudo(nome) {
  const acc = [];
  let de = 0;
  while (true) {
    const { data, error } = await db.from(nome).select('*').range(de, de + 999);
    if (error) throw new Error(nome + ': ' + error.message);
    if (!data?.length) break;
    acc.push(...data);
    if (data.length < 1000) break;
    de += 1000;
  }
  return acc;
}

const modules = (await tudo('modules')).filter((m) => m.published !== false);
const lessons = (await tudo('lessons')).filter((l) => l.published !== false);
const exercises = (await tudo('exercises')).filter((e) => e.published !== false);

const pacote = {
  versao: new Date().toISOString(),
  modules: modules.map((m) => ({ id: m.id, slug: m.slug, title: m.title, description: m.description, track: m.track, position: m.position, cefr_level: m.cefr_level, can_do: m.can_do, estimated_hours: m.estimated_hours })),
  lessons: lessons.map((l) => ({ id: l.id, module_id: l.module_id, slug: l.slug, title: l.title, description: l.description, position: l.position, cefr_level: l.cefr_level, can_do: l.can_do, input_content: l.input_content, structure_content: l.structure_content, explanation_pt: l.explanation_pt, teach_content: l.teach_content })),
  exercises: exercises.map((e) => ({ id: e.id, lesson_id: e.lesson_id, type: e.type, title: e.title, instructions: e.instructions, difficulty: e.difficulty, position: e.position, data: e.data }))
};

const destino = join(root, 'public', 'conteudo.json');
writeFileSync(destino, JSON.stringify(pacote), 'utf8');

const kb = Math.round(readFileSync(destino).length / 1024);
console.log('');
console.log('public/conteudo.json gravado: ' + kb + ' KB');
console.log('modulos ' + pacote.modules.length + ' | licoes ' + pacote.lessons.length + ' | exercicios ' + pacote.exercises.length);
console.log('licoes com aula profunda: ' + pacote.lessons.filter((l) => l.teach_content).length);