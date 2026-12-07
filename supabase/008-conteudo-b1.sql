begin;

insert into public.modules (id, slug, title, description, track, position, published, cefr_level, can_do, estimated_hours)
values (
  '10000000-0000-0000-0000-000000000005',
  'b1-intermediario-conectivo',
  'B1 - Intermediario Conectivo',
  'Present Perfect, condicionais, voz passiva, phrasal verbs e narracao de experiencias.',
  'grammar', 5, true, 'b1',
  'Narrar experiencias, explicar planos e dar opinioes com razoes.',
  200
)
on conflict (id) do update
set slug=excluded.slug, title=excluded.title, description=excluded.description,
    track=excluded.track, position=excluded.position, published=excluded.published,
    cefr_level=excluded.cefr_level, can_do=excluded.can_do, estimated_hours=excluded.estimated_hours;

insert into public.lessons (
  id, module_id, slug, title, description, position, published,
  cefr_level, can_do, input_content, structure_content, explanation_pt
)
values
  (
    '20000000-0000-0000-0000-000000000501',
    '10000000-0000-0000-0000-000000000005',
    'present-perfect-experiences',
    'Present Perfect: experiences',
    'Talk about life experiences with ever and never.',
    1, true, 'b1',
    'Talk about life experiences using ever and never.',
    'A: Have you ever travelled abroad?
B: Yes, I have. I have visited Portugal twice. I have never been to Japan.
A: Has she ever tried sushi?
B: No, she has not.',
    'Present Perfect = have/has + past participle.
Use it for life experiences when the exact time is not important.
ever in questions, never in negative statements.
Examples: Have you ever flown? I have never flown.
Nota: nao use yesterday ou last week com Present Perfect.',
    'Use have/has + participio para experiencias de vida, sem dizer quando aconteceram.'
  ),
  (
    '20000000-0000-0000-0000-000000000502',
    '10000000-0000-0000-0000-000000000005',
    'present-perfect-markers',
    'Present Perfect: for, since, already, yet',
    'Use time markers to say how long and what is finished.',
    2, true, 'b1',
    'Say how long something has happened and what is already done.',
    'A: How long have you lived here?
B: I have lived here since 2019. I have worked here for five years.
A: Have you finished yet?
B: I have just finished. I have already sent the email.',
    'for + period of time: for two years, for a long time.
since + starting point: since Monday, since 2019.
already and just in affirmative sentences.
yet in questions and negatives: I have not finished yet.
Nota: for = duracao, since = ponto inicial.',
    'for indica duracao e since indica o inicio. already/just/yet mudam o sentido do tempo.'
  ),
  (
    '20000000-0000-0000-0000-000000000503',
    '10000000-0000-0000-0000-000000000005',
    'past-vs-present-perfect',
    'Simple Past vs Present Perfect',
    'Choose the correct tense based on the time reference.',
    3, true, 'b1',
    'Choose between finished time and unfinished time.',
    'A: I saw that film last week.
B: I have seen it three times.
A: Did you call her yesterday?
B: No, I have not called her yet.',
    'Simple Past: finished time expressions (yesterday, last week, in 2010).
Present Perfect: unfinished time or experience (today, this week, ever, yet, so far).
Compare: I lost my keys yesterday. I have lost my keys (I still cannot find them).
Nota: a expressao de tempo decide o tempo verbal.',
    'Tempo terminado pede Simple Past. Tempo aberto ou experiencia pede Present Perfect.'
  ),
  (
    '20000000-0000-0000-0000-000000000504',
    '10000000-0000-0000-0000-000000000005',
    'past-continuous',
    'Past Continuous',
    'Describe actions in progress in the past.',
    4, true, 'b1',
    'Describe an action in progress interrupted by another.',
    'A: What were you doing at eight?
B: I was studying. While I was cooking, the phone rang.
A: They were talking when the teacher arrived.',
    'Past Continuous = was/were + verb-ing.
It shows an action in progress at a past moment.
while + past continuous; when + simple past.
Example: While I was reading, she called.
Nota: acao longa = continuous, acao curta = simple past.',
    'Use was/were + ing para acao em andamento no passado, interrompida por outra.'
  ),
  (
    '20000000-0000-0000-0000-000000000505',
    '10000000-0000-0000-0000-000000000005',
    'zero-first-conditional',
    'Zero and First Conditional',
    'Talk about facts and real future possibilities.',
    5, true, 'b1',
    'Talk about facts and real future conditions.',
    'A: If you heat water, it boils.
B: If it rains tomorrow, I will stay home.
A: If you study, you will pass the exam.',
    'Zero Conditional: If + present simple, present simple (facts and routines).
First Conditional: If + present simple, will + base verb (real future possibility).
Never use will right after if.
Example: If I have time, I will call you.
Nota: if从句 usa presente, mesmo falando do futuro.',
    'Zero para fatos, First para possibilidades reais. Nunca use will depois de if.'
  ),
  (
    '20000000-0000-0000-0000-000000000506',
    '10000000-0000-0000-0000-000000000005',
    'second-conditional',
    'Second Conditional',
    'Talk about unreal or unlikely situations.',
    6, true, 'b1',
    'Imagine situations and give hypothetical answers.',
    'A: If I had more time, I would learn piano.
B: If she were here, she would help us.
A: What would you do if you won the lottery?',
    'Second Conditional: If + past simple, would + base verb.
It describes unreal or unlikely present/future situations.
In formal style use were for all persons: If I were you.
Example: If I spoke fluent English, I would apply for that job.
Nota: passado aqui indica hipotese, nao tempo passado.',
    'Use If + passado e would para situacoes hipoteticas ou improvaveis.'
  ),
  (
    '20000000-0000-0000-0000-000000000507',
    '10000000-0000-0000-0000-000000000005',
    'passive-voice',
    'Passive Voice',
    'Focus on the action instead of the person who does it.',
    7, true, 'b1',
    'Describe processes and results using the passive.',
    'A: This book was written by a Brazilian author.
B: English is spoken in many countries.
A: The report will be sent tomorrow.',
    'Passive = be + past participle.
Present: is/are + participle. Past: was/were + participle.
Future: will be + participle.
Use by to mention the agent when it matters.
Nota: o foco passa de quem faz para o que e feito.',
    'Use be + participio quando o importante e a acao, nao quem a realizou.'
  ),
  (
    '20000000-0000-0000-0000-000000000508',
    '10000000-0000-0000-0000-000000000005',
    'phrasal-verbs-essentials',
    'Essential Phrasal Verbs',
    'Learn the most frequent phrasal verbs in daily English.',
    8, true, 'b1',
    'Understand and use common phrasal verbs.',
    'A: I need to look up this word.
B: Please turn off the light.
A: She gave up smoking. We ran out of milk.',
    'look up = search information. turn on/off = activate/deactivate.
give up = quit. run out of = have none left.
put off = postpone. get along with = have a good relationship.
take off = leave the ground / remove clothes.
Nota: muitos aceitam objeto entre o verbo e a particula: turn the light off.',
    'Phrasal verbs combinam verbo + particula e mudam o sentido. Aprenda em contexto.'
  ),
  (
    '20000000-0000-0000-0000-000000000509',
    '10000000-0000-0000-0000-000000000005',
    'relative-pronouns',
    'Relative Pronouns',
    'Connect ideas with who, which, that, where and whose.',
    9, true, 'b1',
    'Add essential information about people, things and places.',
    'A: The man who called is my boss.
B: This is the book that I told you about.
A: That is the city where I was born.',
    'who for people, which/that for things, where for places, whose for possession.
Defining relative clauses give essential information and have no commas.
Example: The student who studies every day gets better results.
Nota: that pode substituir who/which em clauses definidoras.',
    'Use pronomes relativos para juntar frases e dar informacao essencial.'
  ),
  (
    '20000000-0000-0000-0000-000000000510',
    '10000000-0000-0000-0000-000000000005',
    'used-to-and-opinions',
    'Used to and giving opinions',
    'Talk about past habits and defend your point of view.',
    10, true, 'b1',
    'Describe past habits and give reasons for opinions.',
    'A: I used to work in a bank.
B: I did not use to like coffee.
A: In my opinion, remote work is better because it saves time.',
    'used to + base verb for past habits that no longer happen.
Negative: did not use to. Question: Did you use to...?
Opinions: In my opinion..., I think... because..., The main reason is...
Nota: used to so existe para o passado; para o presente use usually.',
    'Use used to para habitos antigos e conectivos porque/because para justificar opinioes.'
  )
