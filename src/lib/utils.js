export function cn(...classes) {
  return classes.filter(Boolean).join(' ');
}

export function clampScore(value) {
  const score = Number.parseInt(value, 10);
  if (Number.isNaN(score)) return 0;
  return Math.max(0, Math.min(100, score));
}

export function normalizeWord(word) {
  return String(word ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^\p{L}\p{N}]/gu, '')
    .trim();
}

export function textToWords(text) {
  return String(text ?? '')
    .split(/\s+/)
    .map(normalizeWord)
    .filter(Boolean);
}

export function shuffle(items) {
  const arr = [...items];
  for (let i = arr.length - 1; i > 0; i -= 1) {
    const j = Math.floor(Math.random() * (i + 1));
    [arr[i], arr[j]] = [arr[j], arr[i]];
  }
  return arr;
}

export function getLessonProgress(lesson, progressMap = {}) {
  const total = lesson?.exercises?.length ?? 0;
  const completed = (lesson?.exercises ?? []).filter(
    (exercise) => progressMap[exercise.id]?.completed
  ).length;
  const percent = total ? Math.round((completed / total) * 100) : 0;
  return { total, completed, percent };
}

export function getExerciseTypeLabel(type) {
  if (type === 'drag_drop') return 'Montagem de frase';
  if (type === 'dictation') return 'Ditado';
  if (type === 'pronunciation') return 'Pronúncia com IA';
  return 'Exercício';
}

export function getInstructionLanguage(level) {
  const normalized = String(level ?? 'a1').toLowerCase();
  if (['pre_a1', 'a1', 'a2'].includes(normalized)) return 'pt';
  if (normalized === 'b1') return 'mixed';
  return 'en';
}

export function getExerciseAverage(progress) {
  const history = Array.isArray(progress?.score_history) ? progress.score_history : [];
  const recent = history
    .slice(-3)
    .map((value) => Number(value))
    .filter((value) => !Number.isNaN(value));

  if (recent.length) {
    return recent.reduce((sum, value) => sum + value, 0) / recent.length;
  }

  return Number(progress?.score) || 0;
}

export function isLessonMastered(lesson, progressMap = {}) {
  const exercises = lesson?.exercises ?? [];
  if (!exercises.length) return false;

  let sum = 0;

  for (const exercise of exercises) {
    const progress = progressMap[exercise.id];
    if (!progress || !progress.attempts) return false;

    const average = getExerciseAverage(progress);
    if (average < 80) return false;

    sum += average;
  }

  return sum / exercises.length >= 80;
}

export function getLessonLockMap(modules = [], progressMap = {}) {
  const lockMap = {};
  let previousUnlockedAndMastered = true;

  for (const module of modules) {
    for (const lesson of module.lessons ?? []) {
      const locked = !previousUnlockedAndMastered;
      const mastered = isLessonMastered(lesson, progressMap);

      lockMap[lesson.id] = { locked, mastered };
      previousUnlockedAndMastered = !locked && mastered;
    }
  }

  return lockMap;
}

export function getContinueLesson(modules = [], progressMap = {}) {
  const lockMap = getLessonLockMap(modules, progressMap);

  for (const module of modules) {
    for (const lesson of module.lessons ?? []) {
      if (lockMap[lesson.id]?.locked) continue;

      const exercises = lesson.exercises ?? [];
      const index = exercises.findIndex(
        (exercise) => !progressMap[exercise.id]?.completed
      );

      if (index !== -1) return { module, lesson, index };
    }
  }

  for (const module of modules) {
    for (const lesson of module.lessons ?? []) {
      if (!lockMap[lesson.id]?.locked) {
        return { module, lesson, index: 0 };
      }
    }
  }

  return null;
}

function formatDateKey(date) {
  return date.toISOString().slice(0, 10);
}

function computeStreak(dateSet) {
  const days = Array.from(dateSet).sort().reverse();
  if (!days.length) return 0;

  const today = formatDateKey(new Date());
  const yesterday = formatDateKey(new Date(Date.now() - 86400000));

  if (days[0] !== today && days[0] !== yesterday) return 0;

  let streak = 1;

  for (let i = 1; i < days.length; i += 1) {
    const prev = new Date(days[i - 1] + 'T12:00:00');
    const curr = new Date(days[i] + 'T12:00:00');
    const diff = Math.round((prev.getTime() - curr.getTime()) / 86400000);
    if (diff === 1) streak += 1;
    else break;
  }

  return streak;
}

export function computeStats(progressMap = {}, modules = []) {
  const rows = Object.values(progressMap);

  let xp = 0;
  let completedCount = 0;
  const dates = new Set();

  for (const row of rows) {
    xp += Number(row.score) || 0;
    if (row.completed) completedCount += 1;
    if (row.last_attempt_at) dates.add(String(row.last_attempt_at).slice(0, 10));
  }

  let totalCount = 0;
  for (const module of modules) {
    for (const lesson of module.lessons ?? []) {
      totalCount += lesson.exercises?.length ?? 0;
    }
  }

  const percent = totalCount ? Math.round((completedCount / totalCount) * 100) : 0;
  const level = Math.floor(xp / 500) + 1;

  return { xp, level, streak: computeStreak(dates), completedCount, totalCount, percent };
}

let audioContext = null;

function getAudioContext() {
  if (!audioContext) {
    const AudioContextClass = window.AudioContext || window.webkitAudioContext;
    if (!AudioContextClass) return null;
    audioContext = new AudioContextClass();
  }
  if (audioContext.state === 'suspended') audioContext.resume();
  return audioContext;
}

export function playResultSound(success = true) {
  try {
    const context = getAudioContext();
    if (!context) return;

    const oscillator = context.createOscillator();
    const gain = context.createGain();

    oscillator.connect(gain);
    gain.connect(context.destination);
    oscillator.type = 'sine';

    if (success) {
      oscillator.frequency.setValueAtTime(660, context.currentTime);
      oscillator.frequency.setValueAtTime(880, context.currentTime + 0.12);
    } else {
      oscillator.frequency.setValueAtTime(320, context.currentTime);
      oscillator.frequency.setValueAtTime(220, context.currentTime + 0.15);
    }

    gain.gain.setValueAtTime(0.08, context.currentTime);
    gain.gain.exponentialRampToValueAtTime(0.0001, context.currentTime + 0.35);

    oscillator.start(context.currentTime);
    oscillator.stop(context.currentTime + 0.4);
  } catch {
    // som é opcional
  }
}
