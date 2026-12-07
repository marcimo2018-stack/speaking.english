import { useMemo, useState } from 'react';
import {
  ArrowLeft,
  Repeat,
  Clock,
  AlertTriangle,
  CheckCircle2,
  Play,
  CalendarClock
} from 'lucide-react';
import { Button, Card, Badge, Alert } from './ui.jsx';
import { getReviewData, getExerciseTypeLabel } from '../lib/utils.js';
import ExercisePlayer from './ExercisePlayer.jsx';

function formatWhen(timestamp) {
  const diff = timestamp - Date.now();
  const days = Math.ceil(diff / 86400000);

  if (days <= 0) return 'hoje';
  if (days === 1) return 'amanha';
  return 'em ' + days + ' dias';
}

export default function ReviewScreen({ modules, progressMap, onBack, saveProgress }) {
  const data = useMemo(() => getReviewData(modules, progressMap), [modules, progressMap]);

  const [session, setSession] = useState(null);
  const [index, setIndex] = useState(0);

  function startSession(items) {
    setSession(items);
    setIndex(0);
  }

  if (session) {
    const item = session[index];

    if (!item) {
      return (
        <div className="mx-auto max-w-2xl">
          <Card className="animate-pop-in p-8 text-center">
            <CheckCircle2 size={40} className="mx-auto text-emerald-500" />
            <h1 className="mt-4 text-2xl font-extrabold text-slate-900">Revisão concluída</h1>
            <p className="mt-2 text-sm text-slate-600">
              Você revisou {session.length} exercício(s). As próximas revisões foram reagendadas.
            </p>
            <Button className="mt-6 w-full" onClick={() => setSession(null)}>
              Voltar para revisões
            </Button>
          </Card>
        </div>
      );
    }

    return (
      <ExercisePlayer
        exercise={item.exercise}
        lessonTitle={item.lesson.title}
        hasNext={index < session.length - 1}
        onBack={() => setSession(null)}
        onNext={() => setIndex((current) => current + 1)}
        saveProgress={saveProgress}
      />
    );
  }

  return (
    <div className="mx-auto max-w-3xl">
      <Button variant="ghost" size="sm" onClick={onBack}>
        <ArrowLeft size={16} />
        Voltar
      </Button>

      <Card className="app-hero animate-fade-in-up mt-4 border-0 p-5 text-white">
        <div className="flex items-center gap-3">
          <span className="flex h-12 w-12 items-center justify-center rounded-2xl bg-white/15">
            <Repeat size={22} />
          </span>
          <div>
            <h1 className="text-xl font-extrabold">Revisão espaçada</h1>
            <p className="text-sm text-blue-100">
              {data.due.length} para revisar agora · {data.weakCount} abaixo de 80%
            </p>
          </div>
        </div>

        <div className="mt-4 rounded-2xl bg-white/10 px-4 py-3 text-sm text-blue-50 backdrop-blur">
          Intervalos automáticos: 90%+ revisa em 7 dias, 80%+ em 3 dias, 60%+ em 1 dia, abaixo disso hoje.
        </div>

        {data.due.length > 0 && (
          <Button
            className="mt-5 w-full bg-white from-white to-white text-blue-700 hover:from-white hover:to-white"
            onClick={() => startSession(data.due)}
          >
            <Play size={18} />
            Revisar os {data.due.length} exercícios
          </Button>
        )}
      </Card>

      {data.due.length === 0 && (
        <Alert variant="success" className="mt-4">
          Nada para revisar agora. Bom trabalho!
        </Alert>
      )}

      {data.due.length > 0 && (
        <div className="mt-6 space-y-3">
          <div className="flex items-center gap-2">
            <AlertTriangle size={18} className="text-amber-600" />
            <h2 className="text-lg font-extrabold text-slate-900">Para revisar agora</h2>
          </div>

          {data.due.map((item) => (
            <Card key={item.exercise.id} className="p-4">
              <div className="flex items-center justify-between gap-3">
                <div>
                  <div className="flex items-center gap-2">
                    <Badge>{getExerciseTypeLabel(item.exercise.type)}</Badge>
                    <span
                      className={
                        'rounded-full px-2 py-0.5 text-xs font-bold ' +
                        (item.average >= 80
                          ? 'bg-emerald-50 text-emerald-700'
                          : 'bg-amber-50 text-amber-700')
                      }
                    >
                      {item.average}%
                    </span>
                    {item.overdueDays > 0 && (
                      <span className="text-xs font-bold text-rose-600">
                        atrasado {item.overdueDays}d
                      </span>
                    )}
                  </div>
                  <p className="mt-2 font-bold text-slate-900">{item.exercise.title}</p>
                  <p className="text-xs text-slate-500">
                    {item.module.title} · {item.lesson.title}
                  </p>
                </div>

                <Button variant="outline" size="sm" onClick={() => startSession([item])}>
                  Revisar
                </Button>
              </div>
            </Card>
          ))}
        </div>
      )}

      {data.upcoming.length > 0 && (
        <div className="mt-6 space-y-3">
          <div className="flex items-center gap-2">
            <CalendarClock size={18} className="text-blue-600" />
            <h2 className="text-lg font-extrabold text-slate-900">Próximas revisões</h2>
          </div>

          {data.upcoming.slice(0, 8).map((item) => (
            <Card key={item.exercise.id} className="p-4 opacity-80">
              <div className="flex items-center justify-between gap-3">
                <div>
                  <p className="font-semibold text-slate-800">{item.exercise.title}</p>
                  <p className="text-xs text-slate-500">{item.lesson.title}</p>
                </div>
                <span className="inline-flex items-center gap-1 rounded-full bg-blue-50 px-3 py-1 text-xs font-bold text-blue-700">
                  <Clock size={12} />
                  {formatWhen(item.dueAt)}
                </span>
              </div>
            </Card>
          ))}
        </div>
      )}
    </div>
  );
}
