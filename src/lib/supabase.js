import { createClient } from '@supabase/supabase-js';

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

export const isSupabaseConfigured = Boolean(
  supabaseUrl &&
  supabaseAnonKey &&
  !String(supabaseUrl).includes('SEU_PROJETO') &&
  !String(supabaseAnonKey).includes('COLE')
);

export const supabase = isSupabaseConfigured
  ? createClient(supabaseUrl, supabaseAnonKey, {
      auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true }
    })
  : null;

function ensureSupabase() {
  if (!supabase) {
    throw new Error('Supabase não configurado. Preencha VITE_SUPABASE_URL e VITE_SUPABASE_ANON_KEY no .env.');
  }
}

function createId() {
  if (window.crypto?.randomUUID) return window.crypto.randomUUID();
  return `id-${Date.now()}-${Math.random().toString(16).slice(2)}`;
}

function readJson(key, fallback) {
  try {
    const raw = window.localStorage.getItem(key);
    return raw ? JSON.parse(raw) : fallback;
  } catch {
    return fallback;
  }
}

function writeJson(key, value) {
  try {
    window.localStorage.setItem(key, JSON.stringify(value));
  } catch {
    // silencioso
  }
}

function clampScore(value) {
  const score = Number.parseInt(value, 10);
  if (Number.isNaN(score)) return 0;
  return Math.max(0, Math.min(100, score));
}

function appendHistory(existing, score) {
  const history = Array.isArray(existing?.score_history) ? existing.score_history : [];
  return [...history, clampScore(score)].slice(-5);
}

export async function getLearningPath() {
  ensureSupabase();

  const [modulesResponse, lessonsResponse, exercisesResponse] = await Promise.all([
    supabase.from('modules').select('*').eq('published', true).order('position', { ascending: true }),
    supabase.from('lessons').select('*').eq('published', true).order('position', { ascending: true }),
    supabase.from('exercises').select('*').eq('published', true).order('position', { ascending: true })
  ]);

  if (modulesResponse.error) throw modulesResponse.error;
  if (lessonsResponse.error) throw lessonsResponse.error;
  if (exercisesResponse.error) throw exercisesResponse.error;

  const modules = modulesResponse.data ?? [];
  const lessons = lessonsResponse.data ?? [];
  const exercises = exercisesResponse.data ?? [];

  const moduleMap = new Map(modules.map((module) => [module.id, { ...module, lessons: [] }]));
  const lessonMap = new Map();

  for (const lesson of lessons) {
    const enriched = { ...lesson, exercises: [] };
    lessonMap.set(lesson.id, enriched);
    if (moduleMap.has(lesson.module_id)) {
      moduleMap.get(lesson.module_id).lessons.push(enriched);
    }
  }

  for (const exercise of exercises) {
    if (lessonMap.has(exercise.lesson_id)) {
      lessonMap.get(exercise.lesson_id).exercises.push(exercise);
    }
  }

  return Array.from(moduleMap.values()).sort((a, b) => a.position - b.position);
}

export async function signUpWithEmail(email, password) {
  ensureSupabase();
  const { data, error } = await supabase.auth.signUp({ email, password });
  if (error) throw error;
  return data;
}

export async function signInWithEmail(email, password) {
  ensureSupabase();
  const { data, error } = await supabase.auth.signInWithPassword({ email, password });
  if (error) throw error;
  return data;
}

export async function signOutUser() {
  ensureSupabase();
  const { error } = await supabase.auth.signOut();
  if (error) throw error;
}

export async function getCurrentUser() {
  if (!supabase) return null;
  const { data } = await supabase.auth.getUser();
  return data?.user ?? null;
}

export function onAuthChange(callback) {
  if (!supabase) {
    return { data: { subscription: { unsubscribe() {} } } };
  }
  return supabase.auth.onAuthStateChange(callback);
}

export function getGuestProfile() {
  const existing = readJson('english_ai_guest_profile', null);
  if (existing) return existing;

  const profile = {
    id: createId(),
    is_guest: true,
    name: 'Visitante',
    email: null,
    created_at: new Date().toISOString()
  };

  writeJson('english_ai_guest_profile', profile);
  return profile;
}

