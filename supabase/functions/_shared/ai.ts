export type ChatMessage = { role: string; content: string };

export type AiConfig = {
  provider: string;
  model: string;
  baseUrl: string | null;
  apiKey: string;
};

const encoder = new TextEncoder();
const decoder = new TextDecoder();

function toB64(bytes: Uint8Array) {
  let s = '';
  for (const b of bytes) s += String.fromCharCode(b);
  return btoa(s);
}

function fromB64(text: string) {
  const raw = atob(text);
  const out = new Uint8Array(raw.length);
  for (let i = 0; i < raw.length; i += 1) out[i] = raw.charCodeAt(i);
  return out;
}

async function aesKey() {
  const secret = Deno.env.get('AI_ENC_SECRET');
  if (!secret) throw new Error('AI_ENC_SECRET nao configurada no servidor.');
  const digest = await crypto.subtle.digest('SHA-256', encoder.encode(secret));
  return crypto.subtle.importKey('raw', digest, 'AES-GCM', false, ['encrypt', 'decrypt']);
}

export async function encryptKey(plain: string) {
  const iv = crypto.getRandomValues(new Uint8Array(12));
  const key = await aesKey();
  const ct = await crypto.subtle.encrypt({ name: 'AES-GCM', iv }, key, encoder.encode(plain));
  return toB64(iv) + '.' + toB64(new Uint8Array(ct));
}

export async function decryptKey(payload: string) {
  const [ivPart, ctPart] = String(payload).split('.');
  if (!ivPart || !ctPart) throw new Error('Chave criptografada invalida.');
  const key = await aesKey();
  const plain = await crypto.subtle.decrypt({ name: 'AES-GCM', iv: fromB64(ivPart) }, key, fromB64(ctPart));
  return decoder.decode(plain);
}

export async function loadConfig(serviceClient: any): Promise<AiConfig> {
  let data: any = null;
  try {
    const r = await serviceClient.from('ai_runtime_config').select('*').eq('id', 1).maybeSingle();
    data = r.data;
  } catch { /* ignora */ }

  if (data?.api_key_enc) {
    return {
      provider: data.provider,
      model: data.model,
      baseUrl: data.base_url,
      apiKey: await decryptKey(data.api_key_enc)
    };
  }

  const fallback = Deno.env.get('GEMINI_API_KEY');
  if (!fallback) throw new Error('Nenhuma chave de IA configurada.');

  return {
    provider: 'gemini',
    model: Deno.env.get('GEMINI_MODEL') ?? 'gemini-2.5-flash',
    baseUrl: null,
    apiKey: fallback
  };
}

function sleep(ms: number) {
  return new Promise((r) => setTimeout(r, ms));
}

export type CallOptions = {
  system?: string;
  messages: ChatMessage[];
  audioBase64?: string;
  audioMime?: string;
  json?: boolean;
  temperature?: number;
  maxTokens?: number;
};

async function callGemini(cfg: AiConfig, opts: CallOptions) {
  const parts: any[] = [];
  if (opts.audioBase64) parts.push({ inlineData: { mimeType: opts.audioMime ?? 'audio/wav', data: opts.audioBase64 } });

  const contents = opts.messages.map((m, i) => {
    const p: any[] = [{ text: m.content }];
    if (i === opts.messages.length - 1 && parts.length) p.unshift(...parts);
    return { role: m.role === 'assistant' ? 'model' : 'user', parts: p };
  });

  const body: any = {
    contents,
    generationConfig: { temperature: opts.temperature ?? 0.3, maxOutputTokens: opts.maxTokens ?? 1024 }
  };

  if (opts.system) body.systemInstruction = { parts: [{ text: opts.system }] };
  if (opts.json) body.generationConfig.responseMimeType = 'application/json';

  const url = 'https://generativelanguage.googleapis.com/v1beta/models/' + cfg.model + ':generateContent?key=' + cfg.apiKey;
  const res = await fetch(url, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body) });
  if (!res.ok) throw new Error('HTTP ' + res.status + ': ' + (await res.text()).slice(0, 200));

  const data = await res.json();
  return (data?.candidates?.[0]?.content?.parts ?? []).map((p: any) => p?.text ?? '').join('').trim();
}

