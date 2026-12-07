begin;

insert into public.modules (id, slug, title, description, track, position, published, cefr_level, can_do, estimated_hours)
values (
  '10000000-0000-0000-0000-000000000006',
  'b2-fluencia-argumentacao',
  'B2 - Fluencia e Argumentacao',
  'Perfect continuous, past perfect, conditionals, reported speech, past modals, causative and wish.',
  'grammar', 6, true, 'b2',
  'Interact with fluency and spontaneity, defend viewpoints and understand complex texts.',
  250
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
    '20000000-0000-0000-0000-000000000601',
    '10000000-0000-0000-0000-000000000006',
    'present-perfect-continuous',
    'Present Perfect Continuous',
    'Emphasise duration and the ongoing nature of an activity.',
    1, true, 'b2',
    'Emphasise how long an activity has been in progress.',
    'A: You look exhausted.
B: I have been working on this report all morning.
A: How long have you been studying English?
B: I have been studying it for six years, and I am still improving.',
    'Present Perfect Continuous = have/has been + verb-ing.
It emphasises duration or a recent activity with visible results.
Compare the focus: I have written three reports (result) versus I have been writing reports all day (activity).
Stative verbs such as know, believe and own are not normally used in the continuous form.
Typical markers: all morning, lately, recently, for, since.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000602',
    '10000000-0000-0000-0000-000000000006',
    'past-perfect',
    'Past Perfect',
    'Show clearly which of two past events happened first.',
    2, true, 'b2',
    'Sequence past events precisely in narration.',
    'A: When I arrived, the meeting had already started.
B: She had finished the presentation before the client called.
A: Had you ever flown before that trip?
B: No, I had not.',
    'Past Perfect = had + past participle.
It marks the earlier of two past events.
Typical markers: already, just, never, by the time, before, after.
Example: By the time we arrived, the film had started.
In fast speech had is often contracted, but write it in full in formal work.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000603',
    '10000000-0000-0000-0000-000000000006',
    'third-conditional',
    'Third Conditional',
    'Talk about an unreal past and its imaginary consequence.',
    3, true, 'b2',
    'Express regret and criticise past decisions politely.',
    'A: If I had checked the map, we would not have got lost.
B: If she had accepted the offer, she would have moved abroad.
A: What would you have done differently?
B: I would have negotiated the salary.',
    'Third Conditional = If + past perfect, would have + past participle.
It describes an unreal past and its imaginary result.
It is frequently used for regret, criticism and post-mortem analysis.
Example: If we had left earlier, we would have caught the train.
Might have and could have can replace would have to soften certainty.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000604',
    '10000000-0000-0000-0000-000000000006',
    'mixed-conditionals',
    'Mixed Conditionals',
    'Combine a past condition with a present result and vice versa.',
    4, true, 'b2',
    'Link past choices to present situations with precision.',
    'A: If I had studied medicine, I would be a doctor now.
B: If she were more organised, she would have finished the project last week.
A: If I spoke French, I would have applied for that job.',
    'Mixed conditionals combine two time frames.
Past condition with present result: If + past perfect, would + base verb.
Present condition with past result: If + past simple, would have + past participle.
Example: If I had taken that job, I would live in Berlin now.
The time reference is carried by the clause, not by the whole sentence.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000605',
    '10000000-0000-0000-0000-000000000006',
    'reported-speech-statements',
    'Reported Speech: statements',
    'Report what other people said with correct backshift.',
    5, true, 'b2',
    'Report statements accurately in professional contexts.',
    'A: She said she was working from home.
B: He told me he had already sent the invoice.
A: They said they would call us later.
B: She explained that the deadline had changed.',
    'Reported speech normally shifts tenses back one step.
present becomes past, past becomes past perfect, will becomes would, can becomes could.
Pronouns and time expressions also change: today becomes that day, tomorrow becomes the following day.
say does not take an indirect object; tell does: he told me, she said that.
Backshift is optional when the information is still true.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000606',
    '10000000-0000-0000-0000-000000000006',
    'reported-questions-commands',
    'Reported Questions and Commands',
    'Report questions and instructions with statement word order.',
    6, true, 'b2',
    'Report questions and instructions in meetings and emails.',
    'A: She asked me where I lived.
B: He asked if I could help him.
A: The manager told us to finish the report.
B: She asked whether we had received the file.',
    'Reported questions use statement word order and drop the auxiliary do.
Wh- questions keep the question word: She asked where I lived.
Yes/no questions use if or whether: He asked if I could help.
Reported commands use tell or ask + object + to + base verb.
Negative commands use not to: He told us not to be late.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000607',
    '10000000-0000-0000-0000-000000000006',
    'modals-in-the-past',
    'Modals in the Past',
    'Express deduction, possibility and criticism about past events.',
    7, true, 'b2',
    'Speculate about past events and give measured criticism.',
    'A: You should have told me earlier.
B: She must have forgotten the meeting.
A: They might have missed the flight.
B: He cannot have seen the message.',
    'Modal + have + past participle expresses past deduction or evaluation.
must have = strong certainty. might have / could have = possibility.
cannot have = strong negative deduction. should have = criticism or regret.
need not have = an action was done but was unnecessary.
Example: He must have left before the announcement.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000608',
    '10000000-0000-0000-0000-000000000006',
    'gerund-infinitive-meaning',
    'Gerund vs Infinitive: change of meaning',
    'Choose the form that carries the meaning you intend.',
    8, true, 'b2',
    'Avoid meaning errors with remember, stop, try and regret.',
    'A: I remember locking the door.
B: Please remember to lock the door.
A: He stopped smoking last year.
B: He stopped to smoke a cigarette.',
    'Some verbs change meaning depending on the form that follows.
remember doing = recall a past action; remember to do = not forget a task.
stop doing = quit an activity; stop to do = pause in order to do something.
try doing = experiment; try to do = make an effort.
regret doing = feel sorry about the past; regret to inform = formal bad news.
go on doing = continue; go on to do = move to the next stage.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000609',
    '10000000-0000-0000-0000-000000000006',
    'causative-form',
    'Causative Form',
    'Say that someone else does the work for you.',
    9, true, 'b2',
    'Describe services and delegated work naturally.',
    'A: I had my car repaired yesterday.
B: She is getting her hair cut tomorrow.
A: We need to get the documents translated.
B: He had his phone stolen on the train.',
    'Causative = have or get + object + past participle.
It means another person performs the service for you.
get is more informal than have.
Examples: I had the roof fixed. She got her passport renewed.
The same structure can describe an unfortunate event: He had his bike stolen.
Do not confuse it with the perfect tense: I have repaired my car means I did it myself.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000610',
    '10000000-0000-0000-0000-000000000006',
    'wish-if-only',
    'Wish and If only',
    'Express present, past and behavioural regrets.',
    10, true, 'b2',
    'Express regret and dissatisfaction with nuance.',
    'A: I wish I had more time to travel.
B: If only I had listened to your advice.
A: I wish you would stop interrupting me.
B: I wish I had studied harder at school.',
    'wish + past simple expresses a present regret.
wish + past perfect expresses a past regret.
wish + would criticises behaviour you want to change.
If only is stronger and more emotional than wish.
Examples: I wish I spoke better English. I wish I had accepted the offer.
After wish, were is preferred in formal register: I wish she were here.',
    null
  )
