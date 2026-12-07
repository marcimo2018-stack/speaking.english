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

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders });
  }

  if (req.method !== 'POST') {
    return json({ error: 'Método não permitido.' }, 405);
  }

  try {
    const authHeader = req.headers.get('Authorization') ?? '';
    const supabaseUrl = Deno.env.get('SUPABASE_URL');
    const supabaseAnonKey = Deno.env.get('SUPABASE_ANON_KEY');

    if (!supabaseUrl || !supabaseAnonKey) {
      return json({ error: 'Configuração do Supabase ausente na função.' }, 500);
    }

    const { createClient } = await import('npm:@supabase/supabase-js@2');

    const supabase = createClient(supabaseUrl, supabaseAnonKey, {
      global: { headers: { Authorization: authHeader } }
    });

    const { data: userData, error: userError } = await supabase.auth.getUser();

    if (userError || !userData?.user) {
      return json({ error: 'Faça login para usar o Tutor IA.' }, 401);
    }

    const apiKey = Deno.env.get('GEMINI_API_KEY');
    if (!apiKey) {
      return json({ error: 'GEMINI_API_KEY não configurada no servidor.' }, 500);
    }

    const model = Deno.env.get('GEMINI_MODEL') ?? 'gemini-2.5-flash';

    const body = await req.json();
    const message = String(body?.message ?? '').slice(0, 2000);
    const context = body?.context ?? {};
    const history = Array.isArray(body?.history) ? body.history.slice(-10) : [];

    if (!message.trim()) {
      return json({ error: 'Mensagem vazia.' }, 400);
    }

    const level = String(context?.cefrLevel ?? 'a1').toLowerCase();
    const languageRule =
      level === 'b1'
        ? 'Use 70% inglês e 30% português.'
        : ['b2', 'c1', 'c2'].includes(level)
          ? 'Responda 100% em inglês, salvo se o aluno pedir português.'
          : 'Explique em português e use inglês nos exemplos.';

    const systemInstruction = [
      'Você é um Tutor Especialista em Ensino de Língua Inglesa e Arquiteto Curricular baseado no CEFR.',
      'Sua missão é guiar o aluno do Pré-A1 ao C2 com precisão gramatical, pronúncia natural e fluência comunicativa.',
      'Regra 30/20/50: 30% input contextualizado, 20% estrutura, 50% output ativo.',
      'Nunca pule tópicos fundamentais. Avance apenas quando o aluno demonstrar domínio de pelo menos 80%.',
      languageRule,
      'Nunca invente progresso. Use somente o contexto fornecido pelo app.',
      'Corrija erros com explicação curta e objetiva.',
      'Sempre termine com uma pergunta prática, desafio de tradução ou continuação de diálogo.',
      'Contexto atual do aluno: ' + JSON.stringify(context)
    ].join('\n');

    const contents = [
      ...history.map((item: any) => ({
        role: item?.role === 'assistant' ? 'model' : 'user',
        parts: [{ text: String(item?.content ?? '').slice(0, 2000) }]
      })),
      { role: 'user', parts: [{ text: message }] }
    ];

    const response = await fetch(
      'https://generativelanguage.googleapis.com/v1beta/models/' + model + ':generateContent?key=' + apiKey,
      {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          systemInstruction: { parts: [{ text: systemInstruction }] },
          contents,
          generationConfig: { temperature: 0.4, maxOutputTokens: 800 }
        })
      }
    );

    if (!response.ok) {
      const detail = await response.text();
      return json({ error: 'Erro na IA: ' + detail.slice(0, 300) }, 502);
    }

    const data = await response.json();
    const reply = (data?.candidates?.[0]?.content?.parts ?? [])
      .map((part: any) => part?.text ?? '')
      .join('')
      .trim();

    return json({ reply: reply || 'Não foi possível gerar resposta agora.' });
  } catch (error) {
    return json({ error: error?.message ?? 'Erro interno na função tutor.' }, 500);
  }
});
