import { readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const outDir = join(root, 'supabase', 'gerados');
mkdirSync(outDir, { recursive: true });

const env = {};
for (const l of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
  const m = l.match(/^([A-Za-z0-9_]+)=(.*)$/);
  if (m) env[m[1]] = m[2].trim();
}
const chave = env.VITE_GEMINI_API_KEY;

const texto = 'I am happy to see you today. How are you?';
const modelos = ['gemini-3.8-flash-tts', 'gemini-3.1-flash-tts-preview', 'gemini-2.5-flash-preview-tts'];
const vozes = ['Kore', 'Puck', 'Charon', 'Aoede', 'Zephyr'];

function wav(pcmB64, taxa) {
  const pcm = Buffer.from(pcmB64, 'base64');
  const h = Buffer.alloc(44);
  h.write('RIFF', 0);
  h.writeUInt32LE(36 + pcm.length, 4);
  h.write('WAVE', 8);
  h.write('fmt ', 12);
  h.writeUInt32LE(16, 16);
  h.writeUInt16LE(1, 20);
  h.writeUInt16LE(1, 22);
  h.writeUInt32LE(taxa, 24);
  h.writeUInt32LE(taxa * 2, 28);
  h.writeUInt16LE(2, 32);
  h.writeUInt16LE(16, 34);
  h.write('data', 36);
  h.writeUInt32LE(pcm.length, 40);
  return Buffer.concat([h, pcm]);
}

let sucesso = 0;

for (const modelo of modelos) {
  for (const voz of vozes) {
    process.stdout.write('[' + modelo + ' / ' + voz + '] ');
    try {
      const res = await fetch('https://generativelanguage.googleapis.com/v1beta/models/' + modelo + ':generateContent?key=' + chave, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          contents: [{ role: 'user', parts: [{ text: texto }] }],
          generationConfig: {
            responseModalities: ['AUDIO'],
            speechConfig: { voiceConfig: { prebuiltVoiceConfig: { voiceName: voz } } }
          }
        })
      });

      if (!res.ok) {
        console.log('HTTP ' + res.status + ' :: ' + (await res.text()).slice(0, 200));
        continue;
      }

      const d = await res.json();
      const parte = (d?.candidates?.[0]?.content?.parts ?? []).find((p) => p?.inlineData?.data);
      if (!parte) {
        console.log('sem audio :: ' + JSON.stringify(d).slice(0, 180));
        continue;
      }

      const mime = parte.inlineData.mimeType ?? '';
      const achou = mime.match(/rate=(\d+)/);
      const taxa = achou ? Number(achou[1]) : 24000;
      const nomeModelo = modelo.replace(/[^a-z0-9]/gi, '_');
      const arquivo = 'tts-' + nomeModelo + '-' + voz + '.wav';
      writeFileSync(join(outDir, arquivo), wav(parte.inlineData.data, taxa));
      console.log('OK ' + taxa + 'Hz -> ' + arquivo);
      sucesso += 1;
      if (sucesso >= 3) break;
    } catch (e) {
      console.log('erro ' + e.message);
    }
  }
  if (sucesso >= 3) break;
}

console.log('');
if (sucesso) {
  console.log('Arquivos em supabase/gerados. Ouca e escolha a voz.');
} else {
  console.log('Nenhum audio gerado. Envie as mensagens acima.');
}