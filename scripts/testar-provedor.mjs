import { readFileSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const env = {};
for (const linha of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
  const m = linha.match(/^([A-Za-z0-9_]+)=(.*)$/);
  if (m) env[m[1]] = m[2].trim();
}

const provider = process.env.AI_PROVIDER || 'custom';
const model = process.env.AI_MODEL || '';
const baseUrl = (process.env.AI_BASE_URL || '').replace(/\/$/, '');
const key = process.env.AI_KEY || '';

if (!model || !key) {
  console.log('Defina AI_MODEL e AI_KEY. Para custom, defina tambem AI_BASE_URL.');
  process.exit(1);
}

async function tentar(url, headers, body, rotulo) {
  console.log('');
  console.log('--- ' + rotulo + ' ---');
  console.log('POST ' + url);
  try {
    const res = await fetch(url, { method: 'POST', headers, body: JSON.stringify(body) });
    const texto = await res.text();
    console.log('Status: ' + res.status);
    console.log(texto.slice(0, 900));
    return res.ok;
  } catch (e) {
    console.log('Erro de rede: ' + e.message);
    return false;
  }
}

if (provider === 'gemini') {
  await tentar(
    'https://generativelanguage.googleapis.com/v1beta/models/' + model + ':generateContent?key=' + key,
    { 'Content-Type': 'application/json' },
    { contents: [{ role: 'user', parts: [{ text: 'Responda OK.' }] }], generationConfig: { maxOutputTokens: 512 } },
    'Gemini'
  );
} else if (provider === 'anthropic') {
  await tentar(
    (baseUrl || 'https://api.anthropic.com/v1') + '/messages',
    { 'Content-Type': 'application/json', 'x-api-key': key, 'anthropic-version': '2023-06-01' },
    { model, max_tokens: 512, messages: [{ role: 'user', content: 'Responda OK.' }] },
    'Anthropic'
  );
} else {
  const base = baseUrl || 'https://api.openai.com/v1';
  const headers = { 'Content-Type': 'application/json', Authorization: 'Bearer ' + key };

  await tentar(base + '/chat/completions', headers,
    { model, messages: [{ role: 'user', content: 'Responda OK.' }], max_tokens: 512 },
    'chat/completions com max_tokens');

  await tentar(base + '/chat/completions', headers,
    { model, messages: [{ role: 'user', content: 'Responda OK.' }] },
    'chat/completions sem max_tokens');

  console.log('');
  console.log('--- listando modelos disponiveis ---');
  try {
    const res = await fetch(base + '/models', { headers: { Authorization: 'Bearer ' + key } });
    console.log('Status: ' + res.status);
    const texto = await res.text();
    console.log(texto.slice(0, 1200));
  } catch (e) {
    console.log('Erro: ' + e.message);
  }
}