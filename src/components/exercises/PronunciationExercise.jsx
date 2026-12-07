import { useEffect, useRef, useState } from 'react';
import {
  Mic,
  Square,
  Volume2,
  Clock,
  ArrowRight,
  RefreshCcw,
  Loader2
} from 'lucide-react';
import { Button, Card, Badge, Alert } from '../ui.jsx';
import { playResultSound } from '../../lib/utils.js';
import {
  speakEnglish,
  stopSpeaking,
  startAudioRecorder,
  evaluatePronunciation
} from '../../lib/googleAI.js';

export default function PronunciationExercise({ exercise, onFinish }) {
  const data = exercise.data ?? {};

  const [status, setStatus] = useState('idle');
  const [error, setError] = useState('');
  const [result, setResult] = useState(null);

  const recorderRef = useRef(null);
  const handledRef = useRef(false);
  const mountedRef = useRef(true);

  useEffect(() => {
    mountedRef.current = true;

    return () => {
      mountedRef.current = false;
      stopSpeaking();

      if (recorderRef.current && !handledRef.current) {
        recorderRef.current.stop().catch(() => {});
      }
    };
  }, []);

  async function processBlob(blob) {
    if (handledRef.current || !mountedRef.current) return;

    handledRef.current = true;
    setStatus('evaluating');

    const evaluation = await evaluatePronunciation({
      audioBlob: blob,
      expectedPhrase: data.phrase,
      translationHint: data.translation
    });

    if (!mountedRef.current) return;

    setResult(evaluation);
    setStatus('result');

    if (evaluation.ok) {
      playResultSound(evaluation.score >= 70);
    }
  }

  async function startRecording() {
    setError('');
    setResult(null);
    handledRef.current = false;
    setStatus('recording');

    try {
      const recorder = await startAudioRecorder({
        maxDurationMs: 15000
      });

      if (!mountedRef.current) {
        recorder.stop().catch(() => {});
        return;
      }

      recorderRef.current = recorder;

      recorder.blobPromise
        .then(processBlob)
        .catch((recorderError) => {
          if (!mountedRef.current || handledRef.current) return;

          handledRef.current = true;
          setError(recorderError?.message ?? 'Falha na gravação.');
          setStatus('idle');
        });
    } catch (micError) {
      if (!mountedRef.current) return;

      setError(micError?.message ?? 'Não foi possível acessar o microfone.');
      setStatus('idle');
    }
  }

  function stopRecording() {
    if (recorderRef.current) {
      recorderRef.current.stop();
    }
  }

  function resetExercise() {
    setResult(null);
    setError('');
    setStatus('idle');
    handledRef.current = false;
    recorderRef.current = null;
  }

  return (
    <Card className="p-5">
      <Badge>Pronúncia com IA</Badge>

      <p className="mt-3 text-2xl font-extrabold text-slate-900">{data.phrase}</p>
      <p className="mt-1 text-sm text-slate-500">{data.translation}</p>

      {data.hint && (
        <div className="mt-4 rounded-2xl bg-blue-50 px-4 py-3 text-sm text-blue-900">
          Dica: {data.hint}
        </div>
      )}

      <div className="mt-4 flex flex-col gap-3 sm:flex-row">
        <Button variant="outline" onClick={() => speakEnglish(data.phrase, { rate: 1 })}>
          <Volume2 size={18} />
          Ouvir normal
        </Button>

        <Button variant="outline" onClick={() => speakEnglish(data.phrase, { rate: 0.7 })}>
          <Clock size={18} />
          Ouvir devagar
        </Button>
      </div>

      {error && (
        <Alert variant="error" className="mt-5">
          {error}
        </Alert>
      )}

      <div className="mt-6">
        {status === 'idle' && (
          <Button variant="danger" onClick={startRecording}>
            <Mic size={18} />
            Iniciar gravação
          </Button>
        )}

        {status === 'recording' && (
          <Button variant="danger" onClick={stopRecording}>
            <Square size={18} />
            Parar gravação
          </Button>
        )}

        {status === 'evaluating' && (
          <div className="flex items-center gap-3 text-slate-600">
            <Loader2 className="animate-spin" size={22} />
            <p className="font-semibold">Avaliando pronúncia com IA...</p>
          </div>
        )}
      </div>

      {status === 'result' && result && (
        <div className="mt-6 space-y-4">
          {!result.ok ? (
            <Alert variant="error">
              {result.error || 'Não foi possível avaliar a pronúncia.'}
            </Alert>
          ) : (
            <>
              <div className="rounded-2xl bg-slate-50 p-4">
                <p className="text-5xl font-extrabold text-slate-900">{result.score}%</p>
                <p className="mt-2 text-sm font-semibold text-slate-600">
                  {result.score >= 80
                    ? 'Excelente pronúncia!'
                    : result.score >= 60
                      ? 'Boa pronúncia! Continue praticando.'
                      : 'Vamos praticar mais um pouco.'}
                </p>
              </div>

              <div className="rounded-2xl border border-slate-200 p-4">
                <p className="text-sm font-bold text-slate-700">A IA compreendeu:</p>
                <p className="mt-2 text-lg font-semibold text-slate-900">
                  {result.transcript || 'Nenhuma fala identificada.'}
                </p>
              </div>

              {result.feedback && (
                <Alert variant="info">{result.feedback}</Alert>
              )}

              {result.tips?.length > 0 && (
                <div className="rounded-2xl border border-amber-200 bg-amber-50 p-4">
                  <p className="text-sm font-bold text-amber-900">Dicas para melhorar</p>
                  <ul className="mt-2 list-disc pl-5 text-sm text-amber-900">
                    {result.tips.map((tip, index) => (
                      <li key={`${tip}-${index}`}>{tip}</li>
                    ))}
                  </ul>
                </div>
              )}
            </>
          )}
        </div>
      )}

      <div className="mt-6 flex flex-col gap-3 sm:flex-row">
        <Button variant="outline" onClick={resetExercise}>
          <RefreshCcw size={18} />
          Tentar novamente
        </Button>

        <Button
          onClick={() =>
            onFinish(result?.score ?? 0, (result?.score ?? 0) >= 70, {
              transcript: result?.transcript ?? '',
              feedback: result?.feedback ?? '',
              tips: result?.tips ?? []
            })
          }
          disabled={!result?.ok}
        >
          Continuar
          <ArrowRight size={18} />
        </Button>
      </div>
    </Card>
  );
}
