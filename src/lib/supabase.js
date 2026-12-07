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
      auth: {
        persistSession: true,
        autoRefreshToken: true,
        detectSessionInUrl: true
      }
    })
  : null;

function ensureSupabase() {
  if (!supabase) {
    throw new Error(
      'Supabase não configurado. Preencha VITE_SUPABASE_URL e VITE_SUPABASE_ANON_KEY no arquivo .env.'
    );
  }
}

function createId() {
  if (window.crypto?.randomUUID) {
    return window.crypto.randomUUID();
  }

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
    // silencioso de propósito
  }
}

function clampScore(score) {
  const value = Number.parseInt(score, 10);
  if (Number.isNaN(value)) return 0;
  return Math.max(0, Math.min(100, value));
}

// ------------------------------------------------------------
// Conteúdo pedagógico
// ------------------------------------------------------------
export async function getLearningPath() {
  ensureSupabase();

  const [modulesResponse, lessonsResponse, exercisesResponse] = await Promise.all([
    supabase
      .from('modules')
      .select('*')
      .eq('published', true)
      .order('position', { ascending: true }),
    supabase
      .from('lessons')
      .select('*')
      .eq('published', true)
      .order('position', { ascending: true }),
    supabase
      .from('exercises')
      .select('*')
      .eq('published', true)
      .order('position', { ascending: true })
  ]);

  if (modulesResponse.error) throw modulesResponse.error;
  if (lessonsResponse.error) throw lessonsResponse.error;
  if (exercisesResponse.error) throw exercisesResponse.error;

  const modules = modulesResponse.data ?? [];
  const lessons = lessonsResponse.data ?? [];
  const exercises = exercisesResponse.data ?? [];

  const moduleMap = new Map(
    modules.map((module) => [
      module.id,
      {
        ...module,
        lessons: []
      }
    ])
  );

  const lessonMap = new Map();

  for (const lesson of lessons) {
    const enrichedLesson = {
      ...lesson,
      exercises: []
    };

    lessonMap.set(lesson.id, enrichedLesson);

    if (moduleMap.has(lesson.module_id)) {
      moduleMap.get(lesson.module_id).lessons.push(enrichedLesson);
    }
  }

  for (const exercise of exercises) {
    if (lessonMap.has(exercise.lesson_id)) {
      lessonMap.get(exercise.lesson_id).exercises.push(exercise);
    }
  }

  return Array.from(moduleMap.values()).sort((a, b) => a.position - b.position);
}

// ------------------------------------------------------------
// Autenticação
// ------------------------------------------------------------
export async function signUpWithEmail(email, password) {
  ensureSupabase();

  const { data, error } = await supabase.auth.signUp({
    email,
    password
  });

  if (error) throw error;
  return data;
}

export async function signInWithEmail(email, password) {
  ensureSupabase();

  const { data, error } = await supabase.auth.signInWithPassword({
    email,
    password
  });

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
    return {
      data: {
        subscription: {
          unsubscribe() {}
        }
      }
    };
  }

  return supabase.auth.onAuthStateChange(callback);
}

// ------------------------------------------------------------
// Modo visitante local
// ------------------------------------------------------------
export function getGuestProfile() {
  const existingProfile = readJson('english_ai_guest_profile', null);

  if (existingProfile) {
    return existingProfile;
  }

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
    last_result: lastResult,
    last_attempt_at: new Date().toISOString()
  };

  progress[exerciseId] = updated;
  saveGuestProgress(progress);

  return updated;
}

// ------------------------------------------------------------
// Progresso autenticado
// ------------------------------------------------------------
export async function getMyProgressMap() {
  ensureSupabase();

  const user = await getCurrentUser();
  if (!user) return {};

  const { data, error } = await supabase
    .from('user_progress')
    .select('*')
    .eq('user_id', user.id);

  if (error) throw error;

  return Object.fromEntries(
    (data ?? []).map((row) => [row.exercise_id, row])
  );
}

export async function saveMyExerciseProgress({ exerciseId, score = 0, completed = false, lastResult = null }) {
  ensureSupabase();

  const user = await getCurrentUser();
  if (!user) {
    throw new Error('Faça login para salvar seu progresso.');
  }

  const { data: existing, error: findError } = await supabase
    .from('user_progress')
    .select('attempts')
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
    last_result: lastResult,
    last_attempt_at: new Date().toISOString()
  };

  const { error } = await supabase
    .from('user_progress')
    .upsert(payload, {
      onConflict: 'user_id,exercise_id'
    });

  if (error) throw error;

  return payload;
}

// ------------------------------------------------------------
// Progresso unificado
// ------------------------------------------------------------
export async function getProgressMap(profile) {
  if (!profile) return {};

  if (profile.is_guest) {
    return getGuestProgress();
  }

  return getMyProgressMap();
}

export async function saveExerciseProgress({ profile, exerciseId, score = 0, completed = false, lastResult = null }) {
  if (!profile) {
    throw new Error('Nenhum perfil ativo para salvar progresso.');
  }

  if (profile.is_guest) {
    return recordGuestExerciseProgress({
      exerciseId,
      score,
      completed,
      lastResult
    });
  }

  return saveMyExerciseProgress({
    exerciseId,
    score,
    completed,
    lastResult
  });
}
