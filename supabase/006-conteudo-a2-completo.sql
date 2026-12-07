-- PREPARO MODULOS (nao remover esta linha)
alter table public.modules add column if not exists cefr_level text;
alter table public.modules add column if not exists can_do text;
alter table public.modules add column if not exists estimated_hours integer default 0;

alter table public.lessons add column if not exists cefr_level text;
alter table public.lessons add column if not exists can_do text;
alter table public.lessons add column if not exists input_content text;
alter table public.lessons add column if not exists structure_content text;
alter table public.lessons add column if not exists explanation_pt text;
alter table public.lessons add column if not exists explanation_en text;

insert into public.modules (id, slug, title, description, track, position, published)
values
  ('10000000-0000-0000-0000-000000000001','gramatica-simplificada','Gramatica Simplificada','Modulo inicial de gramatica.','grammar',1,true),
  ('10000000-0000-0000-0000-000000000002','conversacao-pratica','Conversacao Pratica','Modulo inicial de conversacao.','conversation',2,true),
  ('10000000-0000-0000-0000-000000000003','gramatica-passado-futuro','Passado e Futuro Simples','Passado e futuro.','grammar',3,true),
  ('10000000-0000-0000-0000-000000000004','conversacao-dia-a-dia','Conversacao do Dia a Dia','Situacoes reais.','conversation',4,true)
on conflict (id) do nothing;

begin;

update public.modules
set title = 'A2 - Vida, Passado e Planos',
    description = 'Curso A2: presente continuo, passado, futuro, quantidades, comparacoes, modais e pronomes objeto.',
    cefr_level = 'a2',
    estimated_hours = 150,
    position = 3,
    can_do = 'Descrever rotinas passadas, planos futuros, comparar coisas e lidar com situacoes familiares.'
where id = '10000000-0000-0000-0000-000000000003';

