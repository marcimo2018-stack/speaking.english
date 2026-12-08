import { createHash } from 'node:crypto';

export const EXTRAS = ['the','a','an','is','are','was','were','have','has','had','do','does','did','will','would','can','could','should','must','not','to','in','on','at','for','with','my','your','his','her','our','their','we','they','he','she','it','I','you','and','but','because','when','if','very','more','most','always','never','sometimes','today','yesterday','tomorrow','now','here','there','this','that'];

export const INSTRUCOES = {
  pt: { drag: 'Arraste ou toque nas palavras para formar a frase em ingles.', dict: 'Ouça a frase em ingles e escreva exatamente o que ouvir.', pron: 'Segure o botao e fale a frase em ingles.' },
  en: { drag: 'Arrange the words to form the English sentence.', dict: 'Listen and write exactly what you hear.', pron: 'Hold the button and say the sentence.' }
};

export const DIFICULDADE = { a1: 1, a2: 2, b1: 2, b2: 3, c1: 4, c2: 5 };

export function hash(text) {
  return createHash('sha1').update(String(text)).digest('hex');
}

export function uuidFrom(text) {
  const h = hash(text);
  return h.slice(0,8) + '-' + h.slice(8,12) + '-4' + h.slice(12,15) + '-8' + h.slice(15,18) + '-' + h.slice(18,30);
}

export function rngFrom(seed) {
  let a = Number.parseInt(hash(seed).slice(0, 8), 16) >>> 0;
  return function () {
    a += 0x6d2b79f5;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

export function shuffle(list, rng) {
  const arr = [...list];
  for (let i = arr.length - 1; i > 0; i -= 1) {
    const j = Math.floor(rng() * (i + 1));
    [arr[i], arr[j]] = [arr[j], arr[i]];
  }
  return arr;
}

export function limparPalavras(frase) {
  return String(frase).replace(/[.,;:!?"]/g, '').split(/\s+/).filter(Boolean);
}

export function sqlString(value) {
  return "'" + String(value).replace(/'/g, "''") + "'";
}

export function jsonSql(obj) {
  return sqlString(JSON.stringify(obj)) + '::jsonb';
}