on conflict (id) do update
set module_id=excluded.module_id, slug=excluded.slug, title=excluded.title,
    description=excluded.description, position=excluded.position, published=excluded.published,
    cefr_level=excluded.cefr_level, can_do=excluded.can_do,
    input_content=excluded.input_content, structure_content=excluded.structure_content,
    explanation_pt=excluded.explanation_pt;

insert into public.exercises (id, lesson_id, type, title, instructions, difficulty, position, data, published)
values
  ('30000000-0000-0000-0000-000000000501','20000000-0000-0000-0000-000000000501','drag_drop','Build the sentence','Arrange the words to form the English sentence.',2,1,'{"prompt":"Eu nunca estive no Japao.","answer":"I have never been to Japan","answerWords":["I","have","never","been","to","Japan"],"wordBank":["have","I","Japan","never","to","been","was","ever"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000502','20000000-0000-0000-0000-000000000501','dictation','Dictation: experience','Listen and write exactly what you hear.',2,2,'{"prompt":"Listen and write exactly in English.","text":"Have you ever travelled abroad?","translation":"Voce ja viajou para o exterior?"}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000503','20000000-0000-0000-0000-000000000501','pronunciation','Pronunciation: experience','Hold the button and say the sentence.',2,3,'{"phrase":"I have visited Portugal twice.","translation":"Eu visitei Portugal duas vezes.","hint":"ai rev vi-zi-ted por-tu-gal tuais"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000504','20000000-0000-0000-0000-000000000502','drag_drop','Build the sentence','Arrange the words to form the English sentence.',2,1,'{"prompt":"Eu moro aqui desde 2019.","answer":"I have lived here since 2019","answerWords":["I","have","lived","here","since","2019"],"wordBank":["lived","I","2019","have","since","here","for","live"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000505','20000000-0000-0000-0000-000000000502','dictation','Dictation: just finished','Listen and write exactly what you hear.',2,2,'{"prompt":"Listen and write exactly in English.","text":"I have just finished the report.","translation":"Eu acabei de terminar o relatorio."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000506','20000000-0000-0000-0000-000000000502','pronunciation','Pronunciation: yet','Hold the button and say the sentence.',2,3,'{"phrase":"Have you finished yet?","translation":"Voce ja terminou?","hint":"rev iu fi-nisht iet"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000507','20000000-0000-0000-0000-000000000503','drag_drop','Build the sentence','Arrange the words to form the English sentence.',2,1,'{"prompt":"Eu vi esse filme ontem.","answer":"I saw that film yesterday","answerWords":["I","saw","that","film","yesterday"],"wordBank":["saw","I","yesterday","film","that","have","seen"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000508','20000000-0000-0000-0000-000000000503','dictation','Dictation: contrast','Listen and write exactly what you hear.',2,2,'{"prompt":"Listen and write exactly in English.","text":"I have seen it three times.","translation":"Eu ja vi isso tres vezes."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000509','20000000-0000-0000-0000-000000000503','pronunciation','Pronunciation: past question','Hold the button and say the sentence.',2,3,'{"phrase":"Did you call her yesterday?","translation":"Voce ligou para ela ontem?","hint":"did iu col rer ies-ter-dei"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000510','20000000-0000-0000-0000-000000000504','drag_drop','Build the sentence','Arrange the words to form the English sentence.',2,1,'{"prompt":"Eu estava estudando as oito.","answer":"I was studying at eight","answerWords":["I","was","studying","at","eight"],"wordBank":["studying","I","eight","was","at","were","study"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000511','20000000-0000-0000-0000-000000000504','dictation','Dictation: interruption','Listen and write exactly what you hear.',2,2,'{"prompt":"Listen and write exactly in English.","text":"While I was cooking, the phone rang.","translation":"Enquanto eu cozinhava, o telefone tocou."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000512','20000000-0000-0000-0000-000000000504','pronunciation','Pronunciation: past continuous','Hold the button and say the sentence.',2,3,'{"phrase":"They were talking when the teacher arrived.","translation":"Eles estavam conversando quando o professor chegou.","hint":"dei uer to-king uen de ti-tcher a-raivd"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000513','20000000-0000-0000-0000-000000000505','drag_drop','Build the sentence','Arrange the words to form the English sentence.',2,1,'{"prompt":"Se chover amanha, eu vou ficar em casa.","answer":"If it rains tomorrow I will stay home","answerWords":["If","it","rains","tomorrow","I","will","stay","home"],"wordBank":["rains","If","home","it","will","tomorrow","stay","I","would"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000514','20000000-0000-0000-0000-000000000505','dictation','Dictation: first conditional','Listen and write exactly what you hear.',2,2,'{"prompt":"Listen and write exactly in English.","text":"If you study, you will pass.","translation":"Se voce estudar, voce vai passar."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000515','20000000-0000-0000-0000-000000000505','pronunciation','Pronunciation: condition','Hold the button and say the sentence.',2,3,'{"phrase":"If it rains, I will stay home.","translation":"Se chover, eu vou ficar em casa.","hint":"if it reins ai uil stei roum"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000516','20000000-0000-0000-0000-000000000506','drag_drop','Build the sentence','Arrange the words to form the English sentence.',3,1,'{"prompt":"Se eu tivesse mais tempo, eu aprenderia piano.","answer":"If I had more time I would learn piano","answerWords":["If","I","had","more","time","I","would","learn","piano"],"wordBank":["had","If","piano","more","I","would","time","learn","have"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000517','20000000-0000-0000-0000-000000000506','dictation','Dictation: unreal','Listen and write exactly what you hear.',3,2,'{"prompt":"Listen and write exactly in English.","text":"If she were here, she would help us.","translation":"Se ela estivesse aqui, ela nos ajudaria."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000518','20000000-0000-0000-0000-000000000506','pronunciation','Pronunciation: hypothesis','Hold the button and say the sentence.',3,3,'{"phrase":"What would you do if you won the lottery?","translation":"O que voce faria se ganhasse na loteria?","hint":"uót wud iu du if iu uan de lo-te-ri"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000519','20000000-0000-0000-0000-000000000507','drag_drop','Build the sentence','Arrange the words to form the English sentence.',3,1,'{"prompt":"Este livro foi escrito por um autor brasileiro.","answer":"This book was written by a Brazilian author","answerWords":["This","book","was","written","by","a","Brazilian","author"],"wordBank":["written","This","author","was","by","book","Brazilian","a","is"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000520','20000000-0000-0000-0000-000000000507','dictation','Dictation: passive','Listen and write exactly what you hear.',2,2,'{"prompt":"Listen and write exactly in English.","text":"English is spoken in many countries.","translation":"Ingles e falado em muitos paises."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000521','20000000-0000-0000-0000-000000000507','pronunciation','Pronunciation: future passive','Hold the button and say the sentence.',3,3,'{"phrase":"The report will be sent tomorrow.","translation":"O relatorio sera enviado amanha.","hint":"de ri-port uil bi sent tu-mo-rou"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000522','20000000-0000-0000-0000-000000000508','drag_drop','Build the sentence','Arrange the words to form the English sentence.',2,1,'{"prompt":"Eu preciso procurar esta palavra.","answer":"I need to look up this word","answerWords":["I","need","to","look","up","this","word"],"wordBank":["look","I","word","need","up","to","this","after"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000523','20000000-0000-0000-0000-000000000508','dictation','Dictation: phrasal verb','Listen and write exactly what you hear.',2,2,'{"prompt":"Listen and write exactly in English.","text":"Please turn off the light.","translation":"Por favor, apague a luz."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000524','20000000-0000-0000-0000-000000000508','pronunciation','Pronunciation: give up','Hold the button and say the sentence.',3,3,'{"phrase":"She gave up smoking last year.","translation":"Ela parou de fumar no ano passado.","hint":"xi geiv ap smo-king last ier"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000525','20000000-0000-0000-0000-000000000509','drag_drop','Build the sentence','Arrange the words to form the English sentence.',2,1,'{"prompt":"O homem que ligou e meu chefe.","answer":"The man who called is my boss","answerWords":["The","man","who","called","is","my","boss"],"wordBank":["who","The","boss","man","is","called","my","which"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000526','20000000-0000-0000-0000-000000000509','dictation','Dictation: relative clause','Listen and write exactly what you hear.',3,2,'{"prompt":"Listen and write exactly in English.","text":"This is the book that I told you about.","translation":"Este e o livro de que eu te falei."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000527','20000000-0000-0000-0000-000000000509','pronunciation','Pronunciation: where','Hold the button and say the sentence.',3,3,'{"phrase":"That is the city where I was born.","translation":"Essa e a cidade onde eu nasci.","hint":"dat is de si-ti uer ai uaz born"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000528','20000000-0000-0000-0000-000000000510','drag_drop','Build the sentence','Arrange the words to form the English sentence.',2,1,'{"prompt":"Eu costumava trabalhar em um banco.","answer":"I used to work in a bank","answerWords":["I","used","to","work","in","a","bank"],"wordBank":["used","I","bank","to","in","work","a","use"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000529','20000000-0000-0000-0000-000000000510','dictation','Dictation: past habit','Listen and write exactly what you hear.',2,2,'{"prompt":"Listen and write exactly in English.","text":"I did not use to like coffee.","translation":"Eu nao costumava gostar de cafe."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000530','20000000-0000-0000-0000-000000000510','pronunciation','Pronunciation: opinion','Hold the button and say the sentence.',3,3,'{"phrase":"In my opinion, remote work is better.","translation":"Na minha opiniao, o trabalho remoto e melhor.","hint":"in mai o-pin-ion ri-mout uerk is be-ter"}'::jsonb,true)
on conflict (id) do update
set lesson_id=excluded.lesson_id, type=excluded.type, title=excluded.title,
    instructions=excluded.instructions, difficulty=excluded.difficulty,
    position=excluded.position, data=excluded.data, published=excluded.published;

commit;