async function callOpenAICompatible(cfg: AiConfig, opts: CallOptions, defaultBase: string) {
  const base = cfg.baseUrl || defaultBase;
  const messages: any[] = [];
  if (opts.system) messages.push({ role: 'system', content: opts.system });

  for (let i = 0; i < opts.messages.length; i += 1) {
    const m = opts.messages[i];
    const last = i === opts.messages.length - 1;

    if (last && opts.audioBase64) {
      const format = (opts.audioMime ?? 'audio/wav').includes('mp3') ? 'mp3' : 'wav';
      messages.push({
        role: 'user',
        content: [
          { type: 'text', text: m.content },
          { type: 'input_audio', input_audio: { data: opts.audioBase64, format } }
        ]
      });
    } else {
      messages.push({ role: m.role === 'assistant' ? 'assistant' : 'user', content: m.content });
    }
  }

  const body: any = { model: cfg.model, messages, temperature: opts.temperature ?? 0.3, max_tokens: opts.maxTokens ?? 1024 };
  if (opts.json) body.response_format = { type: 'json_object' };

  const res = await fetch(base.replace(/\/$/, '') + '/chat/completions', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: 'Bearer ' + cfg.apiKey },
    body: JSON.stringify(body)
  });

  if (!res.ok) throw new Error('HTTP ' + res.status + ': ' + (await res.text()).slice(0, 200));
  const data = await res.json();
  return String(data?.choices?.[0]?.message?.content ?? '').trim();
}

async function callAnthropic(cfg: AiConfig, opts: CallOptions) {
  if (opts.audioBase64) throw new Error('Anthropic nao avalia audio. Use Gemini ou OpenAI para pronuncia.');

  const body: any = {
    model: cfg.model,
    max_tokens: opts.maxTokens ?? 1024,
    temperature: opts.temperature ?? 0.3,
    messages: opts.messages.map((m) => ({ role: m.role === 'assistant' ? 'assistant' : 'user', content: m.content }))
  };
  if (opts.system) body.system = opts.system;

  const res = await fetch((cfg.baseUrl || 'https://api.anthropic.com/v1').replace(/\/$/, '') + '/messages', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', 'x-api-key': cfg.apiKey, 'anthropic-version': '2023-06-01' },
    body: JSON.stringify(body)
  });

  if (!res.ok) throw new Error('HTTP ' + res.status + ': ' + (await res.text()).slice(0, 200));
  const data = await res.json();
  return (data?.content ?? []).map((p: any) => p?.text ?? '').join('').trim();
}

export async function callAI(cfg: AiConfig, opts: CallOptions) {
  let lastError = '';

  for (let attempt = 0; attempt < 3; attempt += 1) {
    try {
      if (cfg.provider === 'gemini') return await callGemini(cfg, opts);
      if (cfg.provider === 'anthropic') return await callAnthropic(cfg, opts);
      if (cfg.provider === 'openai') return await callOpenAICompatible(cfg, opts, 'https://api.openai.com/v1');
      if (cfg.provider === 'groq') return await callOpenAICompatible(cfg, opts, 'https://api.groq.com/openai/v1');
      if (cfg.provider === 'deepseek') return await callOpenAICompatible(cfg, opts, 'https://api.deepseek.com/v1');
      if (cfg.provider === 'custom') return await callOpenAICompatible(cfg, opts, cfg.baseUrl || '');
      throw new Error('Provedor desconhecido: ' + cfg.provider);
    } catch (error) {
      lastError = String(error?.message ?? error);
      const retryable = /HTTP (429|500|502|503|504)/.test(lastError);
      if (!retryable) break;
      await sleep(700 * (attempt + 1));
    }
  }

  throw new Error(lastError || 'Falha na chamada de IA.');
}