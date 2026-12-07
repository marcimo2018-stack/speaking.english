begin;

insert into public.modules (id, slug, title, description, track, position, published, cefr_level, can_do, estimated_hours)
values (
  '10000000-0000-0000-0000-000000000007',
  'c1-avancado-precisao',
  'C1 - Avancado e Precisao',
  'Future perfect, inversion, cleft sentences, subjunctive, participle clauses, hedging and corporate idioms.',
  'grammar', 7, true, 'c1',
  'Express ideas fluently and spontaneously with flexibility for social, academic and professional purposes.',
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
    '20000000-0000-0000-0000-000000000701',
    '10000000-0000-0000-0000-000000000007',
    'future-continuous',
    'Future Continuous',
    'Project an action in progress at a future moment.',
    1, true, 'c1',
    'Describe future arrangements and ask about plans politely.',
    'A: This time tomorrow I will be presenting to the board.
B: Do not call at eight, we will be having dinner.
A: Will you be using the car tonight?
B: No, feel free to take it.',
    'Future Continuous = will be + verb-ing.
It projects an action in progress at a future point, or an expected routine.
It is also a tactful way to ask about plans without sounding like a request:
Will you be passing the post office? (neutral) versus Will you pass the post office? (request).
Avoid the continuous with stative verbs.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000702',
    '10000000-0000-0000-0000-000000000007',
    'future-perfect-forms',
    'Future Perfect and Future Perfect Continuous',
    'Look back from a future point at completion or duration.',
    2, true, 'c1',
    'State deadlines and projected durations with precision.',
    'A: By Friday I will have finished the audit.
B: By 2030 they will have been operating here for twenty years.
A: Will you have read the report before the meeting?
B: Yes, I will have reviewed it twice.',
    'Future Perfect = will have + past participle: completion before a future point.
Future Perfect Continuous = will have been + verb-ing: duration up to a future point.
Typical markers: by, by the time, before, in three years, by then.
The continuous form foregrounds the process; the simple form foregrounds the result.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000703',
    '10000000-0000-0000-0000-000000000007',
    'inversion-emphasis',
    'Inversion for Emphasis',
    'Front a negative adverbial and invert the auxiliary.',
    3, true, 'c1',
    'Add formality and rhetorical emphasis to statements.',
    'A: Never have I seen such a detailed analysis.
B: Not only did she rewrite the proposal, but she also renegotiated the contract.
A: Rarely does a startup grow this fast.
B: Hardly had we launched when demand exploded.',
    'When a negative or restrictive adverbial opens the clause, the auxiliary precedes the subject.
Never have I..., Not only did she..., Rarely does..., Hardly had we..., Seldom do we...
Only after the audit did we understand the risk.
Inversion raises register and is common in reports, speeches and formal writing.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000704',
    '10000000-0000-0000-0000-000000000007',
    'cleft-sentences',
    'Cleft Sentences',
    'Restructure a sentence to control the focus of information.',
    4, true, 'c1',
    'Highlight the key element in presentations and negotiation.',
    'A: What I need is a clear deadline.
B: It was the finance team who found the error.
A: What surprised me was the speed of the response.
B: All I want is a straight answer.',
    'Cleft sentences split one idea into two clauses to spotlight one element.
What-clause cleft: What I need is a clear deadline.
It-cleft: It was the finance team who found the error.
All-cleft: All I want is a straight answer.
They are essential for emphasis, contrast and diplomatic correction.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000705',
    '10000000-0000-0000-0000-000000000007',
    'mandative-subjunctive',
    'Mandative Subjunctive',
    'Use the base form after verbs and adjectives of demand.',
    5, true, 'c1',
    'Make formal recommendations and requirements.',
    'A: I suggest that he be promoted.
B: The board insisted that the report be revised.
A: It is essential that every candidate submit a portfolio.
B: They requested that the clause be removed.',
    'The mandative subjunctive uses the bare base form, with no -s and no do support.
Triggers: suggest, insist, require, recommend, demand, propose; essential, vital, imperative, important.
Examples: that he be, that she submit, that they attend, that it not be delayed.
British English often prefers should + base verb; American English keeps the subjunctive.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000706',
    '10000000-0000-0000-0000-000000000007',
    'participle-clauses',
    'Participle Clauses',
    'Compress information into elegant, economical clauses.',
    6, true, 'c1',
    'Write concise academic and professional prose.',
    'A: Having reviewed the data, we changed the forecast.
B: Written in plain language, the policy is easier to follow.
A: Being under pressure, she delegated the task.
B: The results, obtained over three years, remain unpublished.',
    'Participle clauses reduce full clauses.
Present participle (-ing) for simultaneous action or cause.
Past participle for passive meaning.
Perfect participle (having + past participle) for anteriority.
The implied subject must match the main clause subject, otherwise the result is a dangling modifier.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000707',
    '10000000-0000-0000-0000-000000000007',
    'advanced-connectors',
    'Advanced Connectors',
    'Signal contrast, concession and consequence with precision.',
    7, true, 'c1',
    'Build cohesive arguments in writing and speech.',
    'A: The costs rose; nevertheless, margins improved.
B: Although the launch was delayed, demand remained strong.
A: We cut travel; consequently, the budget stabilised.
B: The plan is sound, albeit expensive.',
    'Contrast: nevertheless, nonetheless, whereas, albeit, even though.
Consequence: consequently, therefore, thus, hence, as a result.
Concession: despite, in spite of, granted that, admittedly.
Punctuation matters: nevertheless normally follows a semicolon or a full stop, not a comma alone.
albeit is followed by an adjective, adverb or phrase, not a full clause.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000708',
    '10000000-0000-0000-0000-000000000007',
    'hedging-academic-style',
    'Hedging and Academic Style',
    'Calibrate the strength of your claims.',
    8, true, 'c1',
    'Present claims cautiously and cite positions impersonally.',
    'A: The results suggest that the model may be overfitted.
B: It is widely believed that remote work improves retention.
A: This tends to occur in larger samples.
B: It has been argued that the effect is overstated.',
    'Hedging marks the limits of a claim: may, might, tend to, appear to, seem to, it is likely that, to some extent, arguably.
Reporting passives distance the writer: it is argued that, it has been suggested that, it is commonly assumed that.
Boosters such as undoubtedly and clearly should be reserved for well-supported claims.
Overclaiming damages credibility in academic and technical contexts.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000709',
    '10000000-0000-0000-0000-000000000007',
    'idioms-euphemism',
    'Corporate Idioms and Euphemism',
    'Use workplace idioms and soften difficult messages.',
    9, true, 'c1',
    'Operate naturally in professional and diplomatic conversation.',
    'A: We need to touch base before the launch.
B: The project is behind schedule, so we are cutting corners.
A: Let us park that idea and circle back next week.
B: There is still room for improvement in the reporting.',
    'Corporate idioms: touch base, circle back, move the needle, get buy-in, low-hanging fruit, park an issue, take it offline.
Euphemism softens bad news: we are letting people go, we are between strategies, the results were disappointing becomes the results were below expectations.
Register control means knowing when an idiom is welcome and when plain language is safer.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000710',
    '10000000-0000-0000-0000-000000000007',
    'phrasal-collocations',
    'Polysemous Phrasal Verbs and Collocations',
    'Handle multiple meanings and natural word partnerships.',
    10, true, 'c1',
    'Use precise, natural combinations in advanced discourse.',
    'A: The deal fell through at the last minute.
B: She brought up a serious concern.
A: We must carry out a review and draw up a plan.
B: They took on three consultants and put forward a new proposal.',
    'Polysemous phrasal verbs: bring up (raise a topic / raise a child), carry out (execute), draw up (draft), fall through (fail), take on (hire / accept), put forward (propose), make out (discern / claim).
Strong collocations: make a decision, take responsibility, reach a consensus, meet a deadline, raise an objection, pose a risk.
Collocation errors sound foreign even when grammar is perfect.',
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
  ('30000000-0000-0000-0000-000000000701','20000000-0000-0000-0000-000000000701','drag_drop','Build the sentence','Arrange the words to form the English sentence.',4,1,'{"prompt":"Amanha a esta hora eu estarei apresentando ao conselho.","answer":"This time tomorrow I will be presenting to the board","answerWords":["This","time","tomorrow","I","will","be","presenting","to","the","board"],"wordBank":["presenting","This","board","time","will","tomorrow","the","be","I","to","would"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000702','20000000-0000-0000-0000-000000000701','dictation','Dictation: future in progress','Listen and write exactly what you hear.',4,2,'{"prompt":"Listen and write exactly in English.","text":"Do not call at eight, we will be having dinner.","translation":"Nao ligue as oito, estaremos jantando."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000703','20000000-0000-0000-0000-000000000701','pronunciation','Pronunciation: polite enquiry','Hold the button and say the sentence.',4,3,'{"phrase":"Will you be using the car tonight?","translation":"Voce vai usar o carro hoje a noite?","hint":"uil iu bi iu-zing de car tu-nait"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000704','20000000-0000-0000-0000-000000000702','drag_drop','Build the sentence','Arrange the words to form the English sentence.',4,1,'{"prompt":"Ate sexta eu terei terminado a auditoria.","answer":"By Friday I will have finished the audit","answerWords":["By","Friday","I","will","have","finished","the","audit"],"wordBank":["finished","By","audit","Friday","have","I","the","will","had"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000705','20000000-0000-0000-0000-000000000702','dictation','Dictation: future perfect','Listen and write exactly what you hear.',4,2,'{"prompt":"Listen and write exactly in English.","text":"Will you have read the report before the meeting?","translation":"Voce tera lido o relatorio antes da reuniao?"}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000706','20000000-0000-0000-0000-000000000702','pronunciation','Pronunciation: duration ahead','Hold the button and say the sentence.',5,3,'{"phrase":"By 2030 they will have been operating here for twenty years.","translation":"Ate 2030 eles estarao operando aqui ha vinte anos.","hint":"bai tuen-ti trirti dei uil rev bin o-pe-rei-ting rir for tuen-ti iers"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000707','20000000-0000-0000-0000-000000000703','drag_drop','Build the sentence','Arrange the words to form the English sentence.',5,1,'{"prompt":"Nunca vi uma analise tao detalhada.","answer":"Never have I seen such a detailed analysis","answerWords":["Never","have","I","seen","such","a","detailed","analysis"],"wordBank":["have","Never","analysis","I","a","seen","detailed","such","did"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000708','20000000-0000-0000-0000-000000000703','dictation','Dictation: not only','Listen and write exactly what you hear.',5,2,'{"prompt":"Listen and write exactly in English.","text":"Not only did she rewrite the proposal, but she also renegotiated the contract.","translation":"Ela nao apenas reescreveu a proposta, mas tambem renegociou o contrato."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000709','20000000-0000-0000-0000-000000000703','pronunciation','Pronunciation: rarely','Hold the button and say the sentence.',5,3,'{"phrase":"Rarely does a startup grow this fast.","translation":"Raramente uma startup cresce tao rapido.","hint":"rer-li daz a start-ap grou dis fast"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000710','20000000-0000-0000-0000-000000000704','drag_drop','Build the sentence','Arrange the words to form the English sentence.',4,1,'{"prompt":"O que eu preciso e um prazo claro.","answer":"What I need is a clear deadline","answerWords":["What","I","need","is","a","clear","deadline"],"wordBank":["need","What","deadline","I","a","is","clear","that"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000711','20000000-0000-0000-0000-000000000704','dictation','Dictation: it-cleft','Listen and write exactly what you hear.',4,2,'{"prompt":"Listen and write exactly in English.","text":"It was the finance team who found the error.","translation":"Foi a equipe financeira que encontrou o erro."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000712','20000000-0000-0000-0000-000000000704','pronunciation','Pronunciation: what-cleft','Hold the button and say the sentence.',4,3,'{"phrase":"What surprised me was the speed of the response.","translation":"O que me surpreendeu foi a velocidade da resposta.","hint":"uót ser-praizd mi uaz de spid ov de ri-pons"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000713','20000000-0000-0000-0000-000000000705','drag_drop','Build the sentence','Arrange the words to form the English sentence.',5,1,'{"prompt":"Eu sugiro que ele seja promovido.","answer":"I suggest that he be promoted","answerWords":["I","suggest","that","he","be","promoted"],"wordBank":["suggest","I","promoted","that","be","he","is","was"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000714','20000000-0000-0000-0000-000000000705','dictation','Dictation: insist','Listen and write exactly what you hear.',5,2,'{"prompt":"Listen and write exactly in English.","text":"The board insisted that the report be revised.","translation":"O conselho insistiu que o relatorio fosse revisado."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000715','20000000-0000-0000-0000-000000000705','pronunciation','Pronunciation: essential','Hold the button and say the sentence.',5,3,'{"phrase":"It is essential that every candidate submit a portfolio.","translation":"E essencial que cada candidato envie um portfolio.","hint":"it is e-sen-chal dat ev-ri can-di-deit sab-mit a port-fo-li-ou"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000716','20000000-0000-0000-0000-000000000706','drag_drop','Build the sentence','Arrange the words to form the English sentence.',5,1,'{"prompt":"Tendo revisado os dados, mudamos a previsao.","answer":"Having reviewed the data we changed the forecast","answerWords":["Having","reviewed","the","data","we","changed","the","forecast"],"wordBank":["reviewed","Having","forecast","data","the","we","changed","Reviewing"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000717','20000000-0000-0000-0000-000000000706','dictation','Dictation: past participle','Listen and write exactly what you hear.',4,2,'{"prompt":"Listen and write exactly in English.","text":"Written in plain language, the policy is easier to follow.","translation":"Escrita em linguagem simples, a politica e mais facil de seguir."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000718','20000000-0000-0000-0000-000000000706','pronunciation','Pronunciation: cause','Hold the button and say the sentence.',5,3,'{"phrase":"Being under pressure, she delegated the task.","translation":"Estando sob pressao, ela delegou a tarefa.","hint":"bi-ing an-der pre-chur xi de-li-gei-ted de task"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000719','20000000-0000-0000-0000-000000000707','drag_drop','Build the sentence','Arrange the words to form the English sentence.',4,1,'{"prompt":"Os custos subiram, no entanto as margens melhoraram.","answer":"The costs rose nevertheless the margins improved","answerWords":["The","costs","rose","nevertheless","the","margins","improved"],"wordBank":["rose","The","improved","costs","the","nevertheless","margins","although"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000720','20000000-0000-0000-0000-000000000707','dictation','Dictation: concession','Listen and write exactly what you hear.',4,2,'{"prompt":"Listen and write exactly in English.","text":"Although the launch was delayed, demand remained strong.","translation":"Embora o lancamento tenha atrasado, a demanda permaneceu forte."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000721','20000000-0000-0000-0000-000000000707','pronunciation','Pronunciation: consequence','Hold the button and say the sentence.',5,3,'{"phrase":"We cut travel, consequently the budget stabilised.","translation":"Cortamos viagens, consequentemente o orcamento estabilizou.","hint":"ui cat tra-vel kon-se-kuent-li de ba-djet stei-bi-laizd"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000722','20000000-0000-0000-0000-000000000708','drag_drop','Build the sentence','Arrange the words to form the English sentence.',5,1,'{"prompt":"Os resultados sugerem que o modelo pode estar superajustado.","answer":"The results suggest that the model may be overfitted","answerWords":["The","results","suggest","that","the","model","may","be","overfitted"],"wordBank":["suggest","The","overfitted","results","the","that","may","model","be","must"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000723','20000000-0000-0000-0000-000000000708','dictation','Dictation: reporting passive','Listen and write exactly what you hear.',4,2,'{"prompt":"Listen and write exactly in English.","text":"It is widely believed that remote work improves retention.","translation":"Acredita-se amplamente que o trabalho remoto melhora a retencao."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000724','20000000-0000-0000-0000-000000000708','pronunciation','Pronunciation: hedging','Hold the button and say the sentence.',4,3,'{"phrase":"This tends to occur in larger samples.","translation":"Isso tende a ocorrer em amostras maiores.","hint":"dis tendz tu o-cur in lar-djer sam-pels"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000725','20000000-0000-0000-0000-000000000709','drag_drop','Build the sentence','Arrange the words to form the English sentence.',4,1,'{"prompt":"Precisamos nos falar antes do lancamento.","answer":"We need to touch base before the launch","answerWords":["We","need","to","touch","base","before","the","launch"],"wordBank":["touch","We","launch","need","base","to","the","before","touching"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000726','20000000-0000-0000-0000-000000000709','dictation','Dictation: behind schedule','Listen and write exactly what you hear.',4,2,'{"prompt":"Listen and write exactly in English.","text":"The project is behind schedule.","translation":"O projeto esta atrasado."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000727','20000000-0000-0000-0000-000000000709','pronunciation','Pronunciation: parking an idea','Hold the button and say the sentence.',5,3,'{"phrase":"Let us park that idea and circle back next week.","translation":"Vamos deixar essa ideia de lado e retomar na semana que vem.","hint":"let as park dat ai-di-a end ser-kel bak nekst uik"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000728','20000000-0000-0000-0000-000000000710','drag_drop','Build the sentence','Arrange the words to form the English sentence.',4,1,'{"prompt":"O acordo fracassou no ultimo minuto.","answer":"The deal fell through at the last minute","answerWords":["The","deal","fell","through","at","the","last","minute"],"wordBank":["fell","The","minute","deal","at","through","the","last","fall"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000729','20000000-0000-0000-0000-000000000710','dictation','Dictation: bring up','Listen and write exactly what you hear.',4,2,'{"prompt":"Listen and write exactly in English.","text":"She brought up a serious concern.","translation":"Ela levantou uma preocupacao seria."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000730','20000000-0000-0000-0000-000000000710','pronunciation','Pronunciation: carry out','Hold the button and say the sentence.',5,3,'{"phrase":"We must carry out a review and draw up a plan.","translation":"Precisamos realizar uma revisao e elaborar um plano.","hint":"ui mast ke-ri aut a ri-viu end dro ap a plan"}'::jsonb,true)
on conflict (id) do update
set lesson_id=excluded.lesson_id, type=excluded.type, title=excluded.title,
    instructions=excluded.instructions, difficulty=excluded.difficulty,
    position=excluded.position, data=excluded.data, published=excluded.published;

commit;
