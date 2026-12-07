import { supabase } from './supabase.js';

function clampScore(value) {
  const score = Number.parseInt(value, 10);
  if (Number.isNaN(score)) return 0;
  return Math.max(0, Math.min(100, score));
}

function arrayBufferToBase64(buffer) {
  const bytes = new Uint8Array(buffer);
  let binary = '';
  const chunkSize = 0x8000;

  for (let i = 0; i < bytes.length; i += chunkSize) {
    binary += String.fromCharCode(...bytes.subarray(i, i + chunkSize));
  }

  return btoa(binary);
}

function encodeWav(samples, sampleRate) {
  const buffer = new ArrayBuffer(44 + samples.length * 2);
  const view = new DataView(buffer);

  const writeString = (offset, text) => {
    for (let i = 0; i < text.length; i += 1) {
      view.setUint8(offset + i, text.charCodeAt(i));
    }
  };

  writeString(0, 'RIFF');
  view.setUint32(4, 36 + samples.length * 2, true);
  writeString(8, 'WAVE');
  writeString(12, 'fmt ');
  view.setUint32(16, 16, true);
  view.setUint16(20, 1, true);
  view.setUint16(22, 1, true);
  view.setUint32(24, sampleRate, true);
  view.setUint32(28, sampleRate * 2, true);
  view.setUint16(32, 2, true);
  view.setUint16(34, 16, true);
  writeString(36, 'data');
  view.setUint32(40, samples.length * 2, true);

  let offset = 44;

  for (let i = 0; i < samples.length; i += 1) {
    const sample = Math.max(-1, Math.min(1, samples[i]));
    view.setInt16(offset, sample < 0 ? sample * 0x8000 : sample * 0x7fff, true);
    offset += 2;
  }

  return buffer;
}

async function blobToWav(blob) {
  const AudioCtx = window.AudioContext || window.webkitAudioContext;
  const OfflineCtx = window.OfflineAudioContext || window.webkitOfflineAudioContext;

  if (!AudioCtx || !OfflineCtx) {
    throw new Error('Este navegador não suporta conversão de áudio.');
  }

  const arrayBuffer = await blob.arrayBuffer();
  const context = new AudioCtx();

  let audioBuffer;

  try {
    audioBuffer = await context.decodeAudioData(arrayBuffer.slice(0));
  } finally {
    if (context.close) context.close();
  }

  const sampleRate = 16000;
  const frames = Math.max(1, Math.ceil(audioBuffer.duration * sampleRate));
  const offline = new OfflineCtx(1, frames, sampleRate);

  const source = offline.createBufferSource();
  source.buffer = audioBuffer;
  source.connect(offline.destination);
  source.start(0);

  const rendered = await offline.startRendering();
  const samples = rendered.getChannelData(0);

  return {
    base64: arrayBufferToBase64(encodeWav(samples, sampleRate)),
    duration: audioBuffer.duration
  };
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

  if (preferredVoice) utterance.voice = preferredVoice;

  if (onEnd) {
    utterance.onend = onEnd;
    utterance.onerror = onEnd;
  }

  window.speechSynthesis.speak(utterance);
}

export function stopSpeaking() {
  if ('speechSynthesis' in window) window.speechSynthesis.cancel();
}

export async function startAudioRecorder({ maxDurationMs = 15000 } = {}) {
  if (!navigator.mediaDevices?.getUserMedia || typeof MediaRecorder === 'undefined') {
    throw new Error('Gravação de áudio não suportada neste navegador.');
  }

  const stream = await navigator.mediaDevices.getUserMedia({
    audio: {
      channelCount: 1,
      echoCancellation: true,
      noiseSuppression: true,
      autoGainControl: true
    }
  });

  const candidates = [
    'audio/webm;codecs=opus',
    'audio/webm',
    'audio/mp4',
    'audio/ogg;codecs=opus'
  ];

  const mimeType = candidates.find((type) => MediaRecorder.isTypeSupported?.(type)) ?? '';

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

  recorder.start(200);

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
  const empty = { ok: false, transcript: '', score: 0, feedback: '', tips: [] };

  if (!supabase) {
    return { ...empty, error: 'Supabase não configurado.' };
  }

  if (!audioBlob || audioBlob.size < 1200) {
    return { ...empty, error: 'Nenhuma fala capturada. Segure o botão e fale enquanto estiver pressionado.' };
  }

  try {
    let audioBase64;
    let mimeType = 'audio/wav';
    let duration = 0;

    try {
      const wav = await blobToWav(audioBlob);
      audioBase64 = wav.base64;
      duration = wav.duration;
    } catch {
      audioBase64 = arrayBufferToBase64(await audioBlob.arrayBuffer());
      mimeType = audioBlob.type || 'audio/webm';
    }

    if (duration && duration < 0.4) {
      return { ...empty, error: 'Áudio muito curto. Segure o botão e fale a frase inteira.' };
    }

    let cefrLevel = 'a1';
    try {
      cefrLevel = window.localStorage.getItem('english_ai_current_level') || 'a1';
    } catch {
      // ignora
    }

    const { data, error } = await supabase.functions.invoke('evaluate-pronunciation', {
      body: {
        audioBase64,
        mimeType,
        expectedPhrase,
        translationHint,
        cefrLevel
      }
    });

    if (error) {
      return { ...empty, error: await extractFunctionError(error, 'Erro ao avaliar pronúncia.') };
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
    return { ...empty, error: error?.message ?? 'Erro ao avaliar a pronúncia.' };
  }
}
