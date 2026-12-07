-- ============================================================
-- ENGLISH AI - CONTEUDO 002
-- Modulos 3 e 4 + 4 licoes + 12 exercicios
-- Execute no Supabase: SQL Editor > New query > Run
-- ============================================================

begin;

-- ------------------------------------------------------------
-- NOVOS MODULOS
-- ------------------------------------------------------------
insert into public.modules (id, slug, title, description, track, position, published)
values
  (
    '10000000-0000-0000-0000-000000000003',
    'gramatica-passado-futuro',
    'Passado e Futuro Simples',
    'Aprenda a falar do que ja aconteceu e do que vai acontecer.',
    'grammar',
    3,
    true
  ),
  (
    '10000000-0000-0000-0000-000000000004',
    'conversacao-dia-a-dia',
    'Conversacao do Dia a Dia',
    'Frases uteis para trabalho, viagem e situacoes reais.',
    'conversation',
    4,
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

-- ------------------------------------------------------------
-- NOVAS LICOES
-- ------------------------------------------------------------
insert into public.lessons (id, module_id, slug, title, description, position, published)
values
  (
    '20000000-0000-0000-0000-000000000301',
    '10000000-0000-0000-0000-000000000003',
    'simple-past',
    'Simple Past: o que ja aconteceu',
    'Use o Simple Past para falar de acoes concluidas no passado.',
    1,
    true
  ),
  (
    '20000000-0000-0000-0000-000000000302',
    '10000000-0000-0000-0000-000000000003',
    'futuro-com-going-to',
    'Futuro com Going To',
    'Use going to para planos e intencoes do futuro.',
    2,
    true
  ),
  (
    '20000000-0000-0000-0000-000000000401',
    '10000000-0000-0000-0000-000000000004',
    'no-trabalho',
    'No trabalho',
    'Frases essenciais para o ambiente de trabalho.',
    1,
    true
  ),
  (
    '20000000-0000-0000-0000-000000000402',
    '10000000-0000-0000-0000-000000000004',
    'viagem-e-direcoes',
    'Viagem e direcoes',
    'Pergunte e entenda direcoes em viagens.',
    2,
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

-- ------------------------------------------------------------
-- NOVOS EXERCICIOS
-- ------------------------------------------------------------
insert into public.exercises (
  id,
  lesson_id,
  type,
  title,
  instructions,
  difficulty,
  position,
  data,
  published
)
values
  (
    '30000000-0000-0000-0000-000000000301',
    '20000000-0000-0000-0000-000000000301',
    'drag_drop',
    'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1,
    1,
    '{"prompt":"Eu estudei ingles ontem.","answer":"I studied English yesterday","answerWords":["I","studied","English","yesterday"],"wordBank":["studied","I","yesterday","English","today","study"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000302',
    '20000000-0000-0000-0000-000000000301',
    'dictation',
    'Ditado: Simple Past',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1,
    2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"She worked last night.","translation":"Ela trabalhou ontem a noite."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000303',
    '20000000-0000-0000-0000-000000000301',
    'pronunciation',
    'Pronuncia: Simple Past',
    'Toque no microfone e fale a frase em ingles.',
    1,
    3,
    '{"phrase":"I studied English yesterday.","translation":"Eu estudei ingles ontem.","hint":"Pronuncie: ai stâ-did ín-glish iés-ter-dei."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000304',
    '20000000-0000-0000-0000-000000000302',
    'drag_drop',
    'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    2,
    1,
    '{"prompt":"Nos vamos viajar amanha.","answer":"We are going to travel tomorrow","answerWords":["We","are","going","to","travel","tomorrow"],"wordBank":["going","We","to","travel","are","tomorrow","yesterday"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000305',
    '20000000-0000-0000-0000-000000000302',
    'dictation',
    'Ditado: Going To',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1,
    2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"They are going to study.","translation":"Eles vao estudar."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000306',
    '20000000-0000-0000-0000-000000000302',
    'pronunciation',
    'Pronuncia: Going To',
    'Toque no microfone e fale a frase em ingles.',
    2,
    3,
    '{"phrase":"We are going to travel tomorrow.","translation":"Nos vamos viajar amanha.","hint":"Pronuncie: ui ár gôu-ing tu trá-vel tu-mô-rrou."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000401',
    '20000000-0000-0000-0000-000000000401',
    'drag_drop',
    'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1,
    1,
    '{"prompt":"Eu tenho uma reuniao as nove.","answer":"I have a meeting at nine","answerWords":["I","have","a","meeting","at","nine"],"wordBank":["have","I","meeting","a","nine","at","ten"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000402',
    '20000000-0000-0000-0000-000000000401',
    'dictation',
    'Ditado: Trabalho',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1,
    2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"I have a meeting at nine.","translation":"Eu tenho uma reuniao as nove."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000403',
    '20000000-0000-0000-0000-000000000401',
    'pronunciation',
    'Pronuncia: Pedido de ajuda',
    'Toque no microfone e fale a frase em ingles.',
    1,
    3,
    '{"phrase":"Can you help me, please?","translation":"Voce pode me ajudar, por favor?","hint":"Pronuncie: can iu rélp mi plis."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000404',
    '20000000-0000-0000-0000-000000000402',
    'drag_drop',
    'Monte a pergunta',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1,
    1,
    '{"prompt":"Onde fica o hotel?","answer":"Where is the hotel","answerWords":["Where","is","the","hotel"],"wordBank":["is","Where","the","hotel","airport","bank"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000405',
    '20000000-0000-0000-0000-000000000402',
    'dictation',
    'Ditado: Direcoes',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    2,
    2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"Where is the hotel, please?","translation":"Onde fica o hotel, por favor?"}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000406',
    '20000000-0000-0000-0000-000000000402',
    'pronunciation',
    'Pronuncia: Direcoes',
    'Toque no microfone e fale a frase em ingles.',
    2,
    3,
    '{"phrase":"Turn left at the corner.","translation":"Vire a esquerda na esquina.","hint":"Pronuncie: turn léft at de cór-ner."}'::jsonb,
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
