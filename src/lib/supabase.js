import { createClient } from '@supabase/supabase-js';
import { carregarConteudoLocal } from './conteudoLocal.js';

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

export const isSupabaseConfigured = Boolean(
  supabaseUrl &&
  supabaseAnonKey &&
  !String(supabaseUrl).includes('SEU_PROJETO') &&
  !String(supabaseAnonKey).includes('COLE')
);

try {
  const h = window.location.hash || '';
  if (h.includes('type=magiclink') || h.includes('type=signup') || h.includes('type=recovery')) {
    window.sessionStorage.setItem('english_ai_chegada_link', '1');
  }
} catch { /* ignora */ }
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

export async function getLearningPathRemoto() {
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

export async function getProgressMapRemoto(profile) {
  if (!profile) return {};
  if (profile.is_guest) return getGuestProgress();
  return getMyProgressMap();
}

export async function saveExerciseProgressRemoto({ profile, exerciseId, score = 0, completed = false, lastResult = null }) {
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

function chaveProgressoLocal(id) {
  return 'english_ai_progress_' + id;
}

export function getProgressoLocal(id) {
  return readJson(chaveProgressoLocal(id), {});
}

export function setProgressoLocal(id, mapa) {
  writeJson(chaveProgressoLocal(id), mapa);
}

export async function getLearningPath(preferirRemoto = false) {
  if (!preferirRemoto) {
    try {
      const local = await carregarConteudoLocal();
      if (local?.length) return local;
    } catch { /* tenta remoto */ }
  }

  try {
    return await getLearningPathRemoto();
  } catch (erro) {
    const local = await carregarConteudoLocal().catch(() => []);
    if (local.length) return local;
    throw erro;
  }
}

export async function getProgressMap(profile) {
  if (!profile) return {};

  const local = profile.is_guest ? getGuestProgress() : getProgressoLocal(profile.id);

  let remoto = {};
  try {
    remoto = await getProgressMapRemoto(profile);
  } catch { /* offline */ }

  const saida = { ...remoto };

  for (const [id, registro] of Object.entries(local)) {
    const doRemoto = saida[id];
    if (!doRemoto) { saida[id] = registro; continue; }
    const tLocal = new Date(registro.last_attempt_at ?? 0).getTime();
    const tRemoto = new Date(doRemoto.last_attempt_at ?? 0).getTime();
    if (tLocal >= tRemoto) saida[id] = registro;
  }

  return saida;
}

export async function saveExerciseProgress({ profile, exerciseId, score = 0, completed = false, lastResult = null }) {
  if (!profile) throw new Error('Nenhum perfil ativo para salvar progresso.');

  const mapa = profile.is_guest ? getGuestProgress() : getProgressoLocal(profile.id);
  const anterior = mapa[exerciseId];
  const historico = Array.isArray(anterior?.score_history) ? anterior.score_history : [];

  const registro = {
    exercise_id: exerciseId,
    completed,
    score: clampScore(score),
    attempts: (anterior?.attempts ?? 0) + 1,
    score_history: [...historico, clampScore(score)].slice(-5),
    last_result: lastResult,
    last_attempt_at: new Date().toISOString()
  };

  mapa[exerciseId] = registro;
  if (profile.is_guest) saveGuestProgress(mapa);
  else setProgressoLocal(profile.id, mapa);

  try {
    await saveExerciseProgressRemoto({ profile, exerciseId, score, completed, lastResult });
  } catch { /* offline: fica no local */ }

  return registro;
}