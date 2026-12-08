import { readFileSync, writeFileSync, existsSync, mkdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { randomBytes } from 'node:crypto';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const envPath = join(root, '.env');
const outDir = join(root, 'supabase', 'gerados');

function lerEnv() {
  const out = {};
  if (!existsSync(envPath)) return out;
  for (const linha of readFileSync(envPath, 'utf8').split(/\r?\n/)) {
    const m = linha.match(/^([A-Za-z0-9_]+)=(.*)$/);
    if (m) out[m[1]] = m[2].trim();
  }
  return out;
}

const env = lerEnv();
let segredo = env.AI_ENC_SECRET;

if (!segredo) {
  segredo = randomBytes(48).toString('base64');
  const extra = (readFileSync(envPath, 'utf8').endsWith('\n') ? '' : '\n') + 'AI_ENC_SECRET=' + segredo + '\n';
  writeFileSync(envPath, readFileSync(envPath, 'utf8') + extra, 'utf8');
  console.log('AI_ENC_SECRET criado e salvo no .env');
}

const provider = process.env.AI_PROVIDER || 'custom';
const model = process.env.AI_MODEL || '';
const baseUrl = (process.env.AI_BASE_URL || '').replace(/\/$/, '') || null;
const chave = process.env.AI_KEY || '';

if (!model || !chave) {
  console.log('Defina AI_MODEL e AI_KEY (e AI_BASE_URL para custom).');
  process.exit(1);
}

function b64(bytes) { return Buffer.from(bytes).toString('base64'); }

async function criptografar(texto) {
  const digest = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(segredo));
  const key = await crypto.subtle.importKey('raw', digest, 'AES-GCM', false, ['encrypt']);
  const iv = randomBytes(12);
  const ct = await crypto.subtle.encrypt({ name: 'AES-GCM', iv }, key, new TextEncoder().encode(texto));
  return b64(iv) + '.' + b64(new Uint8Array(ct));
}

const cifrado = await criptografar(chave);
const hint = chave.slice(-4);

function lit(v) { return v === null ? 'null' : "'" + String(v).replace(/'/g, "''") + "'"; }

const sql = [
  'insert into public.ai_runtime_config (id, provider, model, base_url, api_key_enc, key_hint, updated_at)',
  'values (1, ' + lit(provider) + ', ' + lit(model) + ', ' + lit(baseUrl) + ', ' + lit(cifrado) + ', ' + lit(hint) + ', now())',
  'on conflict (id) do update set',
  '  provider = excluded.provider,',
  '  model = excluded.model,',
  '  base_url = excluded.base_url,',
  '  api_key_enc = excluded.api_key_enc,',
  '  key_hint = excluded.key_hint,',
  '  updated_at = now();',
  ''
].join('\n');

mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, 'definir-ia.sql'), sql, 'utf8');
writeFileSync(join(root, 'scripts', '.ai-enc-secret'), segredo, 'utf8');

console.log('');
console.log('Provedor: ' + provider);
console.log('Modelo:   ' + model);
console.log('Base URL: ' + (baseUrl ?? 'padrao'));
console.log('Chave:    ****' + hint);
console.log('');
console.log('SQL gerado em supabase/gerados/definir-ia.sql');