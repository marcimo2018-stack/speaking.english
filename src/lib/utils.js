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

export function getLessonLockMap(modules = [], progressMap = {}, exploreMode = false) {
  const lockMap = {};
  let previousUnlockedAndMastered = true;

  for (const module of modules) {
    for (const lesson of module.lessons ?? []) {
      const locked = exploreMode ? false : !previousUnlockedAndMastered;
      const mastered = isLessonMastered(lesson, progressMap);

      lockMap[lesson.id] = { locked, mastered };
      previousUnlockedAndMastered = !locked && mastered;
    }
  }

  return lockMap;
}

export function getContinueLesson(modules = [], progressMap = {}, exploreMode = false) {
  const lockMap = getLessonLockMap(modules, progressMap, exploreMode);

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

export function computeTypeStats(modules = [], progressMap = {}) {
  const types = ['drag_drop', 'dictation', 'pronunciation'];

  const labels = {
    drag_drop: 'Montagem de frases',
    dictation: 'Ditado',
    pronunciation: 'Pronúncia com IA'
  };

  return types.map((type) => {
    let total = 0;
    let attempted = 0;
    let mastered = 0;
    let sum = 0;

    for (const module of modules) {
      for (const lesson of module.lessons ?? []) {
        for (const exercise of lesson.exercises ?? []) {
          if (exercise.type !== type) continue;

          total += 1;
          const progress = progressMap[exercise.id];

          if (progress?.attempts) {
            attempted += 1;
            const average = getExerciseAverage(progress);
            sum += average;
            if (average >= 80) mastered += 1;
          }
        }
      }
    }

    return {
      type,
      label: labels[type],
      total,
      attempted,
      mastered,
      average: attempted ? Math.round(sum / attempted) : 0
    };
  });
}

export function computeAchievements(context = {}) {
  const {
    stats = {},
    progressMap = {},
    modules = [],
    learningState = {},
    typeStats = []
  } = context;

  const rows = Object.values(progressMap);
  const attempts = rows.reduce((sum, row) => sum + (Number(row.attempts) || 0), 0);
  const perfect = rows.filter((row) => (Number(row.score) || 0) === 100).length;

  const lockMap = getLessonLockMap(modules, progressMap, exploreMode);
  const lessonsMastered = Object.values(lockMap).filter((item) => item.mastered).length;
  const pronunciationGood = typeStats.some(
    (item) => item.type === 'pronunciation' && item.average >= 80 && item.attempted > 0
  );

  return [
    {
      id: 'primeiro-passo',
      title: 'Primeiro passo',
      description: 'Concluir o primeiro exercício',
      unlocked: (stats.completedCount ?? 0) >= 1
    },
    {
      id: 'dez-exercicios',
      title: 'Ritmo inicial',
      description: 'Concluir 10 exercícios',
      unlocked: (stats.completedCount ?? 0) >= 10
    },
    {
      id: 'primeira-licao',
      title: 'Lição dominada',
      description: 'Dominar uma lição com 80%',
      unlocked: lessonsMastered >= 1
    },
    {
      id: 'cinco-licoes',
      title: 'Base sólida',
      description: 'Dominar 5 lições',
      unlocked: lessonsMastered >= 5
    },
    {
      id: 'nivelamento',
      title: 'Nivelamento feito',
      description: 'Completar o teste de nível',
      unlocked: Boolean(learningState?.placement_completed)
    },
    {
      id: 'streak-3',
      title: 'Três dias seguidos',
      description: 'Estudar 3 dias consecutivos',
      unlocked: (stats.streak ?? 0) >= 3
    },
    {
      id: 'streak-7',
      title: 'Uma semana inteira',
      description: 'Estudar 7 dias consecutivos',
      unlocked: (stats.streak ?? 0) >= 7
    },
    {
      id: 'xp-500',
      title: 'Nível 2',
      description: 'Acumular 500 XP',
      unlocked: (stats.xp ?? 0) >= 500
    },
    {
      id: 'xp-2000',
      title: 'Nível 5',
      description: 'Acumular 2000 XP',
      unlocked: (stats.xp ?? 0) >= 2000
    },
    {
      id: 'perfeccionista',
      title: 'Perfeccionista',
      description: 'Tirar 100% em 5 exercícios',
      unlocked: perfect >= 5
    },
    {
      id: 'persistente',
      title: 'Persistente',
      description: 'Fazer 30 tentativas no total',
      unlocked: attempts >= 30
    },
    {
      id: 'voz-ativa',
      title: 'Voz ativa',
      description: 'Média de 80% em pronúncia',
      unlocked: pronunciationGood
    }
  ];
}

export function getNextReviewDays(score) {
  const value = Number(score) || 0;
  if (value >= 90) return 7;
  if (value >= 80) return 3;
  if (value >= 60) return 1;
  return 0;
}

export function getReviewData(modules = [], progressMap = {}) {
  const due = [];
  const upcoming = [];
  let weakCount = 0;
  const now = Date.now();

  for (const module of modules) {
    for (const lesson of module.lessons ?? []) {
      for (const exercise of lesson.exercises ?? []) {
        const progress = progressMap[exercise.id];
        if (!progress?.attempts) continue;

        const average = getExerciseAverage(progress);
        if (average < 80) weakCount += 1;

        const days = getNextReviewDays(average);
        const last = progress.last_attempt_at
          ? new Date(progress.last_attempt_at).getTime()
          : now;

        const dueAt = last + days * 86400000;

        const item = {
          exercise,
          lesson,
          module,
          average: Math.round(average),
          days,
          dueAt,
          overdueDays: Math.max(0, Math.floor((now - dueAt) / 86400000))
        };

        if (now >= dueAt) due.push(item);
        else upcoming.push(item);
      }
    }
  }

  due.sort((a, b) => a.dueAt - b.dueAt);
  upcoming.sort((a, b) => a.dueAt - b.dueAt);

  return { due, upcoming, weakCount };
}