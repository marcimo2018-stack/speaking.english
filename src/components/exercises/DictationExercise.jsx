import { useEffect, useMemo, useState } from 'react';
import { Volume2, Clock, Check, ArrowRight } from 'lucide-react';
import { Button, Card, Badge, Alert } from '../ui.jsx';
import { textToWords, clampScore, playResultSound, cn } from '../../lib/utils.js';
import { urlDoExercicio } from '../../lib/voz.js';
import { speakEnglish, stopSpeaking } from '../../lib/googleAI.js';

export default function DictationExercise({ exercise, onFinish }) {
  const data = exercise.data ?? {};
  const [input, setInput] = useState('');
  const [result, setResult] = useState(null);

  const expectedWords = useMemo(
    () => textToWords(data.text),
    [exercise.id]
  );

  useEffect(() => {
    return () => {
      stopSpeaking();
    };
  }, []);

  function checkAnswer() {
    const userWords = textToWords(input);

    const wordResults = expectedWords.map((word, index) => ({
      word,
      correct: userWords[index] === word
    }));

    const correctCount = wordResults.filter((item) => item.correct).length;
    const extraCount = Math.max(0, userWords.length - expectedWords.length);

    const isPerfect =
      expectedWords.length > 0 &&
      correctCount === expectedWords.length &&
      extraCount === 0;

    let score = expectedWords.length
      ? Math.round((correctCount / expectedWords.length) * 100)
      : 0;

    score = clampScore(score - extraCount * 5);

    if (isPerfect) score = 100;

    setResult({
      wordResults,
      userWords,
      score,
      completed: isPerfect
    });

    playResultSound(isPerfect);
  }

  return (
    <Card className="p-5">
      <Badge>Ditado</Badge>

      <p className="mt-3 text-lg font-bold text-slate-900">
        Ouça a frase em inglês e escreva exatamente o que ouvir.
      </p>

      <div className="mt-4 flex flex-col gap-3 sm:flex-row">
        <Button variant="outline" onClick={() => speakEnglish(data.text, { rate: 1, url: urlDoExercicio(data) })}>
          <Volume2 size={18} />
          Velocidade normal
        </Button>

        <Button variant="outline" onClick={() => speakEnglish(data.text, { rate: 0.7, url: urlDoExercicio(data) })}>
          <Clock size={18} />
          Velocidade lenta
        </Button>
      </div>

      <div className="mt-5">
        <label className="mb-2 block text-sm font-bold text-slate-700">
          Sua resposta
        </label>
        <textarea
          value={input}
          onChange={(event) => {
            setInput(event.target.value);
            setResult(null);
          }}
          rows={3}
          className="w-full rounded-2xl border border-slate-300 bg-white p-4 text-slate-900 outline-none transition focus:border-blue-500 focus:ring-2 focus:ring-blue-200"
          placeholder="Digite aqui a frase em inglês..."
        />
      </div>

      {result && (
        <div className="mt-5 space-y-4">
          <Alert variant={result.completed ? 'success' : 'warning'}>
            Pontuação: {result.score}%
          </Alert>

          <div>
            <p className="mb-2 text-sm font-bold text-slate-700">
              Comparação palavra por palavra
            </p>
            <div className="flex flex-wrap gap-2">
              {result.wordResults.map((item, index) => (
                <span
                  key={`${item.word}-${index}`}
                  className={cn(
                    'rounded-xl border px-3 py-2 text-sm font-semibold',
                    item.correct
                      ? 'border-emerald-300 bg-emerald-50 text-emerald-800'
                      : 'border-rose-300 bg-rose-50 text-rose-800'
                  )}
                >
                  {item.word}
                </span>
              ))}
            </div>
          </div>

          <div className="rounded-2xl bg-slate-50 px-4 py-3 text-sm text-slate-600">
            <p>
              <strong>Tradução:</strong> {data.translation}
            </p>
          </div>
        </div>
      )}

      <div className="mt-6 flex flex-col gap-3 sm:flex-row">
        <Button variant="success" onClick={checkAnswer} disabled={!input.trim()}>
          <Check size={18} />
          Verificar
        </Button>

        <Button
          onClick={() =>
            onFinish(result.score, result.completed, {
              userAnswer: input,
              expected: data.text
            })
          }
          disabled={!result}
        >
          Continuar
          <ArrowRight size={18} />
        </Button>
      </div>
    </Card>
  );
}
