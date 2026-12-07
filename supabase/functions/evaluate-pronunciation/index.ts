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

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders });
  }

  if (req.method !== 'POST') {
    return json({ error: 'Método não permitido.' }, 405);
  }

  try {
    const apiKey = Deno.env.get('GEMINI_API_KEY');
    if (!apiKey) {
      return json({ ok: false, error: 'GEMINI_API_KEY não configurada no servidor.' }, 500);
    }

    const model = Deno.env.get('GEMINI_MODEL') ?? 'gemini-2.5-flash';

    const body = await req.json();
    const audioBase64 = String(body?.audioBase64 ?? '');
    const mimeType = String(body?.mimeType ?? 'audio/webm');
    const expectedPhrase = String(body?.expectedPhrase ?? '').slice(0, 300);
    const translationHint = String(body?.translationHint ?? '').slice(0, 300);
    const cefrLevel = String(body?.cefrLevel ?? 'a1').toLowerCase();

    if (!audioBase64 || !expectedPhrase) {
      return json({ ok: false, error: 'Áudio ou frase esperada ausente.' }, 400);
    }

    const rubric =
      ['b2', 'c1', 'c2'].includes(cefrLevel)
        ? 'Avalie também naturalidade, ritmo, entonação e precisão de sons conectados.'
        : ['b1'].includes(cefrLevel)
          ? 'Avalie clareza, ritmo e pronúncia de palavras-chave.'
          : 'Priorize inteligibilidade: o aluno conseguiu ser entendido?';

    const prompt = [
      'Você é um avaliador de pronúncia de inglês para alunos brasileiros.',
      'O aluno deveria dizer: "' + expectedPhrase + '".',
      translationHint ? 'Tradução de referência: ' + translationHint + '.' : '',
      'Nível CEFR do aluno: ' + cefrLevel + '.',
      rubric,
      'Analise o áudio e responda somente com JSON válido, sem markdown.',
      'Formato obrigatório: {"transcript":"string","score":0,"feedback":"string","tips":["string"]}',
      'transcript: o que você entendeu da fala em inglês.',
      'score: número inteiro de 0 a 100.',
      'feedback: uma frase curta em português.',
      'tips: lista curta com dicas objetivas em português.'
    ].filter(Boolean).join('\n');

    const response = await fetch(
      'https://generativelanguage.googleapis.com/v1beta/models/' + model + ':generateContent?key=' + apiKey,
      {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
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
        })
      }
    );

    if (!response.ok) {
      const detail = await response.text();
      return json({ ok: false, error: 'Erro na IA: ' + detail.slice(0, 300) }, 502);
    }

    const data = await response.json();
    const rawText = (data?.candidates?.[0]?.content?.parts ?? [])
      .map((part: any) => part?.text ?? '')
      .join('');

    const parsed = parseJson(rawText);

    return json({
      ok: true,
      transcript: parsed?.transcript ?? '',
      score: clampScore(parsed?.score),
      feedback: parsed?.feedback ?? 'Não foi possível gerar um retorno detalhado.',
      tips: Array.isArray(parsed?.tips) ? parsed.tips.filter(Boolean) : []
    });
  } catch (error) {
    return json({ ok: false, error: error?.message ?? 'Erro interno na função de pronúncia.' }, 500);
  }
});
