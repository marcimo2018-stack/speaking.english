const chave = process.env.AI_KEY || '';
const modelo = process.env.AI_TTS_MODEL || 'qwen-audio-3.0-tts-plus';
if (!chave) { console.log('Defina AI_KEY.'); process.exit(1); }

const hosts = [
  'https://dashscope-intl.aliyuncs.com',
  'https://dashscope.aliyuncs.com',
  'https://token-plan.ap-southeast-1.maas.aliyuncs.com'
];

const caminhos = [
  '/api/v1/services/aigc/multimodal-generation/generation',
  '/api/v1/services/audio/tts/generation',
  '/api/v1/services/aigc/text2speech/generation',
  '/api/v1/services/aigc/speech-synthesis/generation',
  '/compatible-mode/v1/audio/speech'
];

const texto = 'I am happy to see you today.';

const corpos = [
  { rotulo: 'input.text+voice', body: { model: modelo, input: { text: texto, voice: 'Chelsie' } } },
  { rotulo: 'messages', body: { model: modelo, input: { messages: [{ role: 'user', content: [{ text: texto }] }] }, parameters: { voice: 'Chelsie' } } },
  { rotulo: 'openai', body: { model: modelo, input: texto, voice: 'Chelsie', response_format: 'mp3' } }
];

let achou = 0;

for (const host of hosts) {
  for (const caminho of caminhos) {
    for (const c of corpos) {
      if (caminho.includes('compatible-mode') && c.rotulo !== 'openai') continue;
      if (!caminho.includes('compatible-mode') && c.rotulo === 'openai') continue;

      const url = host + caminho;
      process.stdout.write('[' + host.replace('https://', '').slice(0, 22) + caminho.split('/').pop() + ' / ' + c.rotulo + '] ');

      try {
        const res = await fetch(url, {
          method: 'POST',
          headers: { 'Content-Type': 'application/json', Authorization: 'Bearer ' + chave },
          body: JSON.stringify(c.body)
        });

        const tipo = res.headers.get('content-type') ?? '';
        if (res.ok && !tipo.includes('json')) {
          const b = Buffer.from(await res.arrayBuffer());
          const { writeFileSync } = await import('node:fs');
          const nome = 'qwen-tts-' + host.replace(/[^a-z0-9]/gi, '') + '-' + caminho.split('/').pop() + '.bin';
          writeFileSync('supabase/gerados/' + nome, b);
          console.log('AUDIO ' + b.length + ' bytes -> ' + nome);
          achou += 1;
          if (achou >= 2) process.exit(0);
        } else {
          const corpo = await res.text();
          console.log('HTTP ' + res.status + ' ' + corpo.slice(0, 110).replace(/\s+/g, ' '));
        }
      } catch (e) {
        console.log('erro ' + e.message.slice(0, 60));
      }
    }
  }
}

console.log('');
console.log(achou ? 'Achamos o caminho. Envie o nome do arquivo gerado.' : 'Nenhuma rota funcionou. Envie as mensagens acima.');