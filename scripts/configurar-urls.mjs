import { readFileSync, existsSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const env = {};
for (const l of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
  const m = l.match(/^([A-Za-z0-9_]+)=(.*)$/);
  if (m) env[m[1]] = m[2].trim();
}

const ref = new URL(env.VITE_SUPABASE_URL).host.split('.')[0];
const token = process.env.SUPABASE_ACCESS_TOKEN || '';
if (!token) { console.log('Defina SUPABASE_ACCESS_TOKEN (supabase.com/dashboard/account/tokens).'); process.exit(1); }

const site = 'https://speaking-english-psi.vercel.app';
const res = await fetch('https://api.supabase.com/v1/projects/' + ref + '/config/auth', {
  method: 'PATCH',
  headers: { Authorization: 'Bearer ' + token, 'Content-Type': 'application/json' },
  body: JSON.stringify({
    site_url: site,
    uri_allow_list: site + ',https://speaking-english-psi.vercel.app/**,http://localhost:5173,http://localhost:5173/**'
  })
});

console.log('HTTP ' + res.status);
console.log((await res.text()).slice(0, 300));
if (res.ok) console.log('Site URL e redirects corrigidos.');