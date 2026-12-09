const base = (process.env.AI_BASE_URL || '').replace(/\/$/, '');
const chave = process.env.AI_KEY || '';
const modelo = process.env.AI_TTS_MODEL || 'qwen-audio-3.0-tts-plus';
const voz = process.env.AI_TTS_VOICE || 'alloy';

if (!base || !chave) { console.log('Defina AI_BASE_URL e AI_KEY.'); process.exit(1); }

const raiz = base.replace(/\/compatible-mode\/v1$/, '');
const texto = 'I am happy to see you today.';

const tentativas = [
  { nome: 'openai audio/speech', url: base + '/audio/speech', body: { model: modelo, input: texto, voice: voz, response_format: 'mp3' } },
  { nome: 'openai audio/speech wav', url: base + '/audio/speech', body: { model: modelo, input: texto, voice: voz, response_format: 'wav' } },
  { nome: 'openai modelo qwen-tts', url: base + '/audio/speech', body: { model: 'qwen-tts', input: texto, voice: 'Chelsie' } },
  { nome: 'dashscope multimodal', url: raiz + '/api/v1/services/aigc/multimodal-generation/generation', body: { model: modelo, input: { text: texto, voice: voz } } },
  { nome: 'dashscope qwen-tts', url: raiz + '/api/v1/services/aigc/multimodal-generation/generation', body: { model: 'qwen-tts', input: { text: texto, voice: 'Chelsie' } } },
  { nome: 'dashscope text2speech', url: raiz + '/api/v1/services/aigc/text2speech/generation', body: { model: modelo, input: { text: texto }, parameters: { voice: voz } } },
  { nome: 'compat audio/speech sem voice', url: base + '/audio/speech', body: { model: modelo, input: texto } },
  { nome: 'compat tts endpoint', url: base + '/tts', body: { model: modelo, input: texto, voice: voz } }
];

for (const t of tentativas) {
  process.stdout.write('[' + t.nome + '] ');
  try {
    const res = await fetch(t.url, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json', Authorization: 'Bearer ' + chave, 'X-DashScope-Async': 'disable' },
      body: JSON.stringify(t.body)
    });
    const tipo = res.headers.get('content-type') ?? '';
    console.log('HTTP ' + res.status + ' ' + tipo);

    if (res.ok && !tipo.includes('json')) {
      const b = Buffer.from(await res.arrayBuffer());
      console.log('   AUDIO RECEBIDO: ' + b.length + ' bytes');
      const { writeFileSync } = await import('node:fs');
      writeFileSync('supabase/gerados/teste-tts-' + t.nome.replace(/[^a-z0-9]/gi, '_') + '.bin', b);
      console.log('   salvo em supabase/gerados/');
    } else {
      const corpo = await res.text();
      console.log('   ' + corpo.slice(0, 220));
    }
  } catch (e) {
    console.log('erro ' + e.message);
  }
}