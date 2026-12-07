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
