import { ArrowLeft, Play, CheckCircle2, Circle } from 'lucide-react';
import { Button, Card, Badge, ProgressBar } from './ui.jsx';
import { getExerciseTypeLabel, getLessonProgress } from '../lib/utils.js';

export default function LessonScreen({ lesson, progressMap, onBack, onStartExercise }) {
  const lessonProgress = getLessonProgress(lesson, progressMap);

  const firstIncompleteIndex = lesson.exercises.findIndex(
    (exercise) => !progressMap[exercise.id]?.completed
  );

  const startIndex = firstIncompleteIndex === -1 ? 0 : firstIncompleteIndex;

  return (
    <div className="mx-auto max-w-3xl">
      <Button variant="ghost" size="sm" onClick={onBack}>
        <ArrowLeft size={16} />
        Voltar para trilhas
      </Button>

      <Card className="mt-4 p-5">
        <Badge>Lição {lesson.position}</Badge>

        <h1 className="mt-3 text-2xl font-extrabold text-slate-900">{lesson.title}</h1>
        <p className="mt-2 text-sm leading-6 text-slate-600">{lesson.description}</p>

        <div className="mt-4">
          <div className="mb-2 flex items-center justify-between text-xs font-semibold text-slate-500">
            <span>
              {lessonProgress.completed}/{lessonProgress.total} concluídos
            </span>
            <span>{lessonProgress.percent}%</span>
          </div>
          <ProgressBar value={lessonProgress.percent} />
        </div>

        <div className="mt-5 rounded-2xl bg-blue-50 px-4 py-3 text-sm text-blue-900">
          Leia a explicação curta acima e depois pratique com os exercícios interativos.
        </div>

        <Button className="mt-5 w-full" onClick={() => onStartExercise(startIndex)}>
          <Play size={18} />
          {lessonProgress.completed > 0 ? 'Continuar lição' : 'Iniciar lição'}
        </Button>
      </Card>

      <div className="mt-6 space-y-3">
        {lesson.exercises.map((exercise, index) => {
          const progress = progressMap[exercise.id];

          return (
            <Card key={exercise.id} className="p-4">
              <div className="flex items-center justify-between gap-3">
                <div className="flex items-start gap-3">
                  <span className="mt-1 text-slate-400">
                    {progress?.completed ? (
                      <CheckCircle2 size={22} className="text-emerald-500" />
                    ) : (
                      <Circle size={22} />
                    )}
                  </span>
                  <div>
                    <Badge>{getExerciseTypeLabel(exercise.type)}</Badge>
                    <h2 className="mt-2 font-bold text-slate-900">{exercise.title}</h2>
                    <p className="mt-1 text-sm text-slate-500">{exercise.instructions}</p>
                    {typeof progress?.score === 'number' && (
                      <p className="mt-2 text-xs font-bold text-slate-500">
                        Última pontuação: {progress.score}%
                      </p>
                    )}
                  </div>
                </div>

                <Button variant="outline" size="sm" onClick={() => onStartExercise(index)}>
                  Abrir
                </Button>
              </div>
            </Card>
          );
        })}
      </div>
    </div>
  );
}
