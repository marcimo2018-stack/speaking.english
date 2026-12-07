import { useState } from 'react';
import { GraduationCap, ArrowRight, CheckCircle2 } from 'lucide-react';
import { Button, Card, Badge, ProgressBar, Alert } from './ui.jsx';

const QUESTIONS = [
  {
    level: 'A1',
    prompt: 'Como se diz "Eu estou feliz" em inglês?',
    options: ['I am happy', 'I is happy', 'I are happy', 'I be happy'],
    answer: 0
  },
  {
    level: 'A1',
    prompt: 'Complete: She ___ coffee every morning.',
    options: ['likes', 'like', 'liking', 'liked'],
    answer: 0
  },
  {
    level: 'A2',
    prompt: 'Como se diz "Ontem eu estudei inglês"?',
    options: [
      'I studied English yesterday',
      'I study English yesterday',
      'I am study English yesterday',
      'I studied English tomorrow'
    ],
    answer: 0
  },
  {
    level: 'B1',
    prompt: 'Complete: I have lived here ___ 2020.',
    options: ['since', 'for', 'already', 'yet'],
    answer: 0
  },
  {
    level: 'B2',
    prompt: 'Complete: If I had known, I ___ you.',
    options: ['would have called', 'would call', 'will call', 'called'],
    answer: 0
  }
];

function levelFromScore(score) {
  if (score <= 40) return 'a1';
  if (score <= 60) return 'a2';
  if (score <= 80) return 'b1';
  return 'b2';
}

export default function PlacementScreen({ onComplete }) {
  const [index, setIndex] = useState(0);
  const [selected, setSelected] = useState(null);
  const [answers, setAnswers] = useState([]);
  const [finished, setFinished] = useState(false);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState('');

  const question = QUESTIONS[index];
  const correctCount = answers.filter(Boolean).length;
  const score = Math.round((correctCount / QUESTIONS.length) * 100);
  const level = levelFromScore(score);

  function confirmAnswer() {
    if (selected === null) return;

    setAnswers((current) => [...current, selected === question.answer]);
    setSelected(null);

    if (index < QUESTIONS.length - 1) {
      setIndex((current) => current + 1);
    } else {
      setFinished(true);
    }
  }

  async function handleFinish() {
    setSaving(true);
    setError('');

    try {
      await onComplete({
        cefr_level: level,
        placement_completed: true,
        placement_score: score,
        current_module_id: null,
        current_lesson_id: null
      });
    } catch (saveError) {
      setError(saveError?.message ?? 'Não foi possível salvar seu nivelamento.');
    } finally {
      setSaving(false);
    }
  }

  if (finished) {
    return (
      <div className="mx-auto max-w-2xl">
        <Card className="animate-pop-in p-8 text-center">
          <Badge>Resultado do nivelamento</Badge>
          <p className="mt-6 text-6xl font-extrabold text-slate-900">{score}%</p>
          <p className="mt-3 text-2xl font-extrabold uppercase text-blue-700">
            Nível {level.toUpperCase()}
          </p>
          <p className="mt-3 text-sm text-slate-600">
            Você acertou {correctCount} de {QUESTIONS.length} perguntas.
            Vamos começar por aqui e avançar com domínio mínimo de 80%.
          </p>

          {error && <Alert variant="error" className="mt-4">{error}</Alert>}

          <Button className="mt-8 w-full" onClick={handleFinish} disabled={saving}>
            {saving ? 'Salvando...' : 'Começar minha trilha'}
            <ArrowRight size={18} />
          </Button>
        </Card>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-2xl">
      <div className="mb-4 flex items-center gap-3">
        <span className="flex h-12 w-12 items-center justify-center rounded-2xl bg-gradient-to-br from-blue-600 to-violet-600 text-white">
          <GraduationCap size={22} />
        </span>
        <div>
          <h1 className="text-xl font-extrabold text-slate-900">Nivelamento inicial</h1>
          <p className="text-sm text-slate-500">
            5 perguntas progressivas para definir seu ponto de partida.
          </p>
        </div>
      </div>

      <Card className="p-5">
        <div className="mb-4 flex items-center justify-between">
          <Badge>{question.level}</Badge>
          <span className="text-xs font-bold text-slate-500">
            {index + 1}/{QUESTIONS.length}
          </span>
        </div>

        <ProgressBar value={((index + 1) / QUESTIONS.length) * 100} className="mb-5" />

        <p className="text-lg font-bold text-slate-900">{question.prompt}</p>

        <div className="mt-4 space-y-2">
          {question.options.map((option, optionIndex) => (
            <button
              key={option}
              onClick={() => setSelected(optionIndex)}
              className={
                'w-full rounded-2xl border px-4 py-3 text-left text-sm font-semibold transition ' +
                (selected === optionIndex
                  ? 'border-blue-500 bg-blue-50 text-blue-800'
                  : 'border-slate-200 bg-white text-slate-700 hover:bg-slate-50')
              }
            >
              {option}
            </button>
          ))}
        </div>

        <Button className="mt-5 w-full" onClick={confirmAnswer} disabled={selected === null}>
          <CheckCircle2 size={18} />
          Confirmar resposta
        </Button>
      </Card>
    </div>
  );
}
