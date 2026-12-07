begin;

update public.modules
set title = 'A1 - Fundamentos do Ingles',
    description = 'Curso A1 completo: pronomes, to be, artigos, simple present, preposicoes e vocabulario essencial.',
    cefr_level = 'a1',
    estimated_hours = 100,
    position = 1,
    can_do = 'Apresentar-se, soletrar, pedir e dar informacoes pessoais basicas.'
where id = '10000000-0000-0000-0000-000000000001';

update public.modules set position = 2 where id = '10000000-0000-0000-0000-000000000002';
update public.modules set position = 3 where id = '10000000-0000-0000-0000-000000000003';
update public.modules set position = 4 where id = '10000000-0000-0000-0000-000000000004';

insert into public.lessons (
  id, module_id, slug, title, description, position, published,
  cefr_level, can_do, input_content, structure_content, explanation_pt
)
values
  (
    '20000000-0000-0000-0000-000000000103',
    '10000000-0000-0000-0000-000000000001',
    'pronomes-pessoais-posessivos',
    'Pronomes pessoais e possessivos',
    'Aprenda I, you, he, she e os possessivos my, your, his, her.',
    1, true, 'a1',
    'Apresentar-se e dizer nomes usando pronomes e possessivos.',
    'A: Hello. My name is Ana. What is your name?
B: I am Bruno. This is my sister. Her name is Carla.
A: Nice to meet you.',
    'Pronomes pessoais: I, you, he, she, it, we, they.
Possessivos: my, your, his, her, its, our, their.
Exemplos: I am a student. She is my friend. Their house is small.
Vocabulario: name, sister, brother, friend, student.',
    'Use I para eu, you para voce, he para ele, she para ela. Possessivos indicam dono: my book, your name.'
  ),
  (
    '20000000-0000-0000-0000-000000000101',
    '10000000-0000-0000-0000-000000000001',
    'verbo-to-be',
    'Verbo To Be: am, is, are',
    'Use o verbo to be para dizer quem voce e e como as coisas sao.',
    2, true, 'a1',
    'Dizer quem voce e e fazer perguntas simples com to be.',
    'A: Are you a student?
B: Yes, I am. She is my teacher. We are happy.
A: Is he your brother?
B: No, he is not.',
    'To be afirmativo: I am, you are, he/she/it is, we/they are.
Negativo: I am not, she is not, they are not.
Pergunta: Are you...? Is she...? Am I...?
Vocabulario: student, teacher, happy, brother.',
    'To be liga o sujeito a uma caracteristica: I am happy. She is a teacher. Are you ready?'
  ),
  (
    '20000000-0000-0000-0000-000000000104',
    '10000000-0000-0000-0000-000000000001',
    'artigos-plurais',
    'Artigos e plurais',
    'Use a, an, the e forme plurais regulares e irregulares.',
    3, true, 'a1',
    'Nomear objetos e usar singular e plural.',
    'A: I have a book.
B: The book is on the table. There are two children and three boxes.
A: I need an apple.',
    'a + som de consoante: a book, a car.
an + som de vogal: an apple, an egg.
the = algo especifico: the book on the table.
Plural: book/books, box/boxes, man/men, child/children.
Vocabulario: book, table, apple, box, child.',
    'Use a/an para um ou uma. Use the para o/a especifico. Plural geral acrescenta s; alguns usam es ou formas irregulares.'
  ),
  (
    '20000000-0000-0000-0000-000000000102',
    '10000000-0000-0000-0000-000000000001',
    'simple-present',
    'Simple Present: rotinas e gostos',
    'Fale de habitos, fatos e preferencias com do e does.',
    4, true, 'a1',
    'Falar de rotinas, fatos e gostos.',
    'A: Do you like coffee?
B: Yes, I do. She works every day. We study English.
A: Does he play soccer?
B: No, he does not.',
    'Simple Present: I/you/we/they + verbo base. he/she/it + verbo com s.
Perguntas: Do you...? Does she...?
Negativas: do not / does not + verbo base.
Vocabulario: work, study, like, play, every day.',
    'Use Simple Present para rotinas e fatos. He/she/it recebe s no verbo: She likes coffee.'
  ),
  (
    '20000000-0000-0000-0000-000000000105',
    '10000000-0000-0000-0000-000000000001',
    'preposicoes-basicas',
    'Preposicoes basicas: in, on, at',
    'Diga onde as coisas estao usando in, on e at.',
    5, true, 'a1',
    'Dizer onde pessoas e objetos estao.',
    'A: Where is the key?
B: It is on the table. The book is in the bag. I am at home.
A: Is the phone in your bag?',
    'in = dentro: in the bag, in the room.
on = sobre: on the table, on the chair.
at = ponto especifico: at home, at school, at 9.
Tempo: in the morning, on Monday, at night.
Vocabulario: key, table, bag, home, phone.',
    'in indica dentro, on indica sobre, at indica um ponto especifico. Ex: in the bag, on the table, at home.'
  ),
  (
    '20000000-0000-0000-0000-000000000106',
    '10000000-0000-0000-0000-000000000001',
    'there-is-are',
    'There is / There are',
    'Diga o que existe em um lugar usando there is e there are.',
    6, true, 'a1',
    'Dizer o que existe em um lugar.',
    'A: Is there a bank near here?
B: Yes, there is. There are two restaurants on this street.
A: Are there any hotels?',
    'There is = ha (singular). There are = ha (plural).
Pergunta: Is there...? Are there...?
Negativa: There is not / There are not.
Vocabulario: bank, restaurant, hotel, street, near here.',
    'Use there is para singular e there are para plural. Ex: There is a bank. There are two restaurants.'
  ),
  (
    '20000000-0000-0000-0000-000000000107',
    '10000000-0000-0000-0000-000000000001',
    'imperativos',
    'Imperativos e instrucoes',
    'De e siga instrucoes simples em ingles.',
    7, true, 'a1',
    'Dar e seguir instrucoes simples.',
    'A: Please sit down.
B: Open your book. Do not talk. Listen and repeat.
A: Stand up and write your name.',
    'Imperativo = verbo base sem sujeito: Sit down. Open the door.
Negativa: Do not + verbo: Do not talk.
Please para educacao: Please sit down.
Vocabulario: sit down, stand up, open, listen, repeat, write.',
    'Use o verbo base para dar instrucoes. Negativa com Do not. Ex: Open your book. Do not talk.'
  ),
  (
    '20000000-0000-0000-0000-000000000108',
    '10000000-0000-0000-0000-000000000001',
    'adverbios-frequencia',
    'Adverbios de frequencia',
    'Descreva habitos com always, usually, sometimes e never.',
    8, true, 'a1',
    'Descrever habitos e frequencia.',
    'A: Do you always study?
B: I usually study at night. I never drink coffee. She sometimes works late.
A: He is always happy.',
    'always 100%, usually, often, sometimes, rarely, never 0%.
Antes do verbo principal: I always study.
Depois do to be: She is always happy.
Vocabulario: always, usually, sometimes, never, study, work.',
    'Adverbios de frequencia dizem quantas vezes algo acontece. I always study. She is always happy.'
  ),
  (
    '20000000-0000-0000-0000-000000000109',
    '10000000-0000-0000-0000-000000000001',
    'numeros-horas-datas',
    'Numeros, horas e datas',
    'Diga numeros, horas, dias da semana e meses.',
    9, true, 'a1',
    'Dizer horas, dias e numeros basicos.',
    'A: What time is it?
B: It is nine thirty. My class is on Monday. I have two brothers.
A: When is your birthday?
B: It is in May.',
    'Numeros: one, two, three, four, five...
Horas: It is nine thirty. It is ten fifteen.
Dias: on Monday, on Tuesday.
Meses: in May, in January.
Vocabulario: time, class, birthday, brother, Monday, May.',
    'Use What time is it? para horas. on para dias, in para meses. Ex: It is nine thirty. My class is on Monday.'
  ),
  (
    '20000000-0000-0000-0000-000000000110',
    '10000000-0000-0000-0000-000000000001',
    'familia-comida-objetos',
    'Familia, comida e objetos',
    'Fale da familia e de comidas e objetos do dia a dia.',
    10, true, 'a1',
    'Falar da familia e de comidas e objetos.',
    'A: This is my mother.
B: I like rice and beans. The phone is on the chair. My father drinks water.
A: Do you like coffee?',
    'Familia: mother, father, sister, brother.
Comida: rice, beans, water, coffee, apple.
Objetos: phone, chair, table, bag, book.
Estruturas: This is... / I like... / I have...
Vocabulario essencial A1.',
    'Use This is para apresentar pessoas. I like para gostos. I have para posse. Ex: This is my mother. I like rice.'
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
    '30000000-0000-0000-0000-000000000107',
    '20000000-0000-0000-0000-000000000103',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Este e meu irmao.","answer":"This is my brother","answerWords":["This","is","my","brother"],"wordBank":["is","This","brother","my","your","sister","are"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000108',
    '20000000-0000-0000-0000-000000000103',
    'dictation', 'Ditado: apresentacao',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"My name is Ana.","translation":"Meu nome e Ana."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000109',
    '20000000-0000-0000-0000-000000000103',
    'pronunciation', 'Pronuncia: pergunta',
    'Toque no microfone e fale a frase em ingles.',
    1, 3,
    '{"phrase":"What is your name?","translation":"Qual e o seu nome?","hint":"Pronuncie: uót is iór neim."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000110',
    '20000000-0000-0000-0000-000000000104',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Eu tenho um livro e duas canetas.","answer":"I have a book and two pens","answerWords":["I","have","a","book","and","two","pens"],"wordBank":["have","I","book","a","pens","two","and","an","three"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000111',
    '20000000-0000-0000-0000-000000000104',
    'dictation', 'Ditado: plural',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"The books are on the table.","translation":"Os livros estao sobre a mesa."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000112',
    '20000000-0000-0000-0000-000000000104',
    'pronunciation', 'Pronuncia: familia',
    'Toque no microfone e fale a frase em ingles.',
    1, 3,
    '{"phrase":"I have two children.","translation":"Eu tenho dois filhos.","hint":"Pronuncie: ai rév tu tchil-dren."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000113',
    '20000000-0000-0000-0000-000000000105',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"O livro esta dentro da bolsa.","answer":"The book is in the bag","answerWords":["The","book","is","in","the","bag"],"wordBank":["in","The","bag","book","is","the","on","at"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000114',
    '20000000-0000-0000-0000-000000000105',
    'dictation', 'Ditado: localizacao',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"The key is on the table.","translation":"A chave esta sobre a mesa."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000115',
    '20000000-0000-0000-0000-000000000105',
    'pronunciation', 'Pronuncia: em casa',
    'Toque no microfone e fale a frase em ingles.',
    1, 3,
    '{"phrase":"I am at home.","translation":"Eu estou em casa.","hint":"Pronuncie: ai ém at rôum."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000116',
    '20000000-0000-0000-0000-000000000106',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Ha um banco perto daqui.","answer":"There is a bank near here","answerWords":["There","is","a","bank","near","here"],"wordBank":["is","There","bank","a","here","near","are","two"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000117',
    '20000000-0000-0000-0000-000000000106',
    'dictation', 'Ditado: existencia',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"There are two restaurants.","translation":"Ha dois restaurantes."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000118',
    '20000000-0000-0000-0000-000000000106',
    'pronunciation', 'Pronuncia: pergunta',
    'Toque no microfone e fale a frase em ingles.',
    2, 3,
    '{"phrase":"Is there a bank near here?","translation":"Ha um banco perto daqui?","hint":"Pronuncie: is dér a bank nír rír."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000119',
    '20000000-0000-0000-0000-000000000107',
    'drag_drop', 'Monte a instrucao',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Por favor, abra seu livro.","answer":"Please open your book","answerWords":["Please","open","your","book"],"wordBank":["open","Please","book","your","close","my","sit"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000120',
    '20000000-0000-0000-0000-000000000107',
    'dictation', 'Ditado: instrucao',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"Listen and repeat.","translation":"Ouça e repita."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000121',
    '20000000-0000-0000-0000-000000000107',
    'pronunciation', 'Pronuncia: instrucao',
    'Toque no microfone e fale a frase em ingles.',
    1, 3,
    '{"phrase":"Sit down, please.","translation":"Sente-se, por favor.","hint":"Pronuncie: sit daun plis."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000122',
    '20000000-0000-0000-0000-000000000108',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Eu sempre estudo a noite.","answer":"I always study at night","answerWords":["I","always","study","at","night"],"wordBank":["always","I","night","study","at","never","morning"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000123',
    '20000000-0000-0000-0000-000000000108',
    'dictation', 'Ditado: frequencia',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"She sometimes works late.","translation":"Ela as vezes trabalha ate tarde."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000124',
    '20000000-0000-0000-0000-000000000108',
    'pronunciation', 'Pronuncia: habito',
    'Toque no microfone e fale a frase em ingles.',
    1, 3,
    '{"phrase":"I never drink coffee.","translation":"Eu nunca bebo cafe.","hint":"Pronuncie: ai né-ter drink có-fi."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000125',
    '20000000-0000-0000-0000-000000000109',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Minha aula e na segunda-feira.","answer":"My class is on Monday","answerWords":["My","class","is","on","Monday"],"wordBank":["on","My","Monday","class","is","in","Tuesday"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000126',
    '20000000-0000-0000-0000-000000000109',
    'dictation', 'Ditado: horas',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"It is nine thirty.","translation":"Sao nove e meia."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000127',
    '20000000-0000-0000-0000-000000000109',
    'pronunciation', 'Pronuncia: familia',
    'Toque no microfone e fale a frase em ingles.',
    1, 3,
    '{"phrase":"I have two brothers.","translation":"Eu tenho dois irmaos.","hint":"Pronuncie: ai rév tu bró-ders."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000128',
    '20000000-0000-0000-0000-000000000110',
    'drag_drop', 'Monte a frase',
    'Arraste ou toque nas palavras para formar a frase em ingles.',
    1, 1,
    '{"prompt":"Eu gosto de arroz e feijao.","answer":"I like rice and beans","answerWords":["I","like","rice","and","beans"],"wordBank":["like","I","beans","rice","and","water","drink"]}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000129',
    '20000000-0000-0000-0000-000000000110',
    'dictation', 'Ditado: familia',
    'Ouça a frase em ingles e escreva exatamente o que ouvir.',
    1, 2,
    '{"prompt":"Ouça e escreva exatamente em ingles.","text":"This is my mother.","translation":"Esta e minha mae."}'::jsonb,
    true
  ),
  (
    '30000000-0000-0000-0000-000000000130',
    '20000000-0000-0000-0000-000000000110',
    'pronunciation', 'Pronuncia: familia',
    'Toque no microfone e fale a frase em ingles.',
    1, 3,
    '{"phrase":"My father drinks water.","translation":"Meu pai bebe agua.","hint":"Pronuncie: mai fá-der drinks uó-ter."}'::jsonb,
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
