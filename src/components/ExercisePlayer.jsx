import { useState } from 'react';
import {
  ArrowLeft,
  ArrowRight,
  RefreshCcw,
  Loader2,
  Puzzle,
  Headphones,
  Mic,
  Star,
  Zap
} from 'lucide-react';
import { Button, Card, Badge, Alert } from './ui.jsx';
import { getExerciseTypeLabel, cn } from '../lib/utils.js';
import DragDropExercise from './exercises/DragDropExercise.jsx';
import DictationExercise from './exercises/DictationExercise.jsx';
import PronunciationExercise from './exercises/PronunciationExercise.jsx';

const typeIcons = {
  drag_drop: Puzzle,
  dictation: Headphones,
  pronunciation: Mic
};

export default function ExercisePlayer({
  exercise,
  lessonTitle,
  hasNext,
  onBack,
  onNext,
  onSkip,
  saveProgress
}) {
  const [saving, setSaving] = useState(false);
  const [saved, setSaved] = useState(null);
  const [saveError, setSaveError] = useState('');
  const [attemptKey, setAttemptKey] = useState(0);

  const TypeIcon = typeIcons[exercise.type] ?? Puzzle;

  async function handleFinish(score, completed, lastResult) {
    setSaving(true);
    setSaveError('');

    try {
      await saveProgress({
        exerciseId: exercise.id,
        score,
        completed,
        lastResult
      });

      setSaved({
        score,
        completed
      });
    } catch (error) {
      setSaveError(error?.message ?? 'Não foi possível salvar o progresso.');
    } finally {
      setSaving(false);
    }
  }

  function resetAttempt() {
    setSaved(null);
    setSaveError('');
    setAttemptKey((current) => current + 1);
  }

  if (saving) {
    return (
      <div className="mx-auto max-w-3xl">
        <Card className="flex min-h-[45vh] flex-col items-center justify-center gap-3 p-8 text-center">
          <Loader2 className="animate-spin text-blue-600" size={34} />
          <p className="font-semibold text-slate-700">Salvando progresso...</p>
        </Card>
      </div>
    );
  }

  if (saved) {
    return (
      <div className="mx-auto max-w-3xl">
        <Card className="animate-pop-in p-8 text-center">
          <Badge
            className={
              saved.completed
                ? 'bg-emerald-50 text-emerald-700'
                : 'bg-amber-50 text-amber-700'
            }
          >
            {saved.completed ? 'Exercício concluído' : 'Exercício registrado'}
          </Badge>

          <p className="mt-6 text-6xl font-extrabold text-slate-900">{saved.score}%</p>

          <p className="mt-3 inline-flex items-center gap-1 rounded-full bg-blue-50 px-4 py-2 text-sm font-extrabold text-blue-700">
            <Zap size={16} />
            +{saved.score} XP
          </p>

          <p className="mt-4 text-lg font-semibold text-slate-600">
            {saved.completed
              ? 'Excelente! Você concluiu este exercício.'
              : 'Bom treino! Tente novamente para melhorar sua pontuação.'}
          </p>

          <div className="mt-8 flex flex-col justify-center gap-3 sm:flex-row">
            <Button variant="outline" onClick={resetAttempt}>
              <RefreshCcw size={18} />
              Tentar novamente
            </Button>

            {hasNext ? (
              <Button onClick={onNext}>
                Próximo exercício
                <ArrowRight size={18} />
              </Button>
            ) : (
              <Button onClick={onBack}>Concluir lição</Button>
            )}
          </div>
        </Card>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-3xl">
      <div className="mb-4 flex items-center justify-between gap-3">
        <Button variant="ghost" size="sm" onClick={onBack}>
          <ArrowLeft size={16} />
          Voltar
        </Button>

        <div className="flex items-center gap-2">
          <span className="inline-flex items-center gap-1 rounded-full bg-white px-3 py-1 text-xs font-bold text-slate-600 shadow-sm">
            <TypeIcon size={14} />
            {getExerciseTypeLabel(exercise.type)}
          </span>
          <span className="inline-flex items-center gap-0.5 rounded-full bg-amber-50 px-3 py-1 text-xs font-bold text-amber-600">
            {Array.from({ length: exercise.difficulty || 1 }).map((item, index) => (
              <Star key={index} size={12} fill="currentColor" />
            ))}
          </span>
        </div>
      </div>

      <p className="mb-3 text-right text-xs font-semibold uppercase tracking-wide text-slate-400">
        {lessonTitle}
      </p>

      {saveError && (
        <Alert variant="error" className="mb-4">
          {saveError}
        </Alert>
      )}

      <div className="animate-fade-in-up">
        {exercise.type === 'drag_drop' && (
          <DragDropExercise key={attemptKey} exercise={exercise} onFinish={handleFinish} />
        )}

        {exercise.type === 'dictation' && (
          <DictationExercise key={attemptKey} exercise={exercise} onFinish={handleFinish} />
        )}

        {exercise.type === 'pronunciation' && (
          <PronunciationExercise key={attemptKey} exercise={exercise} onFinish={handleFinish} onSkip={onSkip} />
        )}
      </div>
    </div>
  );
}