on conflict (id) do update
set module_id=excluded.module_id, slug=excluded.slug, title=excluded.title,
    description=excluded.description, position=excluded.position, published=excluded.published,
    cefr_level=excluded.cefr_level, can_do=excluded.can_do,
    input_content=excluded.input_content, structure_content=excluded.structure_content,
    explanation_pt=excluded.explanation_pt;

insert into public.exercises (id, lesson_id, type, title, instructions, difficulty, position, data, published)
values
  ('30000000-0000-0000-0000-000000000601','20000000-0000-0000-0000-000000000601','drag_drop','Build the sentence','Arrange the words to form the English sentence.',3,1,'{"prompt":"Eu estou trabalhando neste relatorio a manha toda.","answer":"I have been working on this report all morning","answerWords":["I","have","been","working","on","this","report","all","morning"],"wordBank":["been","I","morning","have","this","working","report","on","all","was"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000602','20000000-0000-0000-0000-000000000601','dictation','Dictation: duration','Listen and write exactly what you hear.',3,2,'{"prompt":"Listen and write exactly in English.","text":"How long have you been studying English?","translation":"Ha quanto tempo voce estuda ingles?"}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000603','20000000-0000-0000-0000-000000000601','pronunciation','Pronunciation: duration','Hold the button and say the sentence.',3,3,'{"phrase":"I have been studying English for six years.","translation":"Eu estudo ingles ha seis anos.","hint":"ai rev bin sta-di-ing ing-glish for siks iers"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000604','20000000-0000-0000-0000-000000000602','drag_drop','Build the sentence','Arrange the words to form the English sentence.',3,1,'{"prompt":"Quando eu cheguei, a reuniao ja tinha comecado.","answer":"When I arrived the meeting had already started","answerWords":["When","I","arrived","the","meeting","had","already","started"],"wordBank":["arrived","When","started","the","had","meeting","already","I","has"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000605','20000000-0000-0000-0000-000000000602','dictation','Dictation: sequence','Listen and write exactly what you hear.',3,2,'{"prompt":"Listen and write exactly in English.","text":"She had finished the presentation before the client called.","translation":"Ela tinha terminado a apresentacao antes de o cliente ligar."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000606','20000000-0000-0000-0000-000000000602','pronunciation','Pronunciation: by the time','Hold the button and say the sentence.',3,3,'{"phrase":"By the time we arrived, the film had started.","translation":"Quando nos chegamos, o filme ja tinha comecado.","hint":"bai de taim ui a-raivd de film had star-ted"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000607','20000000-0000-0000-0000-000000000603','drag_drop','Build the sentence','Arrange the words to form the English sentence.',4,1,'{"prompt":"Se eu tivesse checado o mapa, nos nao teriamos nos perdido.","answer":"If I had checked the map we would not have got lost","answerWords":["If","I","had","checked","the","map","we","would","not","have","got","lost"],"wordBank":["checked","If","map","had","the","I","would","we","lost","not","got","have","has"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000608','20000000-0000-0000-0000-000000000603','dictation','Dictation: unreal past','Listen and write exactly what you hear.',4,2,'{"prompt":"Listen and write exactly in English.","text":"If she had accepted the offer, she would have moved abroad.","translation":"Se ela tivesse aceitado a oferta, teria se mudado para o exterior."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000609','20000000-0000-0000-0000-000000000603','pronunciation','Pronunciation: regret','Hold the button and say the sentence.',4,3,'{"phrase":"If we had left earlier, we would have caught the train.","translation":"Se tivessemos saido mais cedo, teriamos pegado o trem.","hint":"if ui had left er-lier ui wud rev cot de trein"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000610','20000000-0000-0000-0000-000000000604','drag_drop','Build the sentence','Arrange the words to form the English sentence.',4,1,'{"prompt":"Se eu tivesse estudado medicina, eu seria medico agora.","answer":"If I had studied medicine I would be a doctor now","answerWords":["If","I","had","studied","medicine","I","would","be","a","doctor","now"],"wordBank":["studied","If","medicine","had","I","would","now","be","doctor","a","have"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000611','20000000-0000-0000-0000-000000000604','dictation','Dictation: mixed time','Listen and write exactly what you hear.',4,2,'{"prompt":"Listen and write exactly in English.","text":"If she were more organised, she would have finished the project.","translation":"Se ela fosse mais organizada, teria terminado o projeto."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000612','20000000-0000-0000-0000-000000000604','pronunciation','Pronunciation: mixed','Hold the button and say the sentence.',4,3,'{"phrase":"If I had taken that job, I would live in Berlin now.","translation":"Se eu tivesse aceitado aquele emprego, moraria em Berlim agora.","hint":"if ai had tei-ken dat job ai wud liv in ber-lin nau"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000613','20000000-0000-0000-0000-000000000605','drag_drop','Build the sentence','Arrange the words to form the English sentence.',3,1,'{"prompt":"Ela disse que estava trabalhando de casa.","answer":"She said she was working from home","answerWords":["She","said","she","was","working","from","home"],"wordBank":["said","She","home","was","she","from","working","is"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000614','20000000-0000-0000-0000-000000000605','dictation','Dictation: backshift','Listen and write exactly what you hear.',3,2,'{"prompt":"Listen and write exactly in English.","text":"He told me he had already sent the invoice.","translation":"Ele me disse que ja tinha enviado a fatura."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000615','20000000-0000-0000-0000-000000000605','pronunciation','Pronunciation: reporting','Hold the button and say the sentence.',3,3,'{"phrase":"They said they would call us later.","translation":"Eles disseram que nos ligariam mais tarde.","hint":"dei seid dei wud col as lei-ter"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000616','20000000-0000-0000-0000-000000000606','drag_drop','Build the sentence','Arrange the words to form the English sentence.',3,1,'{"prompt":"Ela me perguntou onde eu morava.","answer":"She asked me where I lived","answerWords":["She","asked","me","where","I","lived"],"wordBank":["asked","She","lived","me","I","where","did","live"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000617','20000000-0000-0000-0000-000000000606','dictation','Dictation: reported question','Listen and write exactly what you hear.',3,2,'{"prompt":"Listen and write exactly in English.","text":"He asked if I could help him.","translation":"Ele perguntou se eu poderia ajuda-lo."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000618','20000000-0000-0000-0000-000000000606','pronunciation','Pronunciation: command','Hold the button and say the sentence.',3,3,'{"phrase":"The manager told us to finish the report.","translation":"O gerente nos disse para terminar o relatorio.","hint":"de ma-na-djer told as tu fi-nish de ri-port"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000619','20000000-0000-0000-0000-000000000607','drag_drop','Build the sentence','Arrange the words to form the English sentence.',3,1,'{"prompt":"Voce deveria ter me contado antes.","answer":"You should have told me earlier","answerWords":["You","should","have","told","me","earlier"],"wordBank":["should","You","earlier","have","me","told","must","tell"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000620','20000000-0000-0000-0000-000000000607','dictation','Dictation: deduction','Listen and write exactly what you hear.',3,2,'{"prompt":"Listen and write exactly in English.","text":"She must have forgotten the meeting.","translation":"Ela deve ter esquecido a reuniao."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000621','20000000-0000-0000-0000-000000000607','pronunciation','Pronunciation: possibility','Hold the button and say the sentence.',3,3,'{"phrase":"They might have missed the flight.","translation":"Eles podem ter perdido o voo.","hint":"dei mait rev mist de flait"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000622','20000000-0000-0000-0000-000000000608','drag_drop','Build the sentence','Arrange the words to form the English sentence.',3,1,'{"prompt":"Eu me lembro de trancar a porta.","answer":"I remember locking the door","answerWords":["I","remember","locking","the","door"],"wordBank":["locking","I","door","remember","the","to","lock"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000623','20000000-0000-0000-0000-000000000608','dictation','Dictation: remember to','Listen and write exactly what you hear.',3,2,'{"prompt":"Listen and write exactly in English.","text":"Please remember to lock the door.","translation":"Por favor, lembre-se de trancar a porta."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000624','20000000-0000-0000-0000-000000000608','pronunciation','Pronunciation: stop doing','Hold the button and say the sentence.',3,3,'{"phrase":"He stopped smoking last year.","translation":"Ele parou de fumar no ano passado.","hint":"ri stopt smo-king last ier"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000625','20000000-0000-0000-0000-000000000609','drag_drop','Build the sentence','Arrange the words to form the English sentence.',3,1,'{"prompt":"Eu mandei consertar meu carro ontem.","answer":"I had my car repaired yesterday","answerWords":["I","had","my","car","repaired","yesterday"],"wordBank":["had","I","yesterday","car","repaired","my","have","repair"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000626','20000000-0000-0000-0000-000000000609','dictation','Dictation: causative','Listen and write exactly what you hear.',3,2,'{"prompt":"Listen and write exactly in English.","text":"She is getting her hair cut tomorrow.","translation":"Ela vai cortar o cabelo amanha."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000627','20000000-0000-0000-0000-000000000609','pronunciation','Pronunciation: service','Hold the button and say the sentence.',4,3,'{"phrase":"We need to get the documents translated.","translation":"Precisamos mandar traduzir os documentos.","hint":"ui nid tu get de do-kiu-ments trans-lei-ted"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000628','20000000-0000-0000-0000-000000000610','drag_drop','Build the sentence','Arrange the words to form the English sentence.',3,1,'{"prompt":"Eu queria ter mais tempo para viajar.","answer":"I wish I had more time to travel","answerWords":["I","wish","I","had","more","time","to","travel"],"wordBank":["wish","I","travel","had","more","to","time","have"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000629','20000000-0000-0000-0000-000000000610','dictation','Dictation: if only','Listen and write exactly what you hear.',4,2,'{"prompt":"Listen and write exactly in English.","text":"If only I had listened to your advice.","translation":"Se ao menos eu tivesse ouvido seu conselho."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000630','20000000-0000-0000-0000-000000000610','pronunciation','Pronunciation: past regret','Hold the button and say the sentence.',4,3,'{"phrase":"I wish I had studied harder.","translation":"Eu queria ter estudado mais.","hint":"ai uish ai had sta-did har-der"}'::jsonb,true)
on conflict (id) do update
set lesson_id=excluded.lesson_id, type=excluded.type, title=excluded.title,
    instructions=excluded.instructions, difficulty=excluded.difficulty,
    position=excluded.position, data=excluded.data, published=excluded.published;

commit;
