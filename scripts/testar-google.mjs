import { readFileSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { createClient } from '@supabase/supabase-js';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const env = {};
for (const l of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
  const m = l.match(/^([A-Za-z0-9_]+)=(.*)$/);
  if (m) env[m[1]] = m[2].trim();
}

const db = createClient(env.VITE_SUPABASE_URL, env.VITE_SUPABASE_ANON_KEY);
const { data, error } = await db.auth.signInWithOAuth({
  provider: 'google',
  options: { redirectTo: 'https://speaking-english-psi.vercel.app', skipBrowserRedirect: true }
});

if (error) { console.log('ERRO: ' + error.message); process.exit(1); }
console.log('OK. Provider Google habilitado. URL gerada:');
console.log((data?.url ?? '').slice(0, 160));