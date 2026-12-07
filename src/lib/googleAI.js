import { GoogleGenAI } from '@google/genai';

const apiKey = import.meta.env.VITE_GEMINI_API_KEY;
const model = import.meta.env.VITE_GEMINI_MODEL || 'gemini-2.5-flash';

export const isGeminiConfigured = Boolean(apiKey && !String(apiKey).includes('COLE'));

const ai = isGeminiConfigured
  ? new GoogleGenAI({
      apiKey
    })
  : null;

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

function extractText(response) {
  if (!response) return '';

  if (typeof response.text === 'string') {
    return response.text;
  }

  const parts = response.candidates?.[0]?.content?.parts;

  if (Array.isArray(parts)) {
    return parts
      .map((part) => part.text ?? '')
      .join('');
  }

  return '';
}

function parseJson(raw) {
  if (!raw) return {};

  const cleaned = String(raw)
    .replace(/\u0060{3}json/gi, '')
    .replace(/\u0060{3}/g, '')
    .replace(/\u0060/g, '')
    .trim();

  try {
    return JSON.parse(cleaned);
  } catch {
    // tenta extrair apenas o JSON
  }

  const match = cleaned.match(/\{[\s\S]*\}/);

  if (match) {
    try {
      return JSON.parse(match[0]);
    } catch {
      // ignora e retorna vazio
    }
  }

  return {};
}

// ------------------------------------------------------------
// Síntese de voz para ditado
// ------------------------------------------------------------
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

// ------------------------------------------------------------
// Gravação de áudio
// ------------------------------------------------------------
export async function startAudioRecorder({ maxDurationMs = 20000 } = {}) {
  if (!navigator.mediaDevices?.getUserMedia || typeof MediaRecorder === 'undefined') {
    throw new Error('Gravação de áudio não suportada neste navegador.');
  }

  const stream = await navigator.mediaDevices.getUserMedia({
    audio: true
  });

  const mimeTypeCandidates = [
    'audio/webm;codecs=opus',
    'audio/webm',
    'audio/mp4',
    'audio/ogg;codecs=opus'
  ];

  const mimeType =
    mimeTypeCandidates.find((type) => MediaRecorder.isTypeSupported?.(type)) ?? '';

  const recorder = new MediaRecorder(
    stream,
    mimeType ? { mimeType } : undefined
  );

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
    if (event.data && event.data.size > 0) {
      chunks.push(event.data);
    }
  };

  recorder.onstop = () => {
    cleanup();
    resolveBlob(
      new Blob(chunks, {
        type: mimeType || 'audio/webm'
      })
    );
  };

  recorder.onerror = (event) => {
    cleanup();
    rejectBlob(event.error ?? new Error('Falha ao gravar áudio.'));
  };

  timeoutId = setTimeout(() => {
    if (recorder.state !== 'inactive') {
      recorder.stop();
    }
  }, maxDurationMs);

  recorder.start(250);

  return {
    mimeType: mimeType || 'audio/webm',
    stop() {
      if (recorder.state !== 'inactive') {
        recorder.stop();
      }

      return blobPromise;
    },
    blobPromise
  };
}

// ------------------------------------------------------------
// Avaliação de pronúncia com Gemini
// ------------------------------------------------------------
export async function evaluatePronunciation({
  audioBlob,
  expectedPhrase,
  translationHint = ''
}) {
  if (!isGeminiConfigured || !ai) {
    return {
      ok: false,
      error: 'Gemini API não configurado. Preencha VITE_GEMINI_API_KEY no arquivo .env.',
      transcript: '',
      score: 0,
      feedback: '',
      tips: []
    };
  }

  try {
    const base64Audio = await blobToBase64(audioBlob);

    const prompt = [
      'Você é um avaliador de pronúncia de inglês para alunos brasileiros.',
      `O aluno deveria dizer: "${expectedPhrase}".`,
      translationHint ? `Tradução de referência: ${translationHint}.` : '',
      'Analise o áudio enviado e responda somente com JSON válido, sem markdown.',
      'Formato obrigatório: {"transcript":"string","score":0,"feedback":"string","tips":["string"]}',
      'transcript: o que você entendeu da fala em inglês.',
      'score: número inteiro de 0 a 100.',
      'feedback: uma frase curta em português.',
      'tips: lista curta com dicas objetivas em português.'
    ]
      .filter(Boolean)
      .join('\n');

    const response = await ai.models.generateContent({
      model,
      contents: [
        {
          role: 'user',
          parts: [
            {
              inlineData: {
                mimeType: audioBlob.type || 'audio/webm',
                data: base64Audio
              }
            },
            {
              text: prompt
            }
          ]
        }
      ],
      config: {
        temperature: 0.2
      }
    });

    const rawText = extractText(response);
    const parsed = parseJson(rawText);

    return {
      ok: true,
      transcript: parsed.transcript ?? '',
      score: clampScore(parsed.score),
      feedback: parsed.feedback ?? 'Não foi possível gerar um retorno detalhado.',
      tips: Array.isArray(parsed.tips)
        ? parsed.tips.filter(Boolean)
        : []
    };
  } catch (error) {
    return {
      ok: false,
      error: error?.message ?? 'Erro ao avaliar a pronúncia com a IA.',
      transcript: '',
      score: 0,
      feedback: '',
      tips: []
    };
  }
}
