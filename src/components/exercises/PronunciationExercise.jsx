import { useEffect, useRef, useState } from 'react';
import {
  Mic,
  Volume2,
  Clock,
  ArrowRight,
  RefreshCcw,
  Loader2,
  Hand,
  Activity
} from 'lucide-react';
import { Button, Card, Badge, Alert } from '../ui.jsx';
import { playResultSound } from '../../lib/utils.js';
import { urlDoExercicio } from '../../lib/voz.js';
import {
  speakEnglish,
  stopSpeaking,
  startAudioRecorder,
  evaluatePronunciation
} from '../../lib/googleAI.js';

export default function PronunciationExercise({ exercise, onFinish, onSkip }) {
  const data = exercise.data ?? {};

  const [status, setStatus] = useState('idle');
  const [error, setError] = useState('');
  const [result, setResult] = useState(null);
  const [meta, setMeta] = useState(null);
  const [seconds, setSeconds] = useState(0);

  const recorderRef = useRef(null);
  const handledRef = useRef(false);
  const pressingRef = useRef(false);
  const mountedRef = useRef(true);
  const timerRef = useRef(null);
  const lastBlobRef = useRef(null);

  useEffect(() => {
    mountedRef.current = true;

    return () => {
      mountedRef.current = false;
      pressingRef.current = false;
      clearInterval(timerRef.current);
      stopSpeaking();
      if (recorderRef.current) recorderRef.current.stop().catch(() => {});
    };
  }, []);

  async function handleBlob(blob) {
    if (handledRef.current || !mountedRef.current) return;

    handledRef.current = true;
    clearInterval(timerRef.current);
    setStatus('evaluating');

    const evaluation = await evaluatePronunciation({
      audioBlob: blob,
      expectedPhrase: data.phrase,
      translationHint: data.translation
    });

    if (!mountedRef.current) return;

    setMeta(evaluation.meta ?? null);

    if (!evaluation.ok) {
      setError(evaluation.error ?? 'Não foi possível avaliar o áudio.');
      setResult(null);
      setStatus('idle');
      return;
    }

    setResult(evaluation);
    setStatus('result');
    playResultSound(evaluation.score >= 70);
  }

  async function beginRecording(event) {
    event?.preventDefault?.();

    if (status === 'recording' || status === 'evaluating' || status === 'preparing') return;

    if (event?.currentTarget?.setPointerCapture && event.pointerId !== undefined) {
      try {
        event.currentTarget.setPointerCapture(event.pointerId);
      } catch {
        // ignora
      }
    }

    stopSpeaking();
    setError('');
    setResult(null);
    setMeta(null);
    setSeconds(0);
    handledRef.current = false;
    pressingRef.current = true;
    setStatus('preparing');

    try {
      const recorder = await startAudioRecorder({ maxDurationMs: 15000 });

      if (!mountedRef.current) {
        recorder.stop().catch(() => {});
        return;
      }

      recorderRef.current = recorder;

      if (!pressingRef.current) {
        handledRef.current = true;
        recorder.stop().catch(() => {});
        setStatus('idle');
        setError('Segure o botão enquanto fala e solte para enviar.');
        return;
      }

      setStatus('recording');

      timerRef.current = setInterval(() => {
        setSeconds((current) => current + 1);
      }, 1000);

      recorder.blobPromise
        .then(handleBlob)
        .catch((recorderError) => {
          if (!mountedRef.current || handledRef.current) return;
          handledRef.current = true;
          clearInterval(timerRef.current);
          setError(recorderError?.message ?? 'Falha na gravação.');
          setStatus('idle');
        });
    } catch (micError) {
      pressingRef.current = false;
      if (!mountedRef.current) return;
      setError(micError?.message ?? 'Não foi possível acessar o microfone. Permita o uso do microfone.');
      setStatus('idle');
    }
  }

  function endRecording(event) {
    event?.preventDefault?.();
    pressingRef.current = false;
    if (recorderRef.current) recorderRef.current.stop();
  }

  async function resendAudio() {
    if (!lastBlobRef.current) return;
    handledRef.current = false;
    setError('');
    await handleBlob(lastBlobRef.current);
  }

  function resetExercise() {
    clearInterval(timerRef.current);
    setResult(null);
    setMeta(null);
    setError('');
    setStatus('idle');
    setSeconds(0);
    handledRef.current = false;
    pressingRef.current = false;
    recorderRef.current = null;
  }

  const recording = status === 'recording';
  const busy = status === 'evaluating' || status === 'preparing';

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
        <Button variant="outline" onClick={() => speakEnglish(data.phrase, { rate: 1, url: urlDoExercicio(data) })}>
          <Volume2 size={18} />
          Ouvir normal
        </Button>

        <Button variant="outline" onClick={() => speakEnglish(data.phrase, { rate: 0.7, url: urlDoExercicio(data) })}>
          <Clock size={18} />
          Ouvir devagar
        </Button>
      </div>

      {error && <Alert variant="error" className="mt-5">{error}</Alert>}

      <div className="mt-6 flex flex-col items-center">
        <button
          onPointerDown={beginRecording}
          onPointerUp={endRecording}
          onPointerCancel={endRecording}
          onLostPointerCapture={endRecording}
          onContextMenu={(event) => event.preventDefault()}
          disabled={busy}
          className={
            'flex h-28 w-28 touch-none select-none items-center justify-center rounded-full text-white shadow-lg transition disabled:opacity-60 ' +
            (recording
              ? 'scale-110 bg-gradient-to-br from-rose-500 to-red-600 animate-pulse'
              : 'bg-gradient-to-br from-blue-600 to-violet-600')
          }
        >
          {busy ? <Loader2 size={36} className="animate-spin" /> : <Mic size={36} />}
        </button>

        <p className="mt-4 text-center text-sm font-bold text-slate-700">
          {status === 'preparing' && 'Preparando microfone...'}
          {status === 'recording' && 'Gravando... solte para enviar (' + seconds + 's)'}
          {status === 'evaluating' && 'Avaliando sua pronúncia...'}
          {(status === 'idle' || status === 'result') && 'Segure o botão, fale e solte para enviar'}
        </p>

        {(status === 'idle' || status === 'result') && (
          <p className="mt-1 flex items-center gap-1 text-xs text-slate-400">
            <Hand size={12} />
            Mantenha pressionado enquanto fala
          </p>
        )}
      </div>

      {meta && (
        <div className="mt-5 rounded-2xl border border-slate-200 bg-slate-50 p-3">
          <p className="flex items-center gap-1 text-xs font-bold text-slate-600">
            <Activity size={12} />
            Diagnóstico do áudio
          </p>
          <p className="mt-1 text-xs text-slate-500">
            {meta.duration}s · {meta.kb} KB · pico {meta.peak} · {meta.sampleRate} Hz · {meta.format}
          </p>
          {meta.conversionError && (
            <p className="mt-1 text-xs font-bold text-rose-600">
              Conversão falhou: {meta.conversionError}
            </p>
          )}
        </div>
      )}

      {status === 'result' && result && (
        <div className="mt-6 space-y-4">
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

          {(result.raw || result.model) && (
            <div className="rounded-2xl border border-slate-200 bg-slate-50 p-3">
              <p className="text-xs font-bold text-slate-600">Resposta bruta da IA</p>
              <p className="mt-1 break-words text-xs text-slate-500">{result.raw}</p>
              <p className="mt-1 text-xs text-slate-400">modelo: {result.model} · fim: {result.finishReason}</p>
            </div>
          )}

          {result.feedback && <Alert variant="info">{result.feedback}</Alert>}

          {result.tips?.length > 0 && (
            <div className="rounded-2xl border border-amber-200 bg-amber-50 p-4">
              <p className="text-sm font-bold text-amber-900">Dicas para melhorar</p>
              <ul className="mt-2 list-disc pl-5 text-sm text-amber-900">
                {result.tips.map((tip, index) => (
                  <li key={index}>{tip}</li>
                ))}
              </ul>
            </div>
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
              tips: result?.tips ?? [],
              meta
            })
          }
          disabled={!result?.ok}
        >
          Continuar
          <ArrowRight size={18} />
        </Button>
      </div>

      <button
        type="button"
        onClick={() => onSkip?.()}
        className="mt-4 w-full rounded-2xl border border-slate-300 bg-white px-4 py-3 text-sm font-extrabold text-slate-600 transition hover:bg-slate-50 active:scale-[0.99]"
      >
        Não posso falar agora — pular esta questão
      </button>
    </Card>
  );
}
