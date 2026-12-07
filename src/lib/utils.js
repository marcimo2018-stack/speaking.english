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

  return {
    total,
    completed,
    percent
  };
}

export function getExerciseTypeLabel(type) {
  if (type === 'drag_drop') return 'Montagem de frase';
  if (type === 'dictation') return 'Ditado';
  if (type === 'pronunciation') return 'Pronúncia com IA';
  return 'Exercício';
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

    if (diff === 1) {
      streak += 1;
    } else {
      break;
    }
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

    if (row.completed) {
      completedCount += 1;
    }

    if (row.last_attempt_at) {
      dates.add(String(row.last_attempt_at).slice(0, 10));
    }
  }

  let totalCount = 0;

  for (const module of modules) {
    for (const lesson of module.lessons ?? []) {
      totalCount += lesson.exercises?.length ?? 0;
    }
  }

  const percent = totalCount ? Math.round((completedCount / totalCount) * 100) : 0;
  const level = Math.floor(xp / 500) + 1;

  return {
    xp,
    level,
    streak: computeStreak(dates),
    completedCount,
    totalCount,
    percent
  };
}

export function getContinueLesson(modules = [], progressMap = {}) {
  for (const module of modules) {
    for (const lesson of module.lessons ?? []) {
      const exercises = lesson.exercises ?? [];
      const index = exercises.findIndex(
        (exercise) => !progressMap[exercise.id]?.completed
      );

      if (index !== -1) {
        return { module, lesson, index };
      }
    }
  }

  const firstLesson = modules[0]?.lessons?.[0];

  return firstLesson
    ? { module: modules[0], lesson: firstLesson, index: 0 }
    : null;
}

let audioContext = null;

function getAudioContext() {
  if (!audioContext) {
    const AudioContextClass = window.AudioContext || window.webkitAudioContext;
    if (!AudioContextClass) return null;
    audioContext = new AudioContextClass();
  }

  if (audioContext.state === 'suspended') {
    audioContext.resume();
  }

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
