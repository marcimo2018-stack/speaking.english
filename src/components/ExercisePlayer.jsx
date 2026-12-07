import { useState } from 'react';
import { ArrowLeft, ArrowRight, RefreshCcw, Loader2 } from 'lucide-react';
import { Button, Card, Badge, Alert } from './ui.jsx';
import { getExerciseTypeLabel } from '../lib/utils.js';
import DragDropExercise from './exercises/DragDropExercise.jsx';
import DictationExercise from './exercises/DictationExercise.jsx';
import PronunciationExercise from './exercises/PronunciationExercise.jsx';

export default function ExercisePlayer({
  exercise,
  lessonTitle,
  hasNext,
  onBack,
  onNext,
  saveProgress
}) {
  const [saving, setSaving] = useState(false);
  const [saved, setSaved] = useState(null);
  const [saveError, setSaveError] = useState('');
  const [attemptKey, setAttemptKey] = useState(0);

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
        <Card className="p-8 text-center">
          <Badge className={saved.completed ? 'bg-emerald-50 text-emerald-700' : 'bg-amber-50 text-amber-700'}>
            {saved.completed ? 'Exercício concluído' : 'Exercício registrado'}
          </Badge>

          <p className="mt-6 text-6xl font-extrabold text-slate-900">{saved.score}%</p>
          <p className="mt-3 text-lg font-semibold text-slate-600">
            {saved.completed
              ? 'Excelente! Você concluiu este exercício.'
              : 'Bom treino! Você pode tentar novamente para melhorar a pontuação.'}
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
        <div className="text-right">
          <p className="text-xs font-semibold uppercase text-slate-400">{lessonTitle}</p>
          <p className="text-sm font-bold text-slate-700">{exercise.title}</p>
        </div>
      </div>

      {saveError && (
        <Alert variant="error" className="mb-4">
          {saveError}
        </Alert>
      )}

      {exercise.type === 'drag_drop' && (
        <DragDropExercise key={attemptKey} exercise={exercise} onFinish={handleFinish} />
      )}

      {exercise.type === 'dictation' && (
        <DictationExercise key={attemptKey} exercise={exercise} onFinish={handleFinish} />
      )}

      {exercise.type === 'pronunciation' && (
        <PronunciationExercise key={attemptKey} exercise={exercise} onFinish={handleFinish} />
      )}
    </div>
  );
}