insert into public.lessons (
  id, module_id, slug, title, description, position, published,
  cefr_level, can_do, input_content, structure_content, explanation_pt
)
values
  (
    '20000000-0000-0000-0000-000000000303',
    '10000000-0000-0000-0000-000000000003',
    'present-continuous',
    'Present Continuous: agora',
    'Fale do que esta acontecendo neste momento.',
    1, true, 'a2',
    'Descrever o que esta acontecendo agora.',
    'A: What are you doing?
B: I am studying English. She is working now. We are watching TV.
A: Is he reading a book?',
    'Present Continuous: am/is/are + verbo com ing.
Uso: acoes agora ou planos futuros proximos.
Pergunta: Are you working? Is she studying?
Negativa: I am not working. She is not studying.
Vocabulario: study, work, watch, read, cook, run.',
    'Use am/is/are + ing para acoes acontecendo agora. Ex: I am studying. She is working.'
  ),
  (
    '20000000-0000-0000-0000-000000000301',
    '10000000-0000-0000-0000-000000000003',
    'simple-past',
    'Simple Past: verbos regulares',
    'Fale de acoes concluidas no passado com verbos regulares.',
    2, true, 'a2',
    'Falar de acoes concluidas no passado com verbos regulares.',
    'A: What did you do yesterday?
B: I worked all day. She studied English. We played soccer.
A: Did you watch the movie?',
    'Simple Past regular: verbo + ed.
work/worked, study/studied, play/played, watch/watched.
Pergunta: Did you work? Did she study?
Negativa: I did not work. She did not study.
Vocabulario: yesterday, last night, last week, ago.',
    'Use verbo + ed para passado regular. Perguntas e negativas usam did. Ex: I worked. Did you work?'
  ),
  (
    '20000000-0000-0000-0000-000000000304',
    '10000000-0000-0000-0000-000000000003',
    'simple-past-irregular',
    'Simple Past: verbos irregulares',
    'Aprenda os principais verbos irregulares no passado.',
    3, true, 'a2',
    'Narrar eventos passados com verbos irregulares.',
    'A: Did you go out last night?
B: Yes, I went to a party. I saw my friends. We ate pizza.
A: Did you have a good time?',
    'Irregulares: go/went, see/saw, eat/ate, have/had, do/did, make/made, take/took, come/came.
Pergunta: Did you go? Did she see?
Negativa: I did not go. She did not see.
Vocabulario: party, friends, pizza, movie, trip.',
    'Verbos irregulares mudam de forma no passado. Ex: go/went, see/saw, eat/ate.'
  ),
  (
    '20000000-0000-0000-0000-000000000302',
    '10000000-0000-0000-0000-000000000003',
    'futuro-com-going-to',
    'Futuro com Going To',
    'Fale de planos e intencoes ja decididas.',
    4, true, 'a2',
    'Falar de planos e intencoes futuras.',
    'A: What are you going to do tomorrow?
B: I am going to travel. She is going to study. We are going to visit our family.
A: Are you going to buy a car?',
    'Going to: am/is/are + going to + verbo base.
Uso: planos ja decididos e intencoes.
Pergunta: Are you going to travel?
Negativa: I am not going to travel.
Vocabulario: travel, study, visit, buy, tomorrow, next week.',
    'Use going to para planos ja decididos. Ex: I am going to travel tomorrow.'
  ),
  (
    '20000000-0000-0000-0000-000000000305',
    '10000000-0000-0000-0000-000000000003',
    'will-vs-going-to',
    'Will vs Going To',
    'Distinga planos de decisoes espontaneas e previsoes.',
    5, true, 'a2',
    'Distinguir planos de decisoes espontaneas.',
    'A: I think it will rain.
B: I am going to buy an umbrella.
A: The phone is ringing.
B: I will answer it.',
    'Will: decisoes no momento, previsoes, promessas, ofertas.
Going to: planos ja decididos, evidencia visivel.
Ex: I will help you. I am going to study tonight.
Negativa: will not / am not going to.',
    'Will para decisoes agora e previsoes. Going to para planos ja feitos. Ex: I will answer it. I am going to travel.'
  ),
  (
    '20000000-0000-0000-0000-000000000306',
    '10000000-0000-0000-0000-000000000003',
    'countables-uncountables',
    'Contaveis e incontaveis',
    'Use much, many, some, any e a lot of corretamente.',
    6, true, 'a2',
    'Quantificar coisas contaveis e incontaveis.',
    'A: How much water do you drink?
B: I drink a lot of water.
A: How many apples do you want?
B: I want some apples. There is not any milk.',
    'Countables: many, a few, apples, books.
Uncountables: much, a little, water, milk, money.
some em afirmativas; any em negativas e perguntas.
a lot of serve para ambos.
Vocabulario: water, milk, apple, money, rice.',
    'Use many para contaveis e much para incontaveis. some/any conforme o tipo de frase.'
  ),
  (
    '20000000-0000-0000-0000-000000000307',
    '10000000-0000-0000-0000-000000000003',
    'comparatives',
    'Comparativos',
    'Compare pessoas, lugares e coisas.',
    7, true, 'a2',
    'Comparar pessoas, lugares e coisas.',
    'A: This city is bigger than my town.
B: My car is more expensive than yours.
A: Today is hotter than yesterday.',
    'Adjetivo curto: + er (big/bigger, hot/hotter, tall/taller).
Adjetivo longo: more + adjetivo (more expensive, more beautiful).
Irregulares: good/better, bad/worse.
Use than para comparar.
Vocabulario: city, town, car, expensive, hot.',
    'Use er para adjetivos curtos e more para longos. Ex: bigger than, more expensive than.'
  ),
  (
    '20000000-0000-0000-0000-000000000308',
    '10000000-0000-0000-0000-000000000003',
    'superlatives',
    'Superlativos',
    'Destaque o maior, o melhor ou o pior de um grupo.',
    8, true, 'a2',
    'Destacar o maior, melhor ou pior de um grupo.',
    'A: This is the biggest city in the country.
B: She is the best student.
A: It is the most expensive hotel.',
    'Adjetivo curto: the + adjetivo + est (the biggest, the tallest).
Adjetivo longo: the most + adjetivo (the most expensive).
Irregulares: the best, the worst.
Vocabulario: country, student, hotel, best, worst.',
    'Use the + est para curtos e the most para longos. Ex: the biggest, the most expensive.'
  ),
  (
    '20000000-0000-0000-0000-000000000309',
    '10000000-0000-0000-0000-000000000003',
    'modals',
    'Modais: can, should, must, have to',
    'Expresse habilidade, conselho e obrigacao.',
    9, true, 'a2',
    'Expressar habilidade, conselho e obrigacao.',
    'A: Can you swim?
B: Yes, I can. You should see a doctor. You must wear a seatbelt. I have to work today.',
    'can/could: habilidade, permissao, pedido.
should: conselho.
must: obrigacao forte.
have to: obrigacao externa.
Negativa: cannot, should not, must not, do not have to.
Vocabulario: swim, doctor, seatbelt, work.',
    'can para habilidade, should para conselho, must/have to para obrigacao. Ex: You should rest.'
  ),
  (
    '20000000-0000-0000-0000-000000000310',
    '10000000-0000-0000-0000-000000000003',
    'object-pronouns',
    'Pronomes objeto e descricoes',
    'Use me, him, her, us, them e descreva pessoas.',
    10, true, 'a2',
    'Usar pronomes objeto e descrever pessoas.',
    'A: Do you like this song?
B: Yes, I like it. She called me. I saw them. He is tall and friendly.',
    'Object pronouns: me, you, him, her, it, us, them.
Vem depois do verbo: She called me. I like it.
Descricoes: tall, short, friendly, shy, kind, serious.
Vocabulario: song, clothes, weather, hobbies.',
    'Pronomes objeto vem depois do verbo. Ex: She called me. I saw them.'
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

insert into public.exercises (
  id, lesson_id, type, title, instructions, difficulty, position, data, published
)
values
  (
    '30000000-0000-0000-0000-000000000307',
    '20000000-0000-0000-0000-000000000303',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Eu estou estudando agora.","answer":"I am studying now","answerWords":["I","am","studying","now"],"wordBank":["am","I","now","studying","is","work","yesterday"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000308',
    '20000000-0000-0000-0000-000000000303',
    'dictation', 'Ditado: agora',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"She is working now.","translation":"Ela esta trabalhando agora."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000309',
    '20000000-0000-0000-0000-000000000303',
    'pronunciation', 'Pronuncia: pergunta',
    'Toque no microfone e fale a frase em ingles.',
    1, 3,
    '{"phrase":"What are you doing?","translation":"O que voce esta fazendo?","hint":"Pronuncie: uót ar iu du-ing."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000310',
    '20000000-0000-0000-0000-000000000304',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Eu fui a uma festa ontem.","answer":"I went to a party yesterday","answerWords":["I","went","to","a","party","yesterday"],"wordBank":["went","I","party","a","yesterday","to","go","today"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000311',
    '20000000-0000-0000-0000-000000000304',
    'dictation', 'Ditado: passado',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"I saw my friends.","translation":"Eu vi meus amigos."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000312',
    '20000000-0000-0000-0000-000000000304',
    'pronunciation', 'Pronuncia: passado',
    'Toque no microfone e fale a frase em ingles.',
    1, 3,
    '{"phrase":"We ate pizza last night.","translation":"Nos comemos pizza ontem a noite.","hint":"Pronuncie: ui eit pit-sa last nait."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000313',
    '20000000-0000-0000-0000-000000000305',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Eu vou te ajudar.","answer":"I will help you","answerWords":["I","will","help","you"],"wordBank":["will","I","you","help","going","to","yesterday"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000314',
    '20000000-0000-0000-0000-000000000305',
    'dictation', 'Ditado: previsao',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"I think it will rain.","translation":"Eu acho que vai chover."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000315',
    '20000000-0000-0000-0000-000000000305',
    'pronunciation', 'Pronuncia: decisao',
    'Toque no microfone e fale a frase em ingles.',
    1, 3,
    '{"phrase":"I will answer the phone.","translation":"Eu vou atender o telefone.","hint":"Pronuncie: ai uil an-ser de foun."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000316',
    '20000000-0000-0000-0000-000000000306',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Eu quero algumas macas.","answer":"I want some apples","answerWords":["I","want","some","apples"],"wordBank":["some","I","apples","want","any","much","water"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000317',
    '20000000-0000-0000-0000-000000000306',
    'dictation', 'Ditado: quantidade',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"There is not any milk.","translation":"Nao ha leite."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000318',
    '20000000-0000-0000-0000-000000000306',
    'pronunciation', 'Pronuncia: quantidade',
    'Toque no microfone e fale a frase em ingles.',
    2, 3,
    '{"phrase":"How much water do you drink?","translation":"Quanta agua voce bebe?","hint":"Pronuncie: rau match uó-ter du iu drink."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000319',
    '20000000-0000-0000-0000-000000000307',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Esta cidade e maior que minha cidade.","answer":"This city is bigger than my town","answerWords":["This","city","is","bigger","than","my","town"],"wordBank":["bigger","This","town","city","is","my","than","smaller","more"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000320',
    '20000000-0000-0000-0000-000000000307',
    'dictation', 'Ditado: comparacao',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    2, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"My car is more expensive than yours.","translation":"Meu carro e mais caro que o seu."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000321',
    '20000000-0000-0000-0000-000000000307',
    'pronunciation', 'Pronuncia: comparacao',
    'Toque no microfone e fale a frase em ingles.',
    2, 3,
    '{"phrase":"Today is hotter than yesterday.","translation":"Hoje esta mais quente que ontem.","hint":"Pronuncie: tu-dei is ró-ter den iés-ter-dei."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000322',
    '20000000-0000-0000-0000-000000000308',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Este e o maior hotel.","answer":"This is the biggest hotel","answerWords":["This","is","the","biggest","hotel"],"wordBank":["biggest","This","hotel","is","the","big","most"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000323',
    '20000000-0000-0000-0000-000000000308',
    'dictation', 'Ditado: superlativo',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"She is the best student.","translation":"Ela e a melhor estudante."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000324',
    '20000000-0000-0000-0000-000000000308',
    'pronunciation', 'Pronuncia: superlativo',
    'Toque no microfone e fale a frase em ingles.',
    2, 3,
    '{"phrase":"It is the most expensive hotel.","translation":"E o hotel mais caro.","hint":"Pronuncie: it is de moust iks-pen-siv rou-tel."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000325',
    '20000000-0000-0000-0000-000000000309',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Voce deveria ver um medico.","answer":"You should see a doctor","answerWords":["You","should","see","a","doctor"],"wordBank":["should","You","doctor","see","a","must","can"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000326',
    '20000000-0000-0000-0000-000000000309',
    'dictation', 'Ditado: obrigacao',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"I have to work today.","translation":"Eu tenho que trabalhar hoje."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000327',
    '20000000-0000-0000-0000-000000000309',
    'pronunciation', 'Pronuncia: habilidade',
    'Toque no microfone e fale a frase em ingles.',
    1, 3,
    '{"phrase":"Can you swim?","translation":"Voce sabe nadar?","hint":"Pronuncie: can iu suim."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000328',
    '20000000-0000-0000-0000-000000000310',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Ela me ligou.","answer":"She called me","answerWords":["She","called","me"],"wordBank":["called","She","me","him","I","they"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000329',
    '20000000-0000-0000-0000-000000000310',
    'dictation', 'Ditado: gosto',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"I like this song.","translation":"Eu gosto desta musica."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000330',
    '20000000-0000-0000-0000-000000000310',
    'pronunciation', 'Pronuncia: descricao',
    'Toque no microfone e fale a frase em ingles.',
    1, 3,
    '{"phrase":"He is tall and friendly.","translation":"Ele e alto e amigavel.","hint":"Pronuncie: ri is tól end frend-li."}'::jsonb,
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

