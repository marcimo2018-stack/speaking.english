import { supabase } from './supabase.js';

function clampScore(value) {
  const score = Number.parseInt(value, 10);
  if (Number.isNaN(score)) return 0;
  return Math.max(0, Math.min(100, score));
}

async function blobToBase64(blob) {
  const arrayBuffer = await blob.arrayBuffer();
  const bytes = new Uint8Array(arrayBuffer);

  let binary = '';
  const chunkSize = 0x8000;

  for (let i = 0; i < bytes.length; i += chunkSize) {
    binary += String.fromCharCode(...bytes.subarray(i, i + chunkSize));
  }

  return btoa(binary);
}

async function extractFunctionError(error, fallback) {
  let message = error?.message ?? fallback;

  try {
    const body = await error?.context?.json();
    if (body?.error) message = body.error;
  } catch {
    // ignora
  }

  return message;
}

export function getEnglishVoices() {
  if (!('speechSynthesis' in window)) return [];

  return window.speechSynthesis
    .getVoices()
    .filter((voice) => voice.lang?.toLowerCase().startsWith('en'));
}

export function speakEnglish(text, { rate = 1, onEnd } = {}) {
  if (!('speechSynthesis' in window)) {
    onEnd?.();
    return;
  }

  window.speechSynthesis.cancel();

  const utterance = new SpeechSynthesisUtterance(text);
  utterance.lang = 'en-US';
  utterance.rate = rate;
  utterance.pitch = 1;

  const voices = getEnglishVoices();

  const preferredVoice =
    voices.find((voice) => voice.lang === 'en-US' && /google|natural|zira|sara|aria/i.test(voice.name)) ||
    voices.find((voice) => voice.lang === 'en-US') ||
    voices[0];

  if (preferredVoice) {
    utterance.voice = preferredVoice;
  }

  if (onEnd) {
    utterance.onend = onEnd;
    utterance.onerror = onEnd;
  }

  window.speechSynthesis.speak(utterance);
}

export function stopSpeaking() {
  if ('speechSynthesis' in window) {
    window.speechSynthesis.cancel();
  }
}

export async function startAudioRecorder({ maxDurationMs = 20000 } = {}) {
  if (!navigator.mediaDevices?.getUserMedia || typeof MediaRecorder === 'undefined') {
    throw new Error('Gravação de áudio não suportada neste navegador.');
  }

  const stream = await navigator.mediaDevices.getUserMedia({ audio: true });

  const mimeTypeCandidates = [
    'audio/webm;codecs=opus',
    'audio/webm',
    'audio/mp4',
    'audio/ogg;codecs=opus'
  ];

  const mimeType =
    mimeTypeCandidates.find((type) => MediaRecorder.isTypeSupported?.(type)) ?? '';

  const recorder = new MediaRecorder(stream, mimeType ? { mimeType } : undefined);
  const chunks = [];
  let timeoutId;
  let resolveBlob;
  let rejectBlob;

  const blobPromise = new Promise((resolve, reject) => {
    resolveBlob = resolve;
    rejectBlob = reject;
  });

  const cleanup = () => {
    clearTimeout(timeoutId);
    stream.getTracks().forEach((track) => track.stop());
  };

  recorder.ondataavailable = (event) => {
    if (event.data && event.data.size > 0) chunks.push(event.data);
  };

  recorder.onstop = () => {
    cleanup();
    resolveBlob(new Blob(chunks, { type: mimeType || 'audio/webm' }));
  };

  recorder.onerror = (event) => {
    cleanup();
    rejectBlob(event.error ?? new Error('Falha ao gravar áudio.'));
  };

  timeoutId = setTimeout(() => {
    if (recorder.state !== 'inactive') recorder.stop();
  }, maxDurationMs);

  recorder.start(250);

  return {
    mimeType: mimeType || 'audio/webm',
    stop() {
      if (recorder.state !== 'inactive') recorder.stop();
      return blobPromise;
    },
    blobPromise
  };
}

export async function evaluatePronunciation({
  audioBlob,
  expectedPhrase,
  translationHint = ''
}) {
  if (!supabase) {
    return {
      ok: false,
      error: 'Supabase não configurado.',
      transcript: '',
      score: 0,
      feedback: '',
      tips: []
    };
  }

  try {
    const audioBase64 = await blobToBase64(audioBlob);

    let cefrLevel = 'a1';
    try {
      cefrLevel = window.localStorage.getItem('english_ai_current_level') || 'a1';
    } catch {
      // ignora
    }

    const { data, error } = await supabase.functions.invoke('evaluate-pronunciation', {
      body: {
        audioBase64,
        mimeType: audioBlob.type || 'audio/webm',
        expectedPhrase,
        translationHint,
        cefrLevel
      }
    });

    if (error) {
      const message = await extractFunctionError(error, 'Erro ao avaliar pronúncia.');
      return { ok: false, error: message, transcript: '', score: 0, feedback: '', tips: [] };
    }

    return {
      ok: Boolean(data?.ok),
      transcript: data?.transcript ?? '',
      score: clampScore(data?.score),
      feedback: data?.feedback ?? '',
      tips: Array.isArray(data?.tips) ? data.tips.filter(Boolean) : [],
      error: data?.error
    };
  } catch (error) {
    return {
      ok: false,
      error: error?.message ?? 'Erro ao avaliar a pronúncia.',
      transcript: '',
      score: 0,
      feedback: '',
      tips: []
    };
  }
}