export function getGuestProgress() {
  return readJson('english_ai_guest_progress', {});
}

export function saveGuestProgress(progressMap) {
  writeJson('english_ai_guest_progress', progressMap);
}

export function recordGuestExerciseProgress({ exerciseId, score = 0, completed = false, lastResult = null }) {
  const progress = getGuestProgress();
  const existing = progress[exerciseId];

  const updated = {
    exercise_id: exerciseId,
    completed,
    score: clampScore(score),
    attempts: (existing?.attempts ?? 0) + 1,
    score_history: appendHistory(existing, score),
    last_result: lastResult,
    last_attempt_at: new Date().toISOString()
  };

  progress[exerciseId] = updated;
  saveGuestProgress(progress);
  return updated;
}

export async function getMyProgressMap() {
  ensureSupabase();
  const user = await getCurrentUser();
  if (!user) return {};

  const { data, error } = await supabase
    .from('user_progress')
    .select('*')
    .eq('user_id', user.id);

  if (error) throw error;

  return Object.fromEntries((data ?? []).map((row) => [row.exercise_id, row]));
}

export async function saveMyExerciseProgress({ exerciseId, score = 0, completed = false, lastResult = null }) {
  ensureSupabase();
  const user = await getCurrentUser();
  if (!user) throw new Error('Faça login para salvar seu progresso.');

  const { data: existing, error: findError } = await supabase
    .from('user_progress')
    .select('attempts, score_history')
    .eq('user_id', user.id)
    .eq('exercise_id', exerciseId)
    .maybeSingle();

  if (findError) throw findError;

  const payload = {
    user_id: user.id,
    exercise_id: exerciseId,
    completed,
    score: clampScore(score),
    attempts: (existing?.attempts ?? 0) + 1,
    score_history: appendHistory(existing, score),
    last_result: lastResult,
    last_attempt_at: new Date().toISOString()
  };

  const { error } = await supabase
    .from('user_progress')
    .upsert(payload, { onConflict: 'user_id,exercise_id' });

  if (error) throw error;
  return payload;
}

export async function getProgressMap(profile) {
  if (!profile) return {};
  if (profile.is_guest) return getGuestProgress();
  return getMyProgressMap();
}

export async function saveExerciseProgress({ profile, exerciseId, score = 0, completed = false, lastResult = null }) {
  if (!profile) throw new Error('Nenhum perfil ativo para salvar progresso.');

  if (profile.is_guest) {
    return recordGuestExerciseProgress({ exerciseId, score, completed, lastResult });
  }

  return saveMyExerciseProgress({ exerciseId, score, completed, lastResult });
}

const DEFAULT_LEARNING_STATE = {
  cefr_level: 'a1',
  placement_completed: false,
  placement_score: 0,
  current_module_id: null,
  current_lesson_id: null
};

export async function getLearningState(profile) {
  if (!profile) return { ...DEFAULT_LEARNING_STATE };

  if (profile.is_guest) {
    return readJson('english_ai_learning_state', { ...DEFAULT_LEARNING_STATE });
  }

  ensureSupabase();

  const { data, error } = await supabase
    .from('user_learning_state')
    .select('*')
    .eq('user_id', profile.id)
    .maybeSingle();

  if (error) return { ...DEFAULT_LEARNING_STATE };
  return data ? { ...DEFAULT_LEARNING_STATE, ...data } : { ...DEFAULT_LEARNING_STATE };
}

export async function saveLearningState(profile, state) {
  if (!profile) throw new Error('Nenhum perfil ativo.');

  const payload = {
    ...DEFAULT_LEARNING_STATE,
    ...state,
    updated_at: new Date().toISOString()
  };

  if (profile.is_guest) {
    writeJson('english_ai_learning_state', payload);
    return payload;
  }

  ensureSupabase();

  const { error } = await supabase
    .from('user_learning_state')
    .upsert({ user_id: profile.id, ...payload }, { onConflict: 'user_id' });

  if (error) throw error;
  return payload;
}
