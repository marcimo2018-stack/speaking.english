begin;

update public.modules
set cefr_level = 'a1', estimated_hours = 50,
    can_do = 'Cumprimentar, pedir informacoes e fazer pedidos simples.'
where id = '10000000-0000-0000-0000-000000000002';

update public.modules
set cefr_level = 'a2', estimated_hours = 75,
    can_do = 'Lidar com situacoes praticas de trabalho e viagem.'
where id = '10000000-0000-0000-0000-000000000004';

insert into public.lessons (
  id, module_id, slug, title, description, position, published,
  cefr_level, can_do, input_content, structure_content, explanation_pt
)
values
  (
    '20000000-0000-0000-0000-000000000401',
    '10000000-0000-0000-0000-000000000004',
    'no-trabalho',
    'No trabalho',
    'Frases essenciais para o ambiente de trabalho.',
    1, true, 'a2',
    'Participar de interacoes simples no trabalho.',
    'A: I have a meeting at nine.
B: Can you help me, please?
A: She works in an office. We have a new project.',
    'Frases uteis: I have a meeting. Can you help me? I need to finish this.
Vocabulario: meeting, office, project, deadline, colleague, email.
Estruturas: Can you...? I have to... I need to...',
    'Use frases diretas e educadas no trabalho. Ex: Can you help me, please?'
  ),
  (
    '20000000-0000-0000-0000-000000000402',
    '10000000-0000-0000-0000-000000000004',
    'viagem-e-direcoes',
    'Viagem e direcoes',
    'Pergunte e entenda direcoes em viagens.',
    2, true, 'a2',
    'Pedir e entender direcoes e informacoes de viagem.',
    'A: Where is the hotel, please?
B: Turn left at the corner. It is next to the bank.
A: How much is the ticket?',
    'Direcoes: turn left, turn right, go straight, next to, between, across from.
Perguntas: Where is...? How much is...? How do I get to...?
Vocabulario: hotel, bank, ticket, airport, station, corner.',
    'Use Where is...? para localizar e imperativos para dar direcoes. Ex: Turn left at the corner.'
  )
on conflict (id) do update
set
  module_id = excluded.module_id,
  slug = excluded.slug,
  title = excluded.title,
  description = excluded.description,
  position = excluded.position,
  published = excluded.published,
  cefr_level = excluded.cefr_level,
  can_do = excluded.can_do,
  input_content = excluded.input_content,
  structure_content = excluded.structure_content,
  explanation_pt = excluded.explanation_pt;

insert into public.exercises (id, lesson_id, type, title, instructions, difficulty, position, data, published)
values
  ('30000000-0000-0000-0000-000000000401','20000000-0000-0000-0000-000000000401','drag_drop','Monte a frase','Arraste ou toque nas palavras.',1,1,'{"prompt":"Eu tenho uma reuniao as nove.","answer":"I have a meeting at nine","answerWords":["I","have","a","meeting","at","nine"],"wordBank":["have","I","meeting","a","nine","at","ten"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000402','20000000-0000-0000-0000-000000000401','dictation','Ditado: Trabalho','Ouça e escreva exatamente.',1,2,'{"prompt":"Ouça e escreva exatamente em ingles.","text":"I have a meeting at nine.","translation":"Eu tenho uma reuniao as nove."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000403','20000000-0000-0000-0000-000000000401','pronunciation','Pronuncia: Pedido de ajuda','Fale a frase em ingles.',1,3,'{"phrase":"Can you help me, please?","translation":"Voce pode me ajudar, por favor?","hint":"can iu relp mi plis"}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000404','20000000-0000-0000-0000-000000000402','drag_drop','Monte a pergunta','Arraste ou toque nas palavras.',1,1,'{"prompt":"Onde fica o hotel?","answer":"Where is the hotel","answerWords":["Where","is","the","hotel"],"wordBank":["is","Where","the","hotel","airport","bank"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000405','20000000-0000-0000-0000-000000000402','dictation','Ditado: Direcoes','Ouça e escreva exatamente.',2,2,'{"prompt":"Ouça e escreva exatamente em ingles.","text":"Where is the hotel, please?","translation":"Onde fica o hotel, por favor?"}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000406','20000000-0000-0000-0000-000000000402','pronunciation','Pronuncia: Direcoes','Fale a frase em ingles.',2,3,'{"phrase":"Turn left at the corner.","translation":"Vire a esquerda na esquina.","hint":"turn left at de cor-ner"}'::jsonb,true)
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

update public.lessons l
set cefr_level = m.cefr_level,
    explanation_pt = coalesce(l.explanation_pt, l.description)
from public.modules m
where l.module_id = m.id;

notify pgrst, 'reload schema';

commit;
