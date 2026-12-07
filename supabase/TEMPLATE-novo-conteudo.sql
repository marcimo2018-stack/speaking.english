-- ============================================================
-- ENGLISH AI - TEMPLATE OFICIAL DE NOVO CONTEUDO
-- ============================================================
-- COMO USAR:
--
-- 1) Gere UUIDs novos no PowerShell:
--    1..9 | ForEach-Object { [guid]::NewGuid().ToString() }
--
-- 2) Copie os blocos abaixo e substitua:
--    UUID_MODULO, UUID_LICAO, UUID_EXERCICIO
--
-- 3) Regras obrigatorias:
--    - NUNCA use apostrofo simples ( ' ) dentro dos textos.
--    - Dentro do JSON use apenas aspas duplas ( " ).
--    - track do modulo: grammar OU conversation
--    - type do exercicio: drag_drop OU dictation OU pronunciation
--    - position define a ordem de exibicao.
--
-- 4) Formatos do campo data:
--
--    drag_drop:
--    {"prompt":"Frase em portugues.","answer":"frase em ingles sem ponto",
--     "answerWords":["I","am"],"wordBank":["am","I","extra"]}
--
--    dictation:
--    {"prompt":"Ouça e escreva exatamente em ingles.",
--     "text":"Frase em ingles.","translation":"Frase em portugues."}
--
--    pronunciation:
--    {"phrase":"Frase em ingles.","translation":"Frase em portugues.",
--     "hint":"Dica de pronuncia em portugues."}
--
-- 5) Cole no Supabase: SQL Editor > New query > Run
-- ============================================================

begin;

-- ---------- MODULO ----------
insert into public.modules (id, slug, title, description, track, position, published)
values (
  'UUID_MODULO',
  'slug-do-modulo',
  'Titulo do Modulo',
  'Descricao curta do modulo.',
  'grammar',
  99,
  true
)
on conflict (id) do update
set
  slug = excluded.slug,
  title = excluded.title,
  description = excluded.description,
  track = excluded.track,
  position = excluded.position,
  published = excluded.published;

-- ---------- LICAO ----------
insert into public.lessons (id, module_id, slug, title, description, position, published)
values (
  'UUID_LICAO',
  'UUID_MODULO',
  'slug-da-licao',
  'Titulo da Licao',
  'Explicacao curta em portugues do conteudo da licao.',
  1,
  true
)
on conflict (id) do update
set
  module_id = excluded.module_id,
  slug = excluded.slug,
  title = excluded.title,
  description = excluded.description,
  position = excluded.position,
  published = excluded.published;

-- ---------- EXERCICIO 1: drag_drop ----------
insert into public.exercises (id, lesson_id, type, title, instructions, difficulty, position, data, published)
values (
  'UUID_EXERCICIO_1',
  'UUID_LICAO',
  'drag_drop',
  'Monte a frase',
  'Arraste ou toque nas palavras para formar a frase em ingles.',
  1,
  1,
  '{"prompt":"Frase em portugues.","answer":"frase em ingles","answerWords":["I","am","happy"],"wordBank":["am","I","happy","sad"]}'::jsonb,
  true
)
on conflict (id) do update
set
  lesson_id = excluded.lesson_id,
  type = excluded.type,
  title = excluded.title,
  instructions = excluded.instructions,
  difficulty = excluded.difficulty,
  position = excluded.position,
  data = excluded.data,
  published = excluded.published;

-- ---------- EXERCICIO 2: dictation ----------
insert into public.exercises (id, lesson_id, type, title, instructions, difficulty, position, data, published)
values (
  'UUID_EXERCICIO_2',
  'UUID_LICAO',
  'dictation',
  'Ditado',
  'Ouça a frase em ingles e escreva exatamente o que ouvir.',
  1,
  2,
  '{"prompt":"Ouça e escreva exatamente em ingles.","text":"I am happy.","translation":"Eu estou feliz."}'::jsonb,
  true
)
on conflict (id) do update
set
  lesson_id = excluded.lesson_id,
  type = excluded.type,
  title = excluded.title,
  instructions = excluded.instructions,
  difficulty = excluded.difficulty,
  position = excluded.position,
  data = excluded.data,
  published = excluded.published;

-- ---------- EXERCICIO 3: pronunciation ----------
insert into public.exercises (id, lesson_id, type, title, instructions, difficulty, position, data, published)
values (
  'UUID_EXERCICIO_3',
  'UUID_LICAO',
  'pronunciation',
  'Pronuncia',
  'Toque no microfone e fale a frase em ingles.',
  1,
  3,
  '{"phrase":"I am happy.","translation":"Eu estou feliz.","hint":"Pronuncie: ai ém ré-pi."}'::jsonb,
  true
)
on conflict (id) do update
set
  lesson_id = excluded.lesson_id,
  type = excluded.type,
  title = excluded.title,
  instructions = excluded.instructions,
  difficulty = excluded.difficulty,
  position = excluded.position,
  data = excluded.data,
  published = excluded.published;

commit;
