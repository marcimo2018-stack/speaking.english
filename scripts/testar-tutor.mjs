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
const login = await db.auth.signInWithPassword({ email: process.env.TEST_EMAIL, password: process.env.TEST_PASSWORD });
if (login.error) { console.log('login: ' + login.error.message); process.exit(1); }

const cfg = await db.from('ai_runtime_config').select('provider,model,base_url,key_hint').eq('id', 1).maybeSingle();
console.log('Config ativa: ' + JSON.stringify(cfg.data));

const token = login.data.session.access_token;
const res = await fetch(env.VITE_SUPABASE_URL + '/functions/v1/tutor', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json', apikey: env.VITE_SUPABASE_ANON_KEY, Authorization: 'Bearer ' + token },
  body: JSON.stringify({ message: 'Explique o present perfect em duas frases.', level: 'a2', lessonTitle: 'Present Perfect' })
});
console.log('Tutor HTTP ' + res.status);
console.log((await res.text()).slice(0, 600));