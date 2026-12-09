import { readFileSync } from 'node:fs';
import { join } from 'node:path';
import { tmpdir } from 'node:os';

let tts = null;

export async function criarTts(dtype = 'q8') {
  if (tts) return tts;
  const { KokoroTTS } = await import('kokoro-js');
  tts = await KokoroTTS.from_pretrained('onnx-community/Kokoro-82M-v1.0-ONNX', { dtype, device: 'cpu' });
  return tts;
}

export async function gerarWav(texto, voz) {
  const modelo = await criarTts();
  const audio = await modelo.generate(texto, { voice: voz });

  if (typeof audio.save === 'function') {
    const destino = join(tmpdir(), 'kokoro-' + Date.now() + '-' + Math.random().toString(16).slice(2) + '.wav');
    await audio.save(destino);
    return readFileSync(destino);
  }

  if (typeof audio.toWav === 'function') {
    const w = audio.toWav();
    if (w instanceof Blob) return Buffer.from(await w.arrayBuffer());
    return Buffer.from(w);
  }

  throw new Error('Formato de audio desconhecido retornado pelo kokoro-js');
}