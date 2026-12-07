import {
  ArrowLeft,
  Zap,
  Flame,
  Trophy,
  Target,
  Lock,
  Award,
  Puzzle,
  Headphones,
  Mic,
  TrendingUp
} from 'lucide-react';
import { Button, Card, Badge, ProgressBar, ProgressRing } from './ui.jsx';
import {
  computeStats,
  computeTypeStats,
  computeAchievements,
  getLessonLockMap
} from '../lib/utils.js';

const typeIcons = {
  drag_drop: Puzzle,
  dictation: Headphones,
  pronunciation: Mic
};

export default function StatsScreen({ modules, progressMap, learningState, onBack }) {
  const stats = computeStats(progressMap, modules);
  const typeStats = computeTypeStats(modules, progressMap);
  const achievements = computeAchievements({
    stats,
    progressMap,
    modules,
    learningState,
    typeStats
  });

  const lockMap = getLessonLockMap(modules, progressMap);
  const lessonsMastered = Object.values(lockMap).filter((item) => item.mastered).length;
  const lessonsTotal = Object.keys(lockMap).length;
  const unlockedCount = achievements.filter((item) => item.unlocked).length;

  const xpInLevel = stats.xp % 500;
  const xpPercent = Math.round((xpInLevel / 500) * 100);

  return (
    <div className="mx-auto max-w-3xl">
      <Button variant="ghost" size="sm" onClick={onBack}>
        <ArrowLeft size={16} />
        Voltar para trilhas
      </Button>

      <Card className="app-hero animate-fade-in-up mt-4 border-0 p-5 text-white">
        <div className="flex items-center justify-between gap-4">
          <div className="min-w-0">
            <p className="text-sm font-semibold text-blue-100">Seu desempenho</p>
            <h1 className="text-2xl font-extrabold">Nível {stats.level}</h1>
            <p className="mt-1 text-sm text-blue-100">
              {stats.xp} XP acumulados
              {learningState?.cefr_level && (
                <span className="ml-2 rounded-full bg-white/20 px-2 py-0.5 text-xs font-bold uppercase">
                  {learningState.cefr_level}
                </span>
              )}
            </p>
          </div>

          <ProgressRing value={stats.percent} size={76} stroke={8} className="shrink-0 text-white">
            <span className="text-base font-extrabold">{stats.percent}%</span>
          </ProgressRing>
        </div>

        <div className="mt-5">
          <div className="mb-2 flex items-center justify-between text-xs font-semibold text-blue-100">
            <span>Progresso para o nível {stats.level + 1}</span>
            <span>{xpInLevel}/500 XP</span>
          </div>
          <div className="h-3 w-full overflow-hidden rounded-full bg-white/20">
            <div
              className="h-full rounded-full bg-gradient-to-r from-amber-300 to-orange-400 transition-all duration-700"
              style={{ width: `${xpPercent}%` }}
            />
          </div>
        </div>

        <div className="mt-5 grid grid-cols-3 gap-3">
          <div className="rounded-2xl bg-white/10 p-3 text-center backdrop-blur">
            <Flame size={18} className="mx-auto text-orange-300" />
            <p className="mt-1 text-lg font-extrabold">{stats.streak}</p>
            <p className="text-[11px] font-semibold uppercase text-blue-100">Dias seguidos</p>
          </div>
          <div className="rounded-2xl bg-white/10 p-3 text-center backdrop-blur">
            <Trophy size={18} className="mx-auto text-emerald-300" />
            <p className="mt-1 text-lg font-extrabold">{stats.completedCount}</p>
            <p className="text-[11px] font-semibold uppercase text-blue-100">Concluídos</p>
          </div>
          <div className="rounded-2xl bg-white/10 p-3 text-center backdrop-blur">
            <Target size={18} className="mx-auto text-sky-300" />
            <p className="mt-1 text-lg font-extrabold">{lessonsMastered}/{lessonsTotal}</p>
            <p className="text-[11px] font-semibold uppercase text-blue-100">Lições dominadas</p>
          </div>
        </div>
      </Card>

      <div className="mt-6 flex items-center gap-2">
        <TrendingUp size={18} className="text-blue-600" />
        <h2 className="text-lg font-extrabold text-slate-900">Desempenho por habilidade</h2>
      </div>

      <div className="mt-3 space-y-3">
        {typeStats.map((item) => {
          const TypeIcon = typeIcons[item.type] ?? Puzzle;

          return (
            <Card key={item.type} className="p-4">
              <div className="flex items-center justify-between gap-3">
                <div className="flex items-center gap-3">
                  <span className="flex h-11 w-11 items-center justify-center rounded-2xl bg-slate-100 text-slate-600">
                    <TypeIcon size={20} />
                  </span>
                  <div>
                    <p className="font-bold text-slate-900">{item.label}</p>
                    <p className="text-xs font-semibold text-slate-500">
                      {item.attempted}/{item.total} praticados · {item.mastered} dominados
                    </p>
                  </div>
                </div>
                <span
                  className={
                    'rounded-full px-3 py-1 text-sm font-extrabold ' +
                    (item.average >= 80
                      ? 'bg-emerald-50 text-emerald-700'
                      : item.average >= 60
                        ? 'bg-amber-50 text-amber-700'
                        : 'bg-slate-100 text-slate-500')
                  }
                >
                  {item.average}%
                </span>
              </div>

              <ProgressBar value={item.average} className="mt-3" />
            </Card>
          );
        })}
      </div>

      <div className="mt-6 flex items-center justify-between">
        <div className="flex items-center gap-2">
          <Award size={18} className="text-violet-600" />
          <h2 className="text-lg font-extrabold text-slate-900">Conquistas</h2>
        </div>
        <Badge className="bg-violet-50 text-violet-700">
          {unlockedCount}/{achievements.length}
        </Badge>
      </div>

      <div className="mt-3 grid gap-3 sm:grid-cols-2">
        {achievements.map((achievement) => (
          <Card
            key={achievement.id}
            className={'p-4 ' + (achievement.unlocked ? '' : 'opacity-60')}
          >
            <div className="flex items-start gap-3">
              <span
                className={
                  'flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl ' +
                  (achievement.unlocked
                    ? 'bg-gradient-to-br from-amber-400 to-orange-500 text-white'
                    : 'bg-slate-100 text-slate-400')
                }
              >
                {achievement.unlocked ? <Award size={20} /> : <Lock size={18} />}
              </span>
              <div>
                <p className="font-bold text-slate-900">{achievement.title}</p>
                <p className="mt-0.5 text-xs text-slate-500">{achievement.description}</p>
                {achievement.unlocked && (
                  <p className="mt-1 text-xs font-bold text-emerald-600">Desbloqueada</p>
                )}
              </div>
            </div>
          </Card>
        ))}
      </div>

      <Card className="mt-6 p-4">
        <div className="flex items-center gap-2">
          <Zap size={16} className="text-blue-600" />
          <p className="text-sm font-semibold text-slate-700">
            Domínio de uma lição exige média de 80% nas últimas 3 tentativas de cada exercício.
          </p>
        </div>
      </Card>
    </div>
  );
}
