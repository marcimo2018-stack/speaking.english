import {
  BookOpen,
  MessageCircle,
  ChevronRight,
  Loader2,
  Flame,
  Zap,
  Trophy,
  Play,
  Lock,
  CheckCircle2,
  Compass
} from 'lucide-react';
import { Alert, Card, Badge, ProgressBar, ProgressRing } from './ui.jsx';
import {
  getLessonProgress,
  computeStats,
  getContinueLesson,
  getLessonLockMap
} from '../lib/utils.js';

export default function HomeScreen({
  modules,
  loading,
  error,
  progressMap,
  profile,
  learningState,
  exploreMode,
  onSelectLesson
}) {
  if (loading) {
    return (
      <div className="flex min-h-[50vh] items-center justify-center">
        <div className="flex flex-col items-center gap-3 text-slate-600">
          <Loader2 className="animate-spin" size={30} />
          <p className="font-medium">Carregando trilhas...</p>
        </div>
      </div>
    );
  }

  if (error) return <Alert variant="error" className="mt-8">{error}</Alert>;

  if (!modules.length) {
    return (
      <Alert variant="warning" className="mt-8">
        Nenhuma trilha encontrada. Execute o script SQL no Supabase.
      </Alert>
    );
  }

  const stats = computeStats(progressMap, modules);
  const continueTarget = getContinueLesson(modules, progressMap, exploreMode);
  const lockMap = getLessonLockMap(modules, progressMap, exploreMode);

  return (
    <div className="space-y-8">
      <section className="app-hero animate-fade-in-up rounded-3xl p-5 text-white shadow-xl">
        <div className="flex items-center justify-between gap-4">
          <div className="min-w-0">
            <p className="text-sm font-semibold text-blue-100">Bom te ver por aqui</p>
            <h1 className="truncate text-2xl font-extrabold">{profile?.name || 'Estudante'}</h1>
            <p className="mt-1 text-sm font-medium text-blue-100">
              Nível {stats.level} · {stats.xp} XP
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

        <div className="mt-5 grid grid-cols-3 gap-3">
          <div className="rounded-2xl bg-white/10 p-3 text-center backdrop-blur">
            <Zap size={18} className="mx-auto text-amber-300" />
            <p className="mt-1 text-lg font-extrabold">{stats.xp}</p>
            <p className="text-[11px] font-semibold uppercase tracking-wide text-blue-100">XP total</p>
          </div>
          <div className="rounded-2xl bg-white/10 p-3 text-center backdrop-blur">
            <Flame size={18} className="mx-auto text-orange-300" />
            <p className="mt-1 text-lg font-extrabold">{stats.streak}</p>
            <p className="text-[11px] font-semibold uppercase tracking-wide text-blue-100">Dias seguidos</p>
          </div>
          <div className="rounded-2xl bg-white/10 p-3 text-center backdrop-blur">
            <Trophy size={18} className="mx-auto text-emerald-300" />
            <p className="mt-1 text-lg font-extrabold">{stats.completedCount}</p>
            <p className="text-[11px] font-semibold uppercase tracking-wide text-blue-100">Concluídos</p>
          </div>
        </div>

        {continueTarget && (
          <button
            onClick={() => onSelectLesson(continueTarget.lesson.id, continueTarget.index)}
            className="app-card-hover mt-5 flex w-full items-center justify-center gap-2 rounded-2xl bg-white px-4 py-3 text-sm font-extrabold text-blue-700 shadow"
          >
            <Play size={18} />
            Continuar de onde parou
          </button>
        )}
      </section>

      {exploreMode ? (
        <Alert variant="success">
          <span className="inline-flex items-center gap-2">
            <Compass size={16} />
            Modo exploração ativo: todas as lições estão liberadas.
          </span>
        </Alert>
      ) : (
        <Alert variant="info">
          Progressão CEFR: você precisa de pelo menos 80% de domínio para desbloquear a próxima lição.
        </Alert>
      )}

      {modules.map((module) => {
        const isConversation = module.track === 'conversation';

        return (
          <section key={module.id} className="animate-fade-in-up">
            <div className="mb-3 flex items-center gap-3">
              <span
                className={
                  'flex h-12 w-12 items-center justify-center rounded-2xl text-white shadow-sm ' +
                  (isConversation
                    ? 'bg-gradient-to-br from-violet-500 to-fuchsia-600'
                    : 'bg-gradient-to-br from-blue-500 to-indigo-600')
                }
              >
                {isConversation ? <MessageCircle size={22} /> : <BookOpen size={22} />}
              </span>
              <div>
                <div className="flex items-center gap-2">
                  <h2 className="text-xl font-extrabold text-slate-900">{module.title}</h2>
                  {module.cefr_level && (
                    <Badge className="bg-violet-50 text-violet-700 uppercase">{module.cefr_level}</Badge>
                  )}
                </div>
                <p className="text-sm text-slate-500">{module.description}</p>
                {module.can_do && (
                  <p className="mt-1 text-xs font-semibold text-emerald-700">Meta: {module.can_do}</p>
                )}
              </div>
            </div>

            <div className="grid gap-4 md:grid-cols-2">
              {module.lessons.map((lesson) => {
                const lessonProgress = getLessonProgress(lesson, progressMap);
                const lock = lockMap[lesson.id] ?? { locked: false, mastered: false };

                return (
                  <Card key={lesson.id} className={'p-4 ' + (lock.locked ? 'opacity-70' : 'app-card-hover')}>
                    <button
                      className="w-full text-left disabled:cursor-not-allowed"
                      disabled={lock.locked}
                      onClick={() => onSelectLesson(lesson.id)}
                    >
                      <div className="flex items-start justify-between gap-3">
                        <div>
                          <div className="flex items-center gap-2">
                            <Badge className={isConversation ? 'bg-violet-50 text-violet-700' : ''}>
                              Lição {lesson.position}
                            </Badge>
                            {lock.mastered && <CheckCircle2 size={16} className="text-emerald-500" />}
                            {lock.locked && <Lock size={16} className="text-slate-400" />}
                          </div>
                          <h3 className="mt-3 text-lg font-bold text-slate-900">{lesson.title}</h3>
                          <p className="mt-1 text-sm text-slate-500">{lesson.description}</p>
                          {lock.locked && (
                            <p className="mt-2 text-xs font-bold text-amber-600">
                              Domine a lição anterior com 80% para desbloquear.
                            </p>
                          )}
                        </div>
                        <ChevronRight className="mt-1 shrink-0 text-slate-400" size={20} />
                      </div>

                      <div className="mt-4">
                        <div className="mb-2 flex items-center justify-between text-xs font-semibold text-slate-500">
                          <span>{lessonProgress.completed}/{lessonProgress.total} exercícios</span>
                          <span>{lessonProgress.percent}%</span>
                        </div>
                        <ProgressBar value={lessonProgress.percent} />
                      </div>
                    </button>
                  </Card>
                );
              })}
            </div>
          </section>
        );
      })}
    </div>
  );
}