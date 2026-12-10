import { readFileSync } from 'node:fs';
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
if (!token) { console.log('Defina SUPABASE_ACCESS_TOKEN.'); process.exit(1); }

const host = process.env.SMTP_HOST || '';
const port = Number(process.env.SMTP_PORT || 465);
const user = process.env.SMTP_USER || '';
const pass = process.env.SMTP_PASS || '';
const senderEmail = process.env.SMTP_SENDER_EMAIL || '';
const senderName = process.env.SMTP_SENDER_NAME || 'Speaking English';

if (!host || !user || !pass || !senderEmail) {
  console.log('Defina SMTP_HOST, SMTP_USER, SMTP_PASS e SMTP_SENDER_EMAIL.');
  process.exit(1);
}

const res = await fetch('https://api.supabase.com/v1/projects/' + ref + '/config/auth', {
  method: 'PATCH',
  headers: { Authorization: 'Bearer ' + token, 'Content-Type': 'application/json' },
  body: JSON.stringify({
    smtp_host: host,
    smtp_port: String(port),
    smtp_user: user,
    smtp_pass: pass,
    smtp_admin_email: senderEmail,
    smtp_sender_name: senderName,
    smtp_max_frequency: 60
  })
});

console.log('HTTP ' + res.status);
console.log((await res.text()).slice(0, 300));
if (res.ok) console.log('SMTP proprio configurado. Limite de e-mails do Supabase deixa de valer.');