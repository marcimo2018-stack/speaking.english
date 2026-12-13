import { readFileSync, writeFileSync, existsSync, mkdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { createHash } from 'node:crypto';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const outDir = join(root, 'supabase', 'gerados');
mkdirSync(outDir, { recursive: true });

const env = {};
for (const l of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
  const m = l.match(/^([A-Za-z0-9_]+)=(.*)$/);
  if (m) env[m[1]] = m[2].trim();
}

const provider = process.env.AI_PROVIDER || 'custom';
const baseUrl = (process.env.AI_BASE_URL || 'https://token-plan.ap-southeast-1.maas.aliyuncs.com/compatible-mode/v1').replace(/\/$/, '');
const modelo = process.env.AI_MODEL || 'qwen3.8-flash';
const chave = process.env.AI_KEY || env.VITE_GEMINI_API_KEY;
if (!chave) { console.log('Defina AI_KEY.'); process.exit(1); }

const args = { nivel: null, limite: 0, pausa: 1500 };
for (let i = 2; i < process.argv.length; i += 1) {
  const a = process.argv[i];
  if (a === '--nivel') args.nivel = process.argv[++i];
  else if (a === '--limite') args.limite = Number(process.argv[++i]) || 0;
  else if (a === '--pausa') args.pausa = Number(process.argv[++i]) || 1500;
}

const TOPICOS = {
  a1: ['No aeroporto: check-in e portao', 'No hotel: check-in e pedidos', 'No restaurante: pedir e pagar', 'No taxi e uber', 'No medico: sintomas', 'Na farmacia', 'No supermercado', 'Pedindo ajuda na rua', 'Falando do clima', 'Falando da familia', 'Falando do trabalho', 'Marcando horario', 'No banco e caixa eletronico', 'Correios e entregas', 'Academia e esportes', 'Cinema e lazer'],
  a2: ['Reclamando de um produto', 'Trocando ou devolvendo compra', 'No trabalho: reuniao rapida', 'Entrevista de emprego basica', 'Alugando apartamento', 'No dentista', 'Emergencia e seguro', 'Viagem: reservas e cancelamentos', 'Restaurante: problemas com pedido', 'Banco: abrindo conta', 'Telefone: recados e retornos', 'Convites e desculpas', 'Direcoes complexas', 'Hotel: problemas no quarto', 'Compras online e suporte', 'Small talk com colegas'],
  b1: ['Opinioes e concordancia', 'Discordando com educacao', 'Negociando preco e prazo', 'Reuniao: propondo ideias', 'Feedback e avaliacao', 'Networking em evento', 'Contando historias e experiencias', 'Planos de carreira', 'Viagem: imigracao e alfandega', 'Saude: consultas e exames', 'Servicos: cancelando assinaturas', 'Resolvendo conflitos', 'Apresentando um projeto', 'Entrevista: perguntas dificeis', 'Telefone comercial', 'Email e follow-up falado'],
  b2: ['Negociacao contratual', 'Debate e argumentacao', 'Lideranca e delegacao', 'Crise e gestao de problemas', 'Pitch de vendas', 'Entrevista senior', 'Reuniao intercultural', 'Humor e ironia', 'Persuasao e influencia', 'Media e noticias', 'Academico: apresentando pesquisa', 'Politica e sociedade', 'Etiqueta profissional', 'Storytelling avancado', 'Improvisacao e spontaneity', 'Sotaques e variacoes']
};

const MODULOS = { a1: ['10000000-0000-0000-0000-000000000009', 9], a2: ['10000000-0000-0000-0000-000000000010', 10], b1: ['10000000-0000-0000-0000-000000000011', 11], b2: ['10000000-0000-0000-0000-000000000012', 12] };

const dormir = (ms) => new Promise((r) => setTimeout(r, ms));
const uuid = (t) => { const h = createHash('sha1').update(t).digest('hex'); return h.slice(0,8)+'-'+h.slice(8,12)+'-4'+h.slice(12,15)+'-8'+h.slice(15,18)+'-'+h.slice(18,30); };
const dq = (s) => '$c$' + String(s ?? '').replace(/\$c\$/g, '') + '$c$';

function extrairJson(t) {
  const limpo = String(t).replace(/```json/gi, '').replace(/```/g, '').trim();
  try { return JSON.parse(limpo); } catch { const m = limpo.match(/\{[\s\S]*\}/); if (m) { try { return JSON.parse(m[0]); } catch { return null; } } return null; }
}

async function chamar(sistema, pedido) {
  let ultimo = '';
  for (let t = 1; t <= 4; t += 1) {
    try {
      let texto = '';
      if (provider === 'gemini') {
        const res = await fetch('https://generativelanguage.googleapis.com/v1beta/models/' + modelo + ':generateContent?key=' + chave, {
          method: 'POST', headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({ systemInstruction: { parts: [{ text: sistema }] }, contents: [{ role: 'user', parts: [{ text: pedido }] }], generationConfig: { temperature: 0.8, maxOutputTokens: 4000, responseMimeType: 'application/json' } })
        });
        if (!res.ok) { ultimo = 'HTTP ' + res.status; await dormir(2000 * t); continue; }
        const d = await res.json();
        texto = (d?.candidates?.[0]?.content?.parts ?? []).map((p) => p?.text ?? '').join('');
      } else {
        const res = await fetch(baseUrl + '/chat/completions', {
          method: 'POST', headers: { 'Content-Type': 'application/json', Authorization: 'Bearer ' + chave },
          body: JSON.stringify({ model: modelo, messages: [{ role: 'system', content: sistema }, { role: 'user', content: pedido }], temperature: 0.8, max_tokens: 4000 })
        });
        if (!res.ok) { ultimo = 'HTTP ' + res.status + ' ' + (await res.text()).slice(0, 120); await dormir(2000 * t); continue; }
        const d = await res.json();
        texto = String(d?.choices?.[0]?.message?.content ?? '');
      }
      const j = extrairJson(texto);
      if (j) return j;
      ultimo = 'JSON invalido';
    } catch (e) { ultimo = String(e?.message ?? e); }
    await dormir(2000 * t);
  }
  throw new Error(ultimo);
}

const sistema = [
  'Voce cria licoes de CONVERSACAO REAL em ingles para brasileiros.',
  'Foco: fala do dia a dia com CONTRACOES (I\'m, don\'t, it\'s) e REDUCOES (gonna, wanna, gotta, lemme, dunno, kinda).',
  'Nivel alvo informado no pedido. Dialogos naturais, nada de livro.',
  'Responda SOMENTE JSON valido neste formato:',
  '{"lesson":{"title":"...","description":"...","can_do":"...","input_content":"dialogo com linhas A: e B:","structure_content":"...","explanation_pt":"..."},"teach":{"objetivo":"...","situacao":"...","regra":"...","dialogos":[{"contexto":"...","linhas":[{"quem":"A","en":"...","pt":"..."}]}],"contracoes":[{"full":"...","natural":"...","pt":"..."}],"reducoes":[{"full":"...","reduced":"...","pt":"..."}],"frases":[{"en":"...","pt":"..."}],"resumo":["...","...","..."]},"exercises":[{"type":"pronunciation","phrase":"...","translation":"...","hint":"..."},{"type":"pronunciation","phrase":"...","translation":"...","hint":"..."},{"type":"drag_drop","prompt":"Diga do jeito natural: ...","answer":"...","answerWords":["..."],"wordBank":["..."]},{"type":"dictation","text":"...","translation":"..."}]}',
  'Minimos: 4 linhas de dialogo, 6 contracoes, 4 reducoes, 6 frases, 4 exercicios.',
  'Os exercicios de pronunciation devem usar frases CONTRAIDAS/REDUZIDAS. O drag_drop transforma forma de livro em fala natural.'
].join('\n');

const progressoPath = join(outDir, 'conversacao-progresso.json');
const progresso = existsSync(progressoPath) ? JSON.parse(readFileSync(progressoPath, 'utf8')) : { feitos: [] };

let niveis = args.nivel ? [args.nivel] : ['a1', 'a2', 'b1', 'b2'];
const tarefas = [];
for (const n of niveis) for (const topico of TOPICOS[n] ?? []) tarefas.push({ nivel: n, topico });
if (args.limite) tarefas.splice(args.limite);

console.log('Tarefas: ' + tarefas.length);
const blocos = [];
let atual = [];
let feitas = 0, falhas = 0;

for (const { nivel, topico } of tarefas) {
  const chaveProg = nivel + '|' + topico;
  if (progresso.feitos.includes(chaveProg)) continue;

  process.stdout.write('[' + nivel + '] ' + topico + ' ... ');
  try {
    const d = await chamar(sistema, 'Nivel: ' + nivel.toUpperCase() + '. Situacao: ' + topico + '. Crie a licao completa de conversacao.');
    const [modId, modPos] = MODULOS[nivel];
    const lessonId = uuid('conv|' + chaveProg);
    const L = d.lesson ?? {};
    const T = d.teach ?? {};

    atual.push('insert into public.modules (id, slug, title, description, track, position, cefr_level, can_do, estimated_hours, published) values (' + dq(modId) + ', ' + dq('conversacao-real-' + nivel) + ', ' + dq('Conversação Real ' + nivel.toUpperCase()) + ', ' + dq('Fala do dia a dia com contrações e reduções.') + ', ' + dq('conversation') + ', ' + modPos + ', ' + dq(nivel) + ', ' + dq('Conversar com naturalidade em situações reais.') + ', 40, true) on conflict (id) do nothing;');

    atual.push('insert into public.lessons (id, module_id, slug, title, description, position, cefr_level, can_do, input_content, structure_content, explanation_pt, published, teach_content) values (' + dq(lessonId) + ', ' + dq(modId) + ', ' + dq(uuid('slug|' + chaveProg)) + ', ' + dq(L.title ?? topico) + ', ' + dq(L.description ?? '') + ', ' + (progresso.feitos.filter((x) => x.startsWith(nivel + '|')).length + 1) + ', ' + dq(nivel) + ', ' + dq(L.can_do ?? '') + ', ' + dq(L.input_content ?? '') + ', ' + dq(L.structure_content ?? '') + ', ' + dq(L.explanation_pt ?? '') + ', true, ' + dq(JSON.stringify(T)) + '::jsonb) on conflict (id) do update set teach_content=excluded.teach_content, input_content=excluded.input_content;');

    (d.exercises ?? []).slice(0, 4).forEach((ex, i) => {
      const exId = uuid('ex|' + chaveProg + '|' + i);
      const data = ex.type === 'drag_drop'
        ? { prompt: ex.prompt, answer: ex.answer, answerWords: ex.answerWords ?? String(ex.answer).split(/\s+/), wordBank: ex.wordBank ?? [...(ex.answerWords ?? []), 'gonna', 'wanna', 'am', 'to'] }
        : ex.type === 'dictation'
          ? { prompt: 'Ouça e escreva exatamente em ingles.', text: ex.text, translation: ex.translation }
          : { phrase: ex.phrase, translation: ex.translation, hint: ex.hint ?? '' };
      atual.push('insert into public.exercises (id, lesson_id, type, title, instructions, difficulty, position, data, published) values (' + dq(exId) + ', ' + dq(lessonId) + ', ' + dq(ex.type) + ', ' + dq(ex.type === 'drag_drop' ? 'Diga do jeito natural' : ex.type === 'dictation' ? 'Ditado natural' : 'Shadowing') + ', ' + dq(ex.type === 'pronunciation' ? 'Ouça e repita por cima.' : 'Siga o enunciado.') + ', 2, ' + (i + 1) + ', ' + dq(JSON.stringify(data)) + '::jsonb, true) on conflict (id) do nothing;');
    });

    progresso.feitos.push(chaveProg);
    writeFileSync(progressoPath, JSON.stringify(progresso, null, 2), 'utf8');
    feitas += 1;
    console.log('OK');
  } catch (e) {
    falhas += 1;
    console.log('FALHA ' + String(e?.message ?? e).slice(0, 90));
  }

  if (atual.length >= 40) { blocos.push(atual); atual = []; }
  await dormir(args.pausa);
}

if (atual.length) blocos.push(atual);
blocos.forEach((b, i) => {
  const nome = 'conversacao-' + (args.nivel ?? 'todos') + '-parte' + (i + 1) + '.sql';
  writeFileSync(join(outDir, nome), 'begin;\n\n' + b.join('\n\n') + '\n\ncommit;\n', 'utf8');
  console.log('gerado: ' + nome);
});

console.log('');
console.log('Feitas: ' + feitas + ' | Falhas: ' + falhas);