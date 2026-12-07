import {
  ArrowLeft,
  Play,
  CheckCircle2,
  Circle,
  Puzzle,
  Headphones,
  Mic,
  Target,
  BookOpen,
  Layers,
  PenLine
} from 'lucide-react';
import { Button, Card, Badge, ProgressRing } from './ui.jsx';
import { getExerciseTypeLabel, getLessonProgress, cn, isLessonMastered } from '../lib/utils.js';

const typeIcons = {
  drag_drop: Puzzle,
  dictation: Headphones,
  pronunciation: Mic
};

const typeTones = {
  drag_drop: 'bg-blue-50 text-blue-600',
  dictation: 'bg-violet-50 text-violet-600',
  pronunciation: 'bg-rose-50 text-rose-600'
};

export default function LessonScreen({ lesson, progressMap, onBack, onStartExercise }) {
  const lessonProgress = getLessonProgress(lesson, progressMap);
  const mastered = isLessonMastered(lesson, progressMap);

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

      <Card className="app-hero animate-fade-in-up mt-4 border-0 p-5 text-white">
        <div className="flex items-center justify-between gap-4">
          <div className="min-w-0">
            <div className="flex items-center gap-2">
              <Badge className="bg-white/15 text-white">Lição {lesson.position}</Badge>
              {lesson.cefr_level && (
                <Badge className="bg-white/15 text-white uppercase">{lesson.cefr_level}</Badge>
              )}
              {mastered && <CheckCircle2 size={18} className="text-emerald-300" />}
            </div>
            <h1 className="mt-3 text-2xl font-extrabold">{lesson.title}</h1>
            <p className="mt-2 text-sm leading-6 text-blue-100">
              {lesson.explanation_pt || lesson.description}
            </p>
          </div>

          <ProgressRing value={lessonProgress.percent} size={72} stroke={8} className="shrink-0 text-white">
            <span className="text-sm font-extrabold">{lessonProgress.percent}%</span>
          </ProgressRing>
        </div>

        {lesson.can_do && (
          <div className="mt-4 flex items-start gap-2 rounded-2xl bg-white/10 px-4 py-3 text-sm text-blue-50 backdrop-blur">
            <Target size={16} className="mt-0.5 shrink-0" />
            <span>Meta da lição: {lesson.can_do}</span>
          </div>
        )}

        <Button
          className="mt-5 w-full bg-white from-white to-white text-blue-700 hover:from-white hover:to-white"
          onClick={() => onStartExercise(startIndex)}
        >
          <Play size={18} />
          {lessonProgress.completed > 0 ? 'Continuar lição' : 'Iniciar lição'}
        </Button>
      </Card>

      {lesson.input_content && (
        <Card className="mt-4 p-5">
          <div className="flex items-center gap-2">
            <BookOpen size={18} className="text-blue-600" />
            <Badge>Input · 30%</Badge>
          </div>
          <p className="mt-3 whitespace-pre-line text-sm leading-6 text-slate-700">
            {lesson.input_content}
          </p>
        </Card>
      )}

      {lesson.structure_content && (
        <Card className="mt-4 p-5">
          <div className="flex items-center gap-2">
            <Layers size={18} className="text-violet-600" />
            <Badge className="bg-violet-50 text-violet-700">Estrutura · 20%</Badge>
          </div>
          <p className="mt-3 whitespace-pre-line text-sm leading-6 text-slate-700">
            {lesson.structure_content}
          </p>
        </Card>
      )}

      <div className="mt-6 flex items-center justify-between">
        <div className="flex items-center gap-2">
          <PenLine size={18} className="text-emerald-600" />
          <h2 className="text-lg font-extrabold text-slate-900">Output ativo</h2>
        </div>
        <Badge className="bg-emerald-50 text-emerald-700">50% da sessão</Badge>
      </div>

      <div className="mt-3 space-y-3">
        {lesson.exercises.map((exercise, index) => {
          const progress = progressMap[exercise.id];
          const TypeIcon = typeIcons[exercise.type] ?? Puzzle;

          return (
            <Card key={exercise.id} className="app-card-hover animate-fade-in-up p-4">
              <div className="flex items-center justify-between gap-3">
                <div className="flex items-start gap-3">
                  <span
                    className={cn(
                      'mt-1 flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl',
                      typeTones[exercise.type] ?? typeTones.drag_drop
                    )}
                  >
                    <TypeIcon size={20} />
                  </span>
                  <div>
                    <Badge>{getExerciseTypeLabel(exercise.type)}</Badge>
                    <h2 className="mt-2 font-bold text-slate-900">{exercise.title}</h2>
                    <p className="mt-1 text-sm text-slate-500">{exercise.instructions}</p>
                    <div className="mt-2 flex items-center gap-2 text-xs font-bold text-slate-500">
                      {progress?.completed ? (
                        <span className="inline-flex items-center gap-1 text-emerald-600">
                          <CheckCircle2 size={14} />
                          Concluído
                        </span>
                      ) : (
                        <span className="inline-flex items-center gap-1">
                          <Circle size={14} />
                          Pendente
                        </span>
                      )}
                      {typeof progress?.score === 'number' && <span>· {progress.score}%</span>}
                    </div>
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
