const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS'
};

function json(payload: unknown, status = 200) {
  return new Response(JSON.stringify(payload), {
    status,
    headers: { ...corsHeaders, 'Content-Type': 'application/json' }
  });
}

function clampScore(value: unknown) {
  const score = Number.parseInt(String(value ?? '0'), 10);
  if (Number.isNaN(score)) return 0;
  return Math.max(0, Math.min(100, score));
}

function sleep(ms: number) {
  return new Promise((resolve) => setTimeout(resolve, ms));
}

function extractText(data: any) {
  const parts = data?.candidates?.[0]?.content?.parts ?? [];
  return parts.map((part: any) => part?.text ?? '').join('').trim();
}

function parseJson(raw: string) {
  const cleaned = String(raw ?? '')
    .replace(/\u0060{3}json/gi, '')
    .replace(/\u0060{3}/g, '')
    .replace(/\u0060/g, '')
    .trim();

  try {
    return JSON.parse(cleaned);
  } catch {
    const match = cleaned.match(/\{[\s\S]*\}/);
    if (match) {
      try {
        return JSON.parse(match[0]);
      } catch {
        return {};
      }
    }
    return {};
  }
}

async function callGemini(apiKey: string, payload: unknown) {
  const preferred = Deno.env.get('GEMINI_MODEL') ?? 'gemini-2.5-flash';

  const models = Array.from(new Set([
    preferred,
    'gemini-2.0-flash',
    'gemini-flash-latest',
    'gemini-1.5-flash'
  ]));

  let lastDetail = '';

  for (const model of models) {
    for (let attempt = 0; attempt < 3; attempt += 1) {
      const response = await fetch(
        'https://generativelanguage.googleapis.com/v1beta/models/' + model + ':generateContent?key=' + apiKey,
        {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify(payload)
        }
      );

      if (response.ok) {
        const data = await response.json();
        return { data, model };
      }

      lastDetail = await response.text();

      const retryable = response.status === 503 || response.status === 429 || response.status === 500;
      if (!retryable) break;

      await sleep(700 * (attempt + 1));
    }
  }

  throw new Error('IA_OCUPADA:' + lastDetail.slice(0, 200));
}

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: corsHeaders });
  if (req.method !== 'POST') return json({ ok: false, error: 'Método não permitido.' }, 405);

  try {
    const apiKey = Deno.env.get('GEMINI_API_KEY');
    if (!apiKey) return json({ ok: false, error: 'GEMINI_API_KEY não configurada no servidor.' }, 500);

    const body = await req.json();
    const audioBase64 = String(body?.audioBase64 ?? '');
    const mimeType = String(body?.mimeType ?? 'audio/wav');
    const expectedPhrase = String(body?.expectedPhrase ?? '').slice(0, 300);
    const translationHint = String(body?.translationHint ?? '').slice(0, 300);
    const cefrLevel = String(body?.cefrLevel ?? 'a1').toLowerCase();

    if (!audioBase64 || !expectedPhrase) {
      return json({ ok: false, error: 'Áudio ou frase esperada ausente.' }, 400);
    }

    const prompt = [
      'Você avalia pronúncia de inglês de alunos brasileiros.',
      'Frase que o aluno deveria dizer: "' + expectedPhrase + '".',
      translationHint ? 'Tradução: ' + translationHint + '.' : '',
      'Nível CEFR: ' + cefrLevel + '.',
      'PASSO 1: transcreva literalmente o que você ouve no áudio, mesmo se a pronúncia estiver ruim ou incompleta.',
      'PASSO 2: compare com a frase esperada e dê uma nota de 0 a 100.',
      'IMPORTANTE: nunca deixe transcript vazio se houver qualquer voz no áudio. Escreva o que ouviu, mesmo aproximado.',
      'Só use transcript vazio se o áudio for realmente silêncio.',
      'feedback: uma frase curta em português. tips: até 3 dicas curtas em português.'
    ].filter(Boolean).join('\n');

    const { data, model } = await callGemini(apiKey, {
      contents: [
        {
          role: 'user',
          parts: [
            { inlineData: { mimeType, data: audioBase64 } },
            { text: prompt }
          ]
        }
      ],
      generationConfig: {
        temperature: 0.2,
        maxOutputTokens: 1024,
        responseMimeType: 'application/json',
        responseSchema: {
          type: 'OBJECT',
          properties: {
            transcript: { type: 'STRING' },
            score: { type: 'INTEGER' },
            feedback: { type: 'STRING' },
            tips: { type: 'ARRAY', items: { type: 'STRING' } }
          },
          required: ['transcript', 'score', 'feedback', 'tips']
        }
      }
    });

    const rawText = extractText(data);
    const parsed = parseJson(rawText);

    const transcript = String(parsed?.transcript ?? '').trim();
    const score = clampScore(parsed?.score);

    return json({
      ok: true,
      transcript,
      score,
      feedback: parsed?.feedback ?? (transcript ? 'Avaliação concluída.' : 'Não foi possível entender o áudio.'),
      tips: Array.isArray(parsed?.tips) ? parsed.tips.filter(Boolean) : [],
      raw: rawText.slice(0, 600),
      model,
      finishReason: data?.candidates?.[0]?.finishReason ?? ''
    });
  } catch (error) {
    const message = String(error?.message ?? '');

    if (message.startsWith('IA_OCUPADA')) {
      return json({ ok: false, error: 'A IA está sobrecarregada agora. Toque em Reenviar áudio em alguns segundos.' });
    }

    return json({ ok: false, error: message || 'Erro interno na avaliação.' });
  }
});
