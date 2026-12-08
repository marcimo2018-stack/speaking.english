import { supabase } from './supabase.js';

function ensure() {
  if (!supabase) throw new Error('Supabase não configurado.');
}

export function slugify(text) {
  return String(text ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 60) || 'item-' + Date.now();
}

export async function checkIsAdmin(userId) {
  if (!supabase || !userId) return false;

  const { data, error } = await supabase
    .from('admin_users')
    .select('user_id')
    .eq('user_id', userId)
    .maybeSingle();

  if (error) return false;
  return Boolean(data);
}

export async function saveModule(payload) {
  ensure();

  const record = {
    slug: payload.slug || slugify(payload.title),
    title: payload.title,
    description: payload.description ?? '',
    track: payload.track ?? 'grammar',
    position: Number(payload.position) || 1,
    published: payload.published !== false,
    cefr_level: payload.cefr_level || 'a1',
    can_do: payload.can_do ?? '',
    estimated_hours: Number(payload.estimated_hours) || 0
  };

  if (payload.id) record.id = payload.id;

  const { data, error } = await supabase
    .from('modules')
    .upsert(record)
    .select()
    .single();

  if (error) throw new Error(error.message);
  return data;
}

export async function deleteModule(id) {
  ensure();
  const { error } = await supabase.from('modules').delete().eq('id', id);
  if (error) throw new Error(error.message);
}

export async function saveLesson(payload) {
  ensure();

  const record = {
    module_id: payload.module_id,
    slug: payload.slug || slugify(payload.title),
    title: payload.title,
    description: payload.description ?? '',
    position: Number(payload.position) || 1,
    published: payload.published !== false,
    cefr_level: payload.cefr_level || 'a1',
    can_do: payload.can_do ?? '',
    input_content: payload.input_content ?? '',
    structure_content: payload.structure_content ?? '',
    explanation_pt: payload.explanation_pt ?? null,
    teach_content: payload.teach_content ?? null
  };

  if (payload.id) record.id = payload.id;

  const { data, error } = await supabase
    .from('lessons')
    .upsert(record)
    .select()
    .single();

  if (error) throw new Error(error.message);
  return data;
}

export async function deleteLesson(id) {
  ensure();
  const { error } = await supabase.from('lessons').delete().eq('id', id);
  if (error) throw new Error(error.message);
}

export async function saveExercise(payload) {
  ensure();

  const record = {
    lesson_id: payload.lesson_id,
    type: payload.type,
    title: payload.title,
    instructions: payload.instructions ?? '',
    difficulty: Number(payload.difficulty) || 1,
    position: Number(payload.position) || 1,
    data: payload.data,
    published: payload.published !== false
  };

  if (payload.id) record.id = payload.id;

  const { data, error } = await supabase
    .from('exercises')
    .upsert(record)
    .select()
    .single();

  if (error) throw new Error(error.message);
  return data;
}

export async function deleteExercise(id) {
  ensure();
  const { error } = await supabase.from('exercises').delete().eq('id', id);
  if (error) throw new Error(error.message);
}

export function buildExerciseData(type, fields) {
  if (type === 'drag_drop') {
    const answerWords = String(fields.answer ?? '')
      .split(/\s+/)
      .filter(Boolean);

    const extras = String(fields.extras ?? '')
      .split(/\s+/)
      .filter(Boolean);

    return {
      prompt: fields.prompt ?? '',
      answer: answerWords.join(' '),
      answerWords,
      wordBank: [...answerWords, ...extras]
    };
  }

  if (type === 'dictation') {
    return {
      prompt: fields.prompt || 'Listen and write exactly in English.',
      text: fields.text ?? '',
      translation: fields.translation ?? ''
    };
  }

  return {
    phrase: fields.phrase ?? '',
    translation: fields.translation ?? '',
    hint: fields.hint ?? ''
  };
}