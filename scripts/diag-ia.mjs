import { readFileSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { createClient } from '@supabase/supabase-js';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const env = {};
for (const linha of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
  const m = linha.match(/^([A-Za-z0-9_]+)=(.*)$/);
  if (m) env[m[1]] = m[2].trim();
}

const url = env.VITE_SUPABASE_URL;
const anon = env.VITE_SUPABASE_ANON_KEY;
const email = process.env.TEST_EMAIL;
const senha = process.env.TEST_PASSWORD;

if (!email || !senha) { console.log('Defina TEST_EMAIL e TEST_PASSWORD.'); process.exit(1); }

const cliente = createClient(url, anon);
const login = await cliente.auth.signInWithPassword({ email, password: senha });
if (login.error) { console.log('Login falhou: ' + login.error.message); process.exit(1); }

const token = login.data.session.access_token;
console.log('Login OK: ' + login.data.user.email);
console.log('UserId: ' + login.data.user.id);

const propria = await cliente.from('admin_users').select('*').eq('user_id', login.data.user.id).maybeSingle();
console.log('admin_users via usuario: ' + JSON.stringify(propria.data) + ' erro=' + (propria.error?.message ?? 'nenhum'));

const res = await fetch(url + '/functions/v1/ai-config', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json', apikey: anon, Authorization: 'Bearer ' + token },
  body: JSON.stringify({ action: 'diag' })
});

console.log('Status diag: ' + res.status);
console.log(await res.text());