import { supabase, getLearningPath, getProgressMap } from './supabase.js';

function ensure() {
  if (!supabase) throw new Error('Supabase não configurado.');
}

export function downloadFile(filename, content, mime) {
  const blob = new Blob([content], { type: mime || 'application/octet-stream' });
  const url = URL.createObjectURL(blob);
  const link = document.createElement('a');

  link.href = url;
  link.download = filename;
  document.body.appendChild(link);
  link.click();
  document.body.removeChild(link);

  setTimeout(() => URL.revokeObjectURL(url), 1000);
}

function stamp() {
  return new Date().toISOString().slice(0, 19).replace(/[:T]/g, '-');
}

export async function exportContent() {
  ensure();

  const [modulesRes, lessonsRes, exercisesRes] = await Promise.all([
    supabase.from('modules').select('*').order('position'),
    supabase.from('lessons').select('*').order('position'),
    supabase.from('exercises').select('*').order('position')
  ]);

  if (modulesRes.error) throw new Error(modulesRes.error.message);
  if (lessonsRes.error) throw new Error(lessonsRes.error.message);
  if (exercisesRes.error) throw new Error(exercisesRes.error.message);

  const payload = {
    app: 'english-ai',
    kind: 'content-backup',
    version: 1,
    exportedAt: new Date().toISOString(),
    modules: modulesRes.data ?? [],
    lessons: lessonsRes.data ?? [],
    exercises: exercisesRes.data ?? []
  };

  downloadFile(
    'english-ai-conteudo-' + stamp() + '.json',
    JSON.stringify(payload, null, 2),
    'application/json'
  );

  return {
    modules: payload.modules.length,
    lessons: payload.lessons.length,
    exercises: payload.exercises.length
  };
}

export async function importContent(payload) {
  ensure();

  if (!payload || payload.kind !== 'content-backup') {
    throw new Error('Arquivo inválido: não é um backup de conteúdo do Speaking English.');
  }

  const modules = Array.isArray(payload.modules) ? payload.modules : [];
  const lessons = Array.isArray(payload.lessons) ? payload.lessons : [];
  const exercises = Array.isArray(payload.exercises) ? payload.exercises : [];

  if (!modules.length) throw new Error('Backup sem módulos.');

  const modRes = await supabase.from('modules').upsert(modules);
  if (modRes.error) throw new Error('Módulos: ' + modRes.error.message);

  const lesRes = await supabase.from('lessons').upsert(lessons);
  if (lesRes.error) throw new Error('Lições: ' + lesRes.error.message);

  const exeRes = await supabase.from('exercises').upsert(exercises);
  if (exeRes.error) throw new Error('Exercícios: ' + exeRes.error.message);

  return {
    modules: modules.length,
    lessons: lessons.length,
    exercises: exercises.length
  };
}

export async function exportProgressCsv(profile) {
  const modules = await getLearningPath();
  const progress = await getProgressMap(profile);

  const lines = [
    'modulo,nivel,licao,exercicio,tipo,nota,tentativas,concluido,ultima_tentativa'
  ];

  for (const module of modules) {
    for (const lesson of module.lessons ?? []) {
      for (const exercise of lesson.exercises ?? []) {
        const row = progress[exercise.id];

        const cells = [
          module.title,
          module.cefr_level ?? '',
          lesson.title,
          exercise.title,
          exercise.type,
          row?.score ?? '',
          row?.attempts ?? 0,
          row?.completed ? 'sim' : 'nao',
          row?.last_attempt_at ?? ''
        ].map((value) => '"' + String(value).replace(/"/g, '""') + '"');

        lines.push(cells.join(','));
      }
    }
  }

  downloadFile(
    'english-ai-progresso-' + stamp() + '.csv',
    '\uFEFF' + lines.join('\r\n'),
    'text/csv;charset=utf-8'
  );

  return lines.length - 1;
}