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

function sleep(ms: number) {
  return new Promise((resolve) => setTimeout(resolve, ms));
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
        return await response.json();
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

    const rubric = ['b2', 'c1', 'c2'].includes(cefrLevel)
      ? 'Avalie também naturalidade, ritmo e entonação.'
      : cefrLevel === 'b1'
        ? 'Avalie clareza, ritmo e pronúncia de palavras-chave.'
        : 'Priorize inteligibilidade: o aluno conseguiu ser entendido?';

    const prompt = [
      'Você é um avaliador de pronúncia de inglês para alunos brasileiros.',
      'O aluno deveria dizer: "' + expectedPhrase + '".',
      translationHint ? 'Tradução de referência: ' + translationHint + '.' : '',
      'Nível CEFR: ' + cefrLevel + '.',
      rubric,
      'Transcreva exatamente o que ouvir no áudio.',
      'Responda somente com JSON válido, sem markdown.',
      'Formato: {"transcript":"string","score":0,"feedback":"string","tips":["string"]}',
      'score: inteiro de 0 a 100. feedback e tips em português.'
    ].filter(Boolean).join('\n');

    const data = await callGemini(apiKey, {
      contents: [
        {
          role: 'user',
          parts: [
            { inlineData: { mimeType, data: audioBase64 } },
            { text: prompt }
          ]
        }
      ],
      generationConfig: { temperature: 0.2, maxOutputTokens: 600 }
    });

    const rawText = (data?.candidates?.[0]?.content?.parts ?? [])
      .map((part: any) => part?.text ?? '')
      .join('');

    const parsed = parseJson(rawText);

    return json({
      ok: true,
      transcript: parsed?.transcript ?? '',
      score: clampScore(parsed?.score),
      feedback: parsed?.feedback ?? 'Avaliação concluída.',
      tips: Array.isArray(parsed?.tips) ? parsed.tips.filter(Boolean) : []
    });
  } catch (error) {
    const message = String(error?.message ?? '');

    if (message.startsWith('IA_OCUPADA')) {
      return json({
        ok: false,
        error: 'A IA está sobrecarregada agora. Toque em Reenviar áudio em alguns segundos.'
      });
    }

    return json({ ok: false, error: message || 'Erro interno na avaliação.' });
  }
});
