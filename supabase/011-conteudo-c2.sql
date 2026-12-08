begin;

insert into public.modules (id, slug, title, description, track, position, published, cefr_level, can_do, estimated_hours)
values (
  '10000000-0000-0000-0000-000000000008',
  'c2-maestria-retorica',
  'C2 - Maestria e Retorica',
  'Lexical precision, high-register markers, fronting, formulaic subjunctive, ellipsis, nominalisation, modal nuance, idiom, irony and rhetorical synthesis.',
  'grammar', 8, true, 'c2',
  'Understand virtually everything and express ideas spontaneously with precise semantic control.',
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
    '20000000-0000-0000-0000-000000000801',
    '10000000-0000-0000-0000-000000000008',
    'lexical-precision',
    'Lexical Precision',
    'Distinguish near-synonyms that change the argument.',
    1, true, 'c2',
    'Choose the exact word that carries the intended claim.',
    'A: The report implies a causal link, but the data only support correlation.
B: I infer from your tone that you are unconvinced.
A: She is disinterested in the outcome, which makes her a fair arbiter.
B: He is uninterested in the details, not impartial.',
    'At C2 the difference between near-synonyms carries argumentative weight.
imply versus infer; disinterested versus uninterested; fewer versus less; comprise versus constitute; effective versus efficacious.
Precision is not decoration: it prevents misreading in legal, academic and technical contexts.
When a distinction matters to the claim, make it explicit rather than trusting the reader to infer it.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000802',
    '10000000-0000-0000-0000-000000000008',
    'high-register-markers',
    'High-Register Discourse Markers',
    'Use notwithstanding, albeit, therein and hereby correctly.',
    2, true, 'c2',
    'Organise complex argument with formal cohesive markers.',
    'A: Notwithstanding the objections, the motion was carried.
B: The results are promising, albeit preliminary.
A: Therein lies the difficulty.
B: The parties hereby agree to the following terms.',
    'High-register markers organise complex argument: notwithstanding, albeit, therein, hereby, henceforth, insofar as, inasmuch as, vis-a-vis.
They are formulaic and often fixed; misuse sounds pretentious rather than proficient.
albeit takes an adjective, adverb or phrase, not a full clause.
notwithstanding can precede a noun phrase or follow it.
Choose them only when the register genuinely demands it.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000803',
    '10000000-0000-0000-0000-000000000008',
    'advanced-fronting',
    'Advanced Fronting and Inversion',
    'Front elements for thematic emphasis beyond negative adverbials.',
    3, true, 'c2',
    'Craft emphasis through controlled clause structure.',
    'A: So rare is this condition that few clinicians recognise it.
B: Such was the demand that the server collapsed.
A: Down came the rain.
B: More significant still is the absence of controls.',
    'Fronting moves an element to clause-initial position for thematic emphasis.
So + adjective + auxiliary + subject: So rare is this condition.
Such + be + noun + that: Such was the demand.
Directional adverbs can invert with intransitive verbs: Down came the rain.
Comparative fronting: More significant still is the absence of controls.
These structures signal crafted prose and should be used sparingly.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000804',
    '10000000-0000-0000-0000-000000000008',
    'formulaic-subjunctive',
    'Formulaic Subjunctive',
    'Use frozen expressions that preserve older grammar.',
    4, true, 'c2',
    'Deploy concession, distancing and resolve with fixed formulas.',
    'A: Be that as it may, we must proceed.
B: Far be it from me to question your judgement.
A: Suffice it to say the outcome was avoidable.
B: Come what may, the deadline stands.',
    'Formulaic subjunctives are frozen expressions: Be that as it may, Far be it from me, Suffice it to say, Come what may, So be it, Heaven forbid.
They preserve an older grammar and function as discourse moves: concession, distancing, summarising, resolve.
They are not productive patterns; learn them as whole units.
Overuse makes writing sound archaic rather than authoritative.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000805',
    '10000000-0000-0000-0000-000000000008',
    'ellipsis-substitution',
    'Ellipsis and Substitution',
    'Avoid repetition while keeping cohesion recoverable.',
    5, true, 'c2',
    'Write economically without creating ambiguity.',
    'A: I would have objected, but I did not have the floor.
B: Neither did she.
A: Had I known, I would have acted sooner.
B: So would I.',
    'Ellipsis and substitution avoid repetition while keeping cohesion: So do I, Neither did she, I would if I could, the former and the latter, do so, one and ones.
In formal prose, ellipsis must remain recoverable; ambiguity is a defect, not economy.
When two readings are possible, restore the full clause.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000806',
    '10000000-0000-0000-0000-000000000008',
    'nominalisation-density',
    'Nominalisation and Density',
    'Pack processes into nouns and control the cost.',
    6, true, 'c2',
    'Increase textual density while keeping agency visible.',
    'A: The implementation of the policy led to a reduction in costs.
B: There was a marked deterioration in the quality of the evidence.
A: The committee recommended the suspension of the programme.',
    'Nominalisation packs processes into nouns: implement becomes implementation, reduce becomes reduction, deteriorate becomes deterioration.
It raises density and formality, but overuse produces bureaucratic opacity.
Prefer verbs when agency and responsibility matter: The committee suspended the programme is clearer than The suspension of the programme was recommended.
Use nominalisation to summarise, not to hide who acted.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000807',
    '10000000-0000-0000-0000-000000000008',
    'modal-nuance',
    'Modal Nuance',
    'Distinguish unnecessary action from absent obligation.',
    7, true, 'c2',
    'Signal obligation, permission and epistemic force precisely.',
    'A: You need not have rewritten the whole section.
B: I did not need to rewrite it, but I chose to.
A: She dare not challenge the chair.
B: You shall have the report by noon.',
    'Modal nuance distinguishes obligation, permission and epistemic force.
need not have done = it was done but unnecessary.
did not need to do = it was unnecessary and possibly not done.
dare and need can behave as modals or lexical verbs.
shall in formal promises signals commitment, not simple futurity.
Compare: He must have left (deduction) versus He had to leave (obligation).',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000808',
    '10000000-0000-0000-0000-000000000008',
    'idiom-allusion',
    'Idiom, Proverb and Allusion',
    'Compress shared cultural knowledge without excluding the reader.',
    8, true, 'c2',
    'Use cultural references deliberately and appropriately.',
    'A: The proposal was a Trojan horse for budget cuts.
B: They crossed the Rubicon when they signed.
A: It is a case of the pot calling the kettle black.
B: Still, a stitch in time saves nine.',
    'Idioms and allusions compress shared cultural knowledge: Trojan horse, crossing the Rubicon, the pot calling the kettle black, a stitch in time saves nine.
Use them sparingly and only with an audience that shares the reference; otherwise they exclude rather than persuade.
In international contexts, prefer transparent language to insider allusion.
A misfired allusion damages credibility more than plain wording.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000809',
    '10000000-0000-0000-0000-000000000008',
    'register-irony',
    'Register Shifting and Understatement',
    'Manage face and criticism through controlled understatement.',
    9, true, 'c2',
    'Criticise diplomatically and read implied evaluation.',
    'A: The results were, to put it mildly, underwhelming.
B: That is one way of describing a complete failure.
A: I am not entirely convinced by the methodology.
B: With the greatest respect, the sample is inadequate.',
    'Register shifting and understatement manage face and criticism.
British-style understatement (to put it mildly, not entirely, somewhat) can carry sharp criticism beneath politeness.
Irony depends on shared context and prosody; in writing it risks misreading, so mark it with framing.
Read the gap between literal wording and intended force; that gap is the message.',
    null
  ),
  (
    '20000000-0000-0000-0000-000000000810',
    '10000000-0000-0000-0000-000000000008',
    'rhetorical-synthesis',
    'Rhetorical Synthesis',
    'Combine anaphora, antithesis and concessive framing.',
    10, true, 'c2',
    'Build persuasive, controlled argument at the highest level.',
    'A: We asked for evidence; we received assertion. We asked for method; we received opinion.
B: The question is not whether we can, but whether we should.
A: Granted the costs, the benefit remains decisive.',
    'Rhetorical synthesis combines anaphora, antithesis and concessive framing.
Parallel structure builds rhythm; antithesis sharpens contrast; concessive framing (Granted X, Y remains) concedes ground while holding the claim.
At C2 the goal is not ornament but controlled persuasion.
Every device must serve the argument; decoration without purpose weakens it.',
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
  ('30000000-0000-0000-0000-000000000801','20000000-0000-0000-0000-000000000801','drag_drop','Build the sentence','Arrange the words to form the English sentence.',5,1,'{"prompt":"O relatorio implica um vinculo causal.","answer":"The report implies a causal link","answerWords":["The","report","implies","a","causal","link"],"wordBank":["implies","The","link","report","a","causal","infers","cause"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000802','20000000-0000-0000-0000-000000000801','dictation','Dictation: infer','Listen and write exactly what you hear.',5,2,'{"prompt":"Listen and write exactly in English.","text":"I infer from your tone that you are unconvinced.","translation":"Eu infiro pelo seu tom que voce nao esta convencido."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000803','20000000-0000-0000-0000-000000000801','pronunciation','Pronunciation: disinterested','Hold the button and say the sentence.',5,3,'{"phrase":"She is disinterested in the outcome.","translation":"Ela e imparcial em relacao ao resultado.","hint":"xi is dis-in-te-res-ted in di aut-cam"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000804','20000000-0000-0000-0000-000000000802','drag_drop','Build the sentence','Arrange the words to form the English sentence.',5,1,'{"prompt":"Apesar das objecoes, a mocao foi aprovada.","answer":"Notwithstanding the objections the motion was carried","answerWords":["Notwithstanding","the","objections","the","motion","was","carried"],"wordBank":["objections","Notwithstanding","carried","the","was","motion","Although","carrying"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000805','20000000-0000-0000-0000-000000000802','dictation','Dictation: albeit','Listen and write exactly what you hear.',5,2,'{"prompt":"Listen and write exactly in English.","text":"The results are promising, albeit preliminary.","translation":"Os resultados sao promissores, embora preliminares."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000806','20000000-0000-0000-0000-000000000802','pronunciation','Pronunciation: therein','Hold the button and say the sentence.',5,3,'{"phrase":"Therein lies the difficulty.","translation":"Ai reside a dificuldade.","hint":"der-in laiz de di-fi-cal-ti"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000807','20000000-0000-0000-0000-000000000803','drag_drop','Build the sentence','Arrange the words to form the English sentence.',5,1,'{"prompt":"Tao rara e essa condicao que poucos clinicos a reconhecem.","answer":"So rare is this condition that few clinicians recognise it","answerWords":["So","rare","is","this","condition","that","few","clinicians","recognise","it"],"wordBank":["rare","So","recognise","this","is","condition","few","that","clinicians","it","are"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000808','20000000-0000-0000-0000-000000000803','dictation','Dictation: such was','Listen and write exactly what you hear.',5,2,'{"prompt":"Listen and write exactly in English.","text":"Such was the demand that the server collapsed.","translation":"Tanta foi a demanda que o servidor colapsou."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000809','20000000-0000-0000-0000-000000000803','pronunciation','Pronunciation: fronting','Hold the button and say the sentence.',5,3,'{"phrase":"More significant still is the absence of controls.","translation":"Mais significativa ainda e a ausencia de controles.","hint":"mor sig-ni-fi-cant stil is di ab-sens ov con-trols"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000810','20000000-0000-0000-0000-000000000804','drag_drop','Build the sentence','Arrange the words to form the English sentence.',5,1,'{"prompt":"Seja como for, devemos prosseguir.","answer":"Be that as it may we must proceed","answerWords":["Be","that","as","it","may","we","must","proceed"],"wordBank":["that","Be","proceed","as","may","it","we","must","Being"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000811','20000000-0000-0000-0000-000000000804','dictation','Dictation: far be it','Listen and write exactly what you hear.',5,2,'{"prompt":"Listen and write exactly in English.","text":"Far be it from me to question your judgement.","translation":"Longe de mim questionar seu julgamento."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000812','20000000-0000-0000-0000-000000000804','pronunciation','Pronunciation: suffice','Hold the button and say the sentence.',5,3,'{"phrase":"Suffice it to say the outcome was avoidable.","translation":"Basta dizer que o resultado era evitavel.","hint":"sa-fais it tu sei di aut-cam uaz a-voi-da-bel"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000813','20000000-0000-0000-0000-000000000805','drag_drop','Build the sentence','Arrange the words to form the English sentence.',4,1,'{"prompt":"Nem ela.","answer":"Neither did she","answerWords":["Neither","did","she"],"wordBank":["did","Neither","she","So","was","he"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000814','20000000-0000-0000-0000-000000000805','dictation','Dictation: ellipsis','Listen and write exactly what you hear.',5,2,'{"prompt":"Listen and write exactly in English.","text":"I would have objected, but I did not have the floor.","translation":"Eu teria objetado, mas nao tinha a palavra."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000815','20000000-0000-0000-0000-000000000805','pronunciation','Pronunciation: inverted condition','Hold the button and say the sentence.',5,3,'{"phrase":"Had I known, I would have acted sooner.","translation":"Se eu soubesse, teria agido antes.","hint":"had ai noun ai wud rev ac-ted su-ner"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000816','20000000-0000-0000-0000-000000000806','drag_drop','Build the sentence','Arrange the words to form the English sentence.',5,1,'{"prompt":"A implementacao da politica levou a uma reducao de custos.","answer":"The implementation of the policy led to a reduction in costs","answerWords":["The","implementation","of","the","policy","led","to","a","reduction","in","costs"],"wordBank":["implementation","The","costs","of","policy","the","led","reduction","to","a","in","lead"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000817','20000000-0000-0000-0000-000000000806','dictation','Dictation: deterioration','Listen and write exactly what you hear.',5,2,'{"prompt":"Listen and write exactly in English.","text":"There was a marked deterioration in the quality of the evidence.","translation":"Houve uma deterioracao acentuada na qualidade das evidencias."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000818','20000000-0000-0000-0000-000000000806','pronunciation','Pronunciation: nominalisation','Hold the button and say the sentence.',5,3,'{"phrase":"The committee recommended the suspension of the programme.","translation":"O comite recomendou a suspensao do programa.","hint":"de co-mi-ti re-co-men-ded de sas-pen-chun ov de pro-gram"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000819','20000000-0000-0000-0000-000000000807','drag_drop','Build the sentence','Arrange the words to form the English sentence.',5,1,'{"prompt":"Voce nao precisava ter reescrito a secao inteira.","answer":"You need not have rewritten the whole section","answerWords":["You","need","not","have","rewritten","the","whole","section"],"wordBank":["need","You","section","not","have","the","rewritten","whole","needed"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000820','20000000-0000-0000-0000-000000000807','dictation','Dictation: dare','Listen and write exactly what you hear.',5,2,'{"prompt":"Listen and write exactly in English.","text":"She dare not challenge the chair.","translation":"Ela nao ousa desafiar a presidencia."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000821','20000000-0000-0000-0000-000000000807','pronunciation','Pronunciation: shall','Hold the button and say the sentence.',5,3,'{"phrase":"You shall have the report by noon.","translation":"Voce tera o relatorio ate o meio-dia.","hint":"iu chal rev de ri-port bai nun"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000822','20000000-0000-0000-0000-000000000808','drag_drop','Build the sentence','Arrange the words to form the English sentence.',5,1,'{"prompt":"A proposta era um cavalo de Troia para cortes orcamentarios.","answer":"The proposal was a Trojan horse for budget cuts","answerWords":["The","proposal","was","a","Trojan","horse","for","budget","cuts"],"wordBank":["Trojan","The","cuts","proposal","a","was","horse","budget","for","cutting"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000823','20000000-0000-0000-0000-000000000808','dictation','Dictation: Rubicon','Listen and write exactly what you hear.',5,2,'{"prompt":"Listen and write exactly in English.","text":"They crossed the Rubicon when they signed.","translation":"Eles cruzaram o Rubicao quando assinaram."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000824','20000000-0000-0000-0000-000000000808','pronunciation','Pronunciation: proverb','Hold the button and say the sentence.',5,3,'{"phrase":"A stitch in time saves nine.","translation":"Um ponto a tempo evita nove.","hint":"a stich in taim seivz nain"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000825','20000000-0000-0000-0000-000000000809','drag_drop','Build the sentence','Arrange the words to form the English sentence.',5,1,'{"prompt":"Os resultados foram, para dizer o minimo, decepcionantes.","answer":"The results were to put it mildly underwhelming","answerWords":["The","results","were","to","put","it","mildly","underwhelming"],"wordBank":["were","The","underwhelming","results","to","it","put","mildly","was"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000826','20000000-0000-0000-0000-000000000809','dictation','Dictation: understatement','Listen and write exactly what you hear.',5,2,'{"prompt":"Listen and write exactly in English.","text":"I am not entirely convinced by the methodology.","translation":"Nao estou inteiramente convencido pela metodologia."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000827','20000000-0000-0000-0000-000000000809','pronunciation','Pronunciation: diplomatic criticism','Hold the button and say the sentence.',5,3,'{"phrase":"With the greatest respect, the sample is inadequate.","translation":"Com todo o respeito, a amostra e inadequada.","hint":"uid de grei-test ri-spekt de sam-pel is in-a-de-kueit"}'::jsonb,true),

  ('30000000-0000-0000-0000-000000000828','20000000-0000-0000-0000-000000000810','drag_drop','Build the sentence','Arrange the words to form the English sentence.',5,1,'{"prompt":"A questao nao e se podemos, mas se devemos.","answer":"The question is not whether we can but whether we should","answerWords":["The","question","is","not","whether","we","can","but","whether","we","should"],"wordBank":["whether","The","should","question","not","is","we","can","but","could"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000829','20000000-0000-0000-0000-000000000810','dictation','Dictation: concessive framing','Listen and write exactly what you hear.',5,2,'{"prompt":"Listen and write exactly in English.","text":"Granted the costs, the benefit remains decisive.","translation":"Mesmo com os custos, o beneficio continua decisivo."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000830','20000000-0000-0000-0000-000000000810','pronunciation','Pronunciation: anaphora','Hold the button and say the sentence.',5,3,'{"phrase":"We asked for evidence; we received assertion.","translation":"Pedimos evidencia; recebemos afirmacao.","hint":"ui askt for e-vi-dens ui ri-sivd a-ser-chun"}'::jsonb,true)
on conflict (id) do update
set lesson_id=excluded.lesson_id, type=excluded.type, title=excluded.title,
    instructions=excluded.instructions, difficulty=excluded.difficulty,
    position=excluded.position, data=excluded.data, published=excluded.published;

commit;
