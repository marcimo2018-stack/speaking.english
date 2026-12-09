begin;

update public.lessons set teach_content = $aula${
  "objetivo": "The student will choose between Simple Past and Present Perfect using time references. The student will identify finished time and unfinished time. The student will make sentences that show when an action happened.",
  "situacao": "Rafael wants to tell his English teacher about his weekend. He says that he went to a concert on Saturday. He also says that he has already bought tickets for the next show. The teacher asks if he has seen this band before. Rafael answers that he saw them in 2019.",
  "regra": "Simple Past describes an action in a finished time. Present Perfect connects a past action to now or to an unfinished time. Use Simple Past with yesterday, last week, in 2020, and ago. Use Present Perfect with today, this week, this month, already, yet, and ever. In Portuguese, the idea of finished time often appears with words like ontem, semana passada, and em 2020. In English, the verb form changes even when the Portuguese translation looks similar. Therefore, choose Simple Past when the time is closed. Choose Present Perfect when the time is open or the result matters now.",
  "formula": "Simple Past uses subject plus past verb form, and the time can be specific. Present Perfect uses subject plus have or has plus past participle, and the time is unfinished or result based.",
  "passos": [
    {
      "titulo": "Choose the form. You must decide between Simple Past and Present Perfect.",
      "texto": "Decide if the time is finished or unfinished. If the time is finished, choose Simple Past. If the time is unfinished or connected to now, choose Present Perfect."
    },
    {
      "titulo": "Make affirmative sentences. You will use the correct past form or present perfect form.",
      "texto": "For Simple Past, use the past form, as in I visited my family yesterday, which means Eu visitei minha familia ontem. For Present Perfect, use have or has, as in I have visited my family this year, which means Eu visitei minha familia este ano. The first action is finished, and the second action is connected to an unfinished time."
    },
    {
      "titulo": "Make negative sentences. You will use did not or have not with the right verb form.",
      "texto": "For Simple Past negative, use did not plus the base verb, as in I did not visit my family last week, which means Eu nao visitei minha familia na semana passada. For Present Perfect negative, use have not or has not plus the past participle, as in I have not visited my family this month, which means Eu nao visitei minha familia este mes. The first negative refers to a closed period, and the second refers to an open period."
    },
    {
      "titulo": "Make questions. You will use did or have or has at the beginning.",
      "texto": "For Simple Past questions, use did plus subject plus base verb, as in Did you visit your family yesterday, which means Voce visitou sua familia ontem? For Present Perfect questions, use have or has plus subject plus past participle, as in Have you visited your family this week, which means Voce visitou sua familia esta semana? The question order changes, but the time reference tells you which form to use."
    },
    {
      "titulo": "Give short answers. You will repeat the auxiliary from the question.",
      "texto": "Short answers repeat the auxiliary or did, as in Yes, I did, which means Sim, eu visitei, or No, I did not, which means Nao, eu nao visitei. Short answers also repeat have or has, as in Yes, I have, which means Sim, eu ja visitei, or No, I have not, which means Nao, eu ainda nao visitei. Use the same auxiliary from the question to keep the answer natural."
    }
  ],
  "tabela": {
    "colunas": [
      "This column shows the time reference. It tells if the time is finished or unfinished.",
      "This column gives the correct tense. It includes an example and a Portuguese translation."
    ],
    "linhas": [
      [
        "Finished time uses yesterday, last week, or a year that is over. It tells us the action is complete.",
        "Simple Past is correct here, as in I visited my family yesterday, which means Eu visitei minha familia ontem. The verb visited shows a closed time."
      ],
      [
        "Unfinished time uses today, this week, or this month. It leaves the time open for more actions.",
        "Present Perfect is correct here, as in I have visited my family today, which means Eu visitei minha familia hoje. The action connects to the present time."
      ],
      [
        "Ago always points to a finished moment in the past. It cannot connect the action to now.",
        "Use Simple Past, as in She called her friend two hours ago, which means Ela ligou para a amiga dela ha duas horas. The verb called marks the past event."
      ],
      [
        "Ever and never describe life experience up to now. They use an unfinished time frame.",
        "Use Present Perfect, as in Have you ever tried sushi, which means Voce ja tentou sushi? The question asks about experience until now."
      ],
      [
        "Already and yet describe actions in an open period. Already shows completion before now, and yet asks for completion.",
        "Use Present Perfect, as in I have already finished the lesson, which means Eu ja terminei a aula. The result is relevant now."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "Use Simple Past for a finished time. I visited Paris in 2019. That year is over.",
      "pt": "Use Simple Past para tempo terminado. Eu visitei Paris em 2019. Aquele ano ja passou."
    },
    {
      "en": "Use Present Perfect for unfinished time. I have visited Paris twice. My life is still open for more trips.",
      "pt": "Use Present Perfect para tempo que continua aberto. Eu visitei Paris duas vezes. Minha vida ainda esta aberta para mais viagens."
    },
    {
      "en": "Use Simple Past with yesterday. She called me yesterday. The day ended.",
      "pt": "Use Simple Past com ontem. Ela me ligou ontem. O dia terminou."
    },
    {
      "en": "Use Present Perfect with today. She has called me today. Today is not finished.",
      "pt": "Use Present Perfect com hoje. Ela me ligou hoje. Hoje ainda nao terminou."
    },
    {
      "en": "Use Simple Past with last week. They finished the project last week. Last week is over.",
      "pt": "Use Simple Past com semana passada. Eles terminaram o projeto na semana passada. A semana passada acabou."
    },
    {
      "en": "Use Present Perfect with this week. They have finished two tasks this week. This week is still open.",
      "pt": "Use Present Perfect com esta semana. Eles terminaram duas tarefas esta semana. Esta semana ainda esta aberta."
    },
    {
      "en": "Use Simple Past with ago. He arrived ten minutes ago. Those ten minutes are finished.",
      "pt": "Use Simple Past com atras. Ele chegou dez minutos atras. Aqueles dez minutos acabaram."
    },
    {
      "en": "Use Present Perfect with since. He has worked here since 2020. The period started in 2020 and continues.",
      "pt": "Use Present Perfect com desde. Ele trabalha aqui desde 2020. O periodo comecou em 2020 e continua."
    },
    {
      "en": "Use Present Perfect with for. She has studied English for three years. The three years connect to now.",
      "pt": "Use Present Perfect com por. Ela estuda ingles por tres anos. Os tres anos se conectam ao agora."
    },
    {
      "en": "Use Simple Past for a specific question. Did you see that movie last night? Last night is finished.",
      "pt": "Use Simple Past para pergunta especifica. Voce viu aquele filme ontem a noite? A noite passada terminou."
    },
    {
      "en": "Use Present Perfect for life experience. Have you seen that movie? The time of your life is not finished.",
      "pt": "Use Present Perfect para experiencia de vida. Voce ja viu aquele filme? O tempo da sua vida nao terminou."
    },
    {
      "en": "Use Simple Past for a completed action in the past. I lost my keys on Monday. I found them on Tuesday.",
      "pt": "Use Simple Past para acao concluida no passado. Eu perdi minhas chaves na segunda feira. Eu as encontrei na terca feira."
    },
    {
      "en": "Use Present Perfect for a recent action with present result. I have lost my keys. I cannot open the door now.",
      "pt": "Use Present Perfect para acao recente com resultado presente. Eu perdi minhas chaves. Eu nao consigo abrir a porta agora."
    },
    {
      "en": "Use Simple Past when the time reference is clear and finished. We met our boss last year. The meeting is in the past.",
      "pt": "Use Simple Past quando a referencia de tempo e clara e terminada. Nos encontramos com nosso chefe no ano passado. A reuniao esta no passado."
    }
  ],
  "diaadia": [
    {
      "contexto": "You write a status report. You mention finished tasks and recent results.",
      "en": "I completed the report yesterday. I have already updated the dashboard. The dashboard is ready now.",
      "pt": "Eu completei o relatorio ontem. Eu ja atualizei o painel. O painel esta pronto agora."
    },
    {
      "contexto": "You talk about a trip. You describe past places and open experiences.",
      "en": "I visited Rome last June. I have not visited Venice yet. My trip is still open for new cities.",
      "pt": "Eu visitei Roma em junho passado. Eu ainda nao visitei Veneza. Minha viagem ainda esta aberta para novas cidades."
    },
    {
      "contexto": "You answer a message. You ask if someone saw a file.",
      "en": "Did you open the file? I sent it one hour ago. I have not received your reply yet.",
      "pt": "Voce abriu o arquivo? Eu enviei ele uma hora atras. Eu ainda nao recebi sua resposta."
    },
    {
      "contexto": "You speak in a meeting. You report past actions and current results.",
      "en": "We launched the product last month. We have received many comments since then. The feedback is still important.",
      "pt": "Nos lancamos o produto no mes passado. Nos recebemos muitos comentarios desde entao. O feedback ainda e importante."
    },
    {
      "contexto": "You shop online. You compare past purchases and recent ones.",
      "en": "I bought shoes last week. I have bought a bag this month. I still need to choose a jacket.",
      "pt": "Eu comprei sapatos na semana passada. Eu comprei uma bolsa este mes. Eu ainda preciso escolher um casaco."
    },
    {
      "contexto": "You talk to a doctor. You describe past symptoms and current status.",
      "en": "I had a fever on Monday. I have taken medicine since Tuesday. I feel better now.",
      "pt": "Eu tive febre na segunda feira. Eu tomei remedio desde terca feira. Eu estou melhor agora."
    },
    {
      "contexto": "You study for a test. You discuss past homework and recent progress.",
      "en": "I did the homework last night. I have studied five chapters this week. I am ready for the test now.",
      "pt": "Eu fiz a tarefa ontem a noite. Eu estudei cinco capitulos esta semana. Eu estou pronto para a prova agora."
    }
  ],
  "vocabulario": [
    {
      "en": "yesterday",
      "pt": "ontem",
      "exemplo": "I finished the report yesterday. Eu terminei o relatorio ontem."
    },
    {
      "en": "last week",
      "pt": "semana passada",
      "exemplo": "We visited the museum last week. Nos visitamos o museu na semana passada."
    },
    {
      "en": "ago",
      "pt": "atras",
      "exemplo": "He arrived ten minutes ago. Ele chegou dez minutos atras."
    },
    {
      "en": "in 2020",
      "pt": "em 2020",
      "exemplo": "She started the course in 2020. Ela comecou o curso em 2020."
    },
    {
      "en": "today",
      "pt": "hoje",
      "exemplo": "I have sent two emails today. Eu enviei dois emails hoje."
    },
    {
      "en": "this week",
      "pt": "esta semana",
      "exemplo": "She has practiced her English this week. Ela praticou seu ingles esta semana."
    },
    {
      "en": "since",
      "pt": "desde",
      "exemplo": "I have lived here since 2018. Eu moro aqui desde 2018."
    },
    {
      "en": "for",
      "pt": "por",
      "exemplo": "He has worked for five years. Ele trabalha por cinco anos."
    },
    {
      "en": "already",
      "pt": "ja",
      "exemplo": "I have already finished my homework. Eu ja terminei minha tarefa."
    },
    {
      "en": "yet",
      "pt": "ainda",
      "exemplo": "She has not called yet. Ela ainda nao ligou."
    },
    {
      "en": "ever",
      "pt": "alguma vez",
      "exemplo": "Have you ever traveled to Europe? Voce ja viajou para a Europa?"
    },
    {
      "en": "never",
      "pt": "nunca",
      "exemplo": "I have never seen that film. Eu nunca vi aquele filme."
    }
  ],
  "erros": [
    {
      "errado": "I have seen that movie yesterday. (Eu vi esse filme ontem.)",
      "certo": "I saw that movie yesterday. (Eu vi esse filme ontem.)",
      "porque": "Yesterday is finished time. Present perfect needs open time or a link to now."
    },
    {
      "errado": "I did not see him this week. (Eu nao vi ele esta semana.)",
      "certo": "I have not seen him this week. (Eu nao vi ele esta semana.)",
      "porque": "This week is not finished yet. Present perfect shows an open time period."
    },
    {
      "errado": "I have lived here since ten years. (Eu moro aqui ha dez anos.)",
      "certo": "I have lived here for ten years. (Eu moro aqui ha dez anos.)",
      "porque": "Ten years is a duration. Use for with duration and since with a starting point."
    },
    {
      "errado": "Did you ever eat sushi? (Voce ja comeu sushi?)",
      "certo": "Have you ever eaten sushi? (Voce ja comeu sushi?)",
      "porque": "Ever asks about life experience up to now. Present perfect connects the past to the present."
    },
    {
      "errado": "Did you already finish your homework? (Voce ja terminou a tarefa?)",
      "certo": "Have you already finished your homework? (Voce ja terminou a tarefa?)",
      "porque": "Already focuses on the result now. Present perfect is natural with already."
    },
    {
      "errado": "I have visited Paris in 2010. (Eu visitei Paris em 2010.)",
      "certo": "I visited Paris in 2010. (Eu visitei Paris em 2010.)",
      "porque": "In 2010 is a finished time. Use simple past with a specific past date."
    },
    {
      "errado": "I have went to the store. (Eu fui a loja.)",
      "certo": "I went to the store. (Eu fui a loja.)",
      "porque": "The past participle of go is gone. Use simple past when the action is finished."
    }
  ],
  "contraste": "Simple past describes an action in finished time, like yesterday or last year. Present perfect describes an action connected to now, like today or in my life. Use simple past when the time is over and the speaker sees the event as history. Use present perfect when the time is open or the result matters now.",
  "pronuncia": "In present perfect, the auxiliary have is usually weak and fast, while the main verb carries the stress. In simple past, the verb ending can be silent or very light, so learners must listen for the time word. The rhythm of yesterday is strong, but the rhythm of today often links the two words.",
  "resumo": [
    "Finished time uses simple past. Open time uses present perfect.",
    "Yesterday is finished. Today can be open.",
    "Experience connects to now. Result connects to now.",
    "Check the time word first. Choose the tense second."
  ],
  "checklist": [
    "Is the time word finished, like yesterday, or open, like today? Choose simple past for finished time and present perfect for open time.",
    "Does the sentence show life experience up to now? Use present perfect with ever and never.",
    "Does the sentence show a duration, like ten years? Use for with duration and since with a point.",
    "Does the sentence focus on a result now? Use present perfect with already and yet.",
    "Did you use the correct past participle? Check the verb form before choosing the tense."
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000503';

update public.lessons set teach_content = $aula${
  "objetivo": "The objective is to talk about life experiences with ever and never. You will learn to say if you have done something at any time. You will also learn to say if you have not done something. This helps you connect your past life to the present.",
  "situacao": "Two friends meet at a coffee shop. One friend has traveled to many countries. They talk about experiences with ever and never. One asks if the other has ever seen the ocean. The other says he has never seen it in person. They feel happy to share new stories.",
  "regra": "No Portuguese, you may use simple past to talk about a finished experience. In English, the Present Perfect keeps the experience connected to life now. Ever means at any time in your life. Never means not at any time in your life. The structure uses have or has with the past participle. The word order changes in questions and negative sentences. This form does not ask for a specific finished time. It asks about the whole life up to now.",
  "formula": "Use subject plus have or has plus the past participle. Put ever in questions and never in negative sentences.",
  "passos": [
    {
      "titulo": "Choose the sentence type and the form. Decide if the sentence is affirmative, negative, or a question.",
      "texto": "First identify the subject. Then choose have or has. After that, select the past participle of the verb."
    },
    {
      "titulo": "Build an affirmative sentence about a life experience. Use ever only when you ask, not in a normal affirmative sentence.",
      "texto": "Put the subject first. Then use have or has with the past participle. Add the experience and finish the sentence."
    },
    {
      "titulo": "Build a negative sentence with never. Never already gives the negative meaning.",
      "texto": "Put the subject first. Then use have or has and never. Add the past participle and the experience."
    },
    {
      "titulo": "Build a question with ever. Move have or has before the subject.",
      "texto": "Start with Have or Has. Then add the subject and ever. Finish with the past participle and the experience."
    },
    {
      "titulo": "Answer a question with a short response. Use yes or no and repeat have or has.",
      "texto": "For a positive answer, say yes and the subject plus have or has. For a negative answer, say no and the subject plus do not or does not. Do not add the past participle in the short answer."
    }
  ],
  "tabela": {
    "colunas": [
      "Form",
      "English example",
      "Portuguese translation"
    ],
    "linhas": [
      [
        "Use the affirmative form to state a life experience. Do not use ever in a normal affirmative sentence.",
        "I have visited Brazil. She has eaten sushi.",
        "Eu visitei o Brasil. Ela comeu sushi."
      ],
      [
        "Use never to say a life experience has not happened. Never already makes the sentence negative.",
        "I have never seen snow. He has never traveled abroad.",
        "Eu nunca vi neve. Ele nunca viajou ao exterior."
      ],
      [
        "Use ever in questions to ask about any time in life. Put have or has before the subject.",
        "Have you ever visited Brazil? Has she ever eaten sushi?",
        "Ja visitou o Brasil? Ela ja comeu sushi?"
      ],
      [
        "Use a short positive answer with yes and have or has. Do not add the main verb.",
        "Yes, I have. Yes, she has.",
        "Sim, ja. Sim, ela ja."
      ],
      [
        "Use a short negative answer with no and do not or does not. Never add the main verb.",
        "No, I do not. No, she does not.",
        "Nao, eu nao. Nao, ela nao."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "Have you ever traveled to another country? Yes, I have traveled to Canada.",
      "pt": "Voce ja viajou para outro pais? Sim, eu viajei para o Canada."
    },
    {
      "en": "Have you ever eaten Japanese food? No, I have never eaten Japanese food.",
      "pt": "Voce ja comeu comida japonesa? Nao, eu nunca comi comida japonesa."
    },
    {
      "en": "Has she ever seen the ocean? Yes, she has seen the ocean in Brazil.",
      "pt": "Ela ja viu o oceano? Sim, ela viu o oceano no Brasil."
    },
    {
      "en": "I have never worked in a bank. I have worked in a school.",
      "pt": "Eu nunca trabalhei em um banco. Eu trabalhei em uma escola."
    },
    {
      "en": "He has never visited Europe. He wants to visit Paris one day.",
      "pt": "Ele nunca visitou a Europa. Ele quer visitar Paris um dia."
    },
    {
      "en": "Have they ever tried sushi? Yes, they have tried sushi twice.",
      "pt": "Eles ja experimentaram sushi? Sim, eles experimentaram sushi duas vezes."
    },
    {
      "en": "Have you ever met a famous person? No, I have never met a famous person.",
      "pt": "Voce ja conheceu uma pessoa famosa? Nao, eu nunca conheci uma pessoa famosa."
    },
    {
      "en": "Have you ever studied English online? Yes, I have studied English online this year.",
      "pt": "Voce ja estudou ingles online? Sim, eu estudei ingles online este ano."
    },
    {
      "en": "Has she ever written a letter? No, she has never written a letter.",
      "pt": "Ela ja escreveu uma carta? Nao, ela nunca escreveu uma carta."
    },
    {
      "en": "Have you ever bought something on the internet? Yes, I have bought shoes online.",
      "pt": "Voce ja comprou algo na internet? Sim, eu comprei sapatos online."
    },
    {
      "en": "Have you ever been late to a meeting? No, I have never been late.",
      "pt": "Voce ja chegou atrasado a uma reuniao? Nao, eu nunca cheguei atrasado a uma reuniao."
    },
    {
      "en": "Has he ever lived in another city? Yes, he has lived in Rio for two years.",
      "pt": "Ele ja morou em outra cidade? Sim, ele morou no Rio por dois anos."
    },
    {
      "en": "Have you ever broken a bone? No, I have never broken a bone.",
      "pt": "Voce ja quebrou um osso? Nao, eu nunca quebrei um osso."
    },
    {
      "en": "Have you ever spoken in public? No, I have never spoken in public.",
      "pt": "Voce ja falou em publico? Nao, eu nunca falei em publico."
    }
  ],
  "diaadia": [
    {
      "contexto": "This is a work situation. You ask a colleague about past experience.",
      "en": "Have you ever worked with international teams? Yes, I have worked with teams in Canada.",
      "pt": "Voce ja trabalhou com equipes internacionais? Sim, eu trabalhei com equipes no Canada."
    },
    {
      "contexto": "This is a travel situation. You talk about places you have visited.",
      "en": "Have you ever traveled by plane? Yes, I have traveled by plane to Europe.",
      "pt": "Voce ja viajou de aviao? Sim, eu viajei de aviao para a Europa."
    },
    {
      "contexto": "This is a WhatsApp chat. A friend asks about a new food.",
      "en": "Have you ever tried pizza with chocolate? No, I have never tried pizza with chocolate.",
      "pt": "Voce ja experimentou pizza com chocolate? Nao, eu nunca experimentei pizza com chocolate."
    },
    {
      "contexto": "This is a meeting at work. The manager asks about experience.",
      "en": "Has the team ever used this software? Yes, we have used this software before.",
      "pt": "A equipe ja usou este software? Sim, nos usamos este software antes."
    },
    {
      "contexto": "This is a shopping situation. You ask about previous purchases.",
      "en": "Have you ever bought clothes online? Yes, I have bought a jacket online.",
      "pt": "Voce ja comprou roupas online? Sim, eu comprei uma jaqueta online."
    },
    {
      "contexto": "This is a health situation. The doctor asks about habits.",
      "en": "Have you ever visited a dentist this year? No, I have never visited a dentist this year.",
      "pt": "Voce ja visitou um dentista este ano? Nao, eu nunca visitei um dentista este ano."
    },
    {
      "contexto": "This is a study situation. A classmate asks about practice.",
      "en": "Have you ever studied for a test with friends? Yes, I have studied with friends.",
      "pt": "Voce ja estudou para uma prova com amigos? Sim, eu estudei com amigos."
    }
  ],
  "vocabulario": [
    {
      "en": "ever. Use ever in questions about life experiences.",
      "pt": "ever significa alguma vez. Use esta palavra em perguntas.",
      "exemplo": "Have you ever traveled to another country? Yes, I have traveled to Canada."
    },
    {
      "en": "never. Use never in negative sentences about experiences.",
      "pt": "never significa nunca. Use esta palavra em frases negativas.",
      "exemplo": "I have never worked in a bank. I have worked in a school."
    },
    {
      "en": "have. Use have with I, you, we, and they.",
      "pt": "have. Use have com eu, voce, nos, eles.",
      "exemplo": "I have visited Paris. We have visited Paris too."
    },
    {
      "en": "has. Use has with he, she, and it.",
      "pt": "has. Use has com ele, ela, e isso.",
      "exemplo": "He has eaten sushi. She has eaten sushi too."
    },
    {
      "en": "past participle. Use this form after have or has.",
      "pt": "past participle. Use esta forma depois de have ou has.",
      "exemplo": "I have seen that movie. She has seen it too."
    },
    {
      "en": "experience. This word means something you have done in life.",
      "pt": "experience. Esta palavra significa uma coisa que voce fez na vida.",
      "exemplo": "I have a new experience. I have learned a new skill."
    },
    {
      "en": "life. This word talks about your whole experience.",
      "pt": "life. Esta palavra fala sobre toda a sua experiencia.",
      "exemplo": "I have many life experiences. I have traveled and studied."
    },
    {
      "en": "traveled. This is the past participle of travel.",
      "pt": "traveled. Esta e a forma participio do verbo travel.",
      "exemplo": "I have traveled to Europe. She has traveled to Asia."
    },
    {
      "en": "worked. This is the past participle of work.",
      "pt": "worked. Esta e a forma participio do verbo work.",
      "exemplo": "I have worked here for two years. He has worked here too."
    },
    {
      "en": "seen. This is the past participle of see.",
      "pt": "seen. Esta e a forma participio do verbo see.",
      "exemplo": "I have seen that movie. He has seen it too."
    },
    {
      "en": "tried. This is the past participle of try.",
      "pt": "tried. Esta e a forma participio do verbo try.",
      "exemplo": "I have tried new food. She has tried new food too."
    },
    {
      "en": "visited. This is the past participle of visit.",
      "pt": "visited. Esta e a forma participio do verbo visit.",
      "exemplo": "I have visited a museum. We have visited a museum too."
    }
  ],
  "erros": [
    {
      "errado": "I have ever been to Japan. Eu ja estive no Japao.",
      "certo": "I have been to Japan. Eu ja estive no Japao.",
      "porque": "Ever is for questions and negative ideas, not for a normal positive sentence. In a positive statement, use have plus the past participle."
    },
    {
      "errado": "I have never went to Japan. Eu nunca fui ao Japao.",
      "certo": "I have never been to Japan. Eu nunca estive no Japao.",
      "porque": "After have, use the past participle been, not the simple past went. The verb go has three forms: go, went, gone."
    },
    {
      "errado": "Did you ever went to Japan? Voce ja foi ao Japao?",
      "certo": "Have you ever been to Japan? Voce ja esteve no Japao?",
      "porque": "Ever for life experience uses the Present Perfect, not Did plus a past verb. The correct question starts with Have plus the subject plus ever."
    },
    {
      "errado": "I have been to Japan in 2015. Eu estive no Japao em 2015.",
      "certo": "I visited Japan in 2015. Eu visitei o Japao em 2015.",
      "porque": "A finished year is a past time marker, so use the Past Simple. Present Perfect for experience does not use a specific finished time like in 2015."
    },
    {
      "errado": "I has been to Japan. Eu ja estive no Japao.",
      "certo": "I have been to Japan. Eu ja estive no Japao.",
      "porque": "The subject I takes have, not has. Has is only for he, she, or it."
    },
    {
      "errado": "I have been never to Japan. Eu nunca estive no Japao.",
      "certo": "I have never been to Japan. Eu nunca estive no Japao.",
      "porque": "Never goes after have and before the past participle. Do not put never after been in this word order."
    },
    {
      "errado": "I have gone to Paris. Eu ja fui para Paris.",
      "certo": "I have been to Paris. Eu ja estive em Paris.",
      "porque": "Have been is for a completed visit and return. Have gone suggests the person is still there or on the way."
    }
  ],
  "contraste": "The Past Simple is for finished time, like yesterday or in 2015. The Present Perfect is for life experience, without a finished time marker. Ever and never work with the Present Perfect, not with the Past Simple. If you give a finished time, use the Past Simple; if you ask about experience, use the structure Have you ever.",
  "pronuncia": "In questions, have is weak and sounds like hav, while ever is stressed on the first syllable. In never, the first syllable is stressed and the final part is light. The rhythm is short weak word plus a longer stressed word, so the main idea sounds clear.",
  "resumo": [
    "Present Perfect connects past experience to now. It uses have or has plus a past participle.",
    "Ever is for questions about experience. Never is for negative statements about experience.",
    "Use have been for visits and places. Use have seen, have tried, or have done for other experiences.",
    "Do not use a finished time with experience. If the time is finished, use the Past Simple."
  ],
  "checklist": [
    "Do you choose have or has with the subject? Check the subject before you answer.",
    "Is ever in the question form? Look for Have you ever plus a past participle.",
    "Is never before the past participle? Look for have never plus been or another past participle.",
    "Do you avoid a finished time with Present Perfect? Remove in 2015 or yesterday from experience sentences.",
    "Can you answer with I have been or I have never been? Use a past participle after have."
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000501';

update public.lessons set teach_content = $aula${
  "objetivo": "This lesson helps you say how long something has happened. It also helps you say what is already done. You will learn for, since, already, and yet with the present perfect. You will use these time markers in real conversations.",
  "situacao": "You meet your colleague at the office (voce encontra seu colega no escritorio). She asks if you have worked here for a long time (ela pergunta se voce trabalha aqui por muito tempo). You answer that you have worked here since 2020 (voce responde que trabalha aqui desde 2020). Later, you ask if your boss has already seen the report (depois, voce pergunta se o chefe ja viu o relatorio). Your boss says he has not answered yet (o chefe diz que ainda nao respondeu). You feel calm because you use these words correctly (voce fica tranquilo porque usa essas palavras corretamente).",
  "regra": "The present perfect connects the past with the present. You use have or has plus a past participle. In Portuguese, people often use the present tense for ongoing situations. In English, you need the present perfect with for and since. For measures a period of time, such as two years or ten minutes. Since marks the start point, such as Monday or 2020. Already shows that something is finished before now. Yet shows that something is expected but not finished. In questions and negatives, yet often appears at the end.",
  "formula": "Subject + have/has + past participle + for/since/already/yet. Use has with he, she, it, and use have with I, you, we, they.",
  "passos": [
    {
      "titulo": "Choose the form",
      "texto": "Choose the time marker that matches the idea. Use for with a period and since with a start point. Use already for finished actions and yet for expected actions."
    },
    {
      "titulo": "Affirmative",
      "texto": "Make the affirmative sentence with have or has plus a past participle. Put already in the middle or at the end of the sentence. Add for or since to show duration, for example, she has lived here since 2020 (ela mora aqui desde 2020)."
    },
    {
      "titulo": "Negative",
      "texto": "Make the negative sentence with have not or has not plus a past participle. Put yet at the end to show the action is still missing. Example: I have not seen the movie yet (eu ainda nao vi o filme)."
    },
    {
      "titulo": "Question",
      "texto": "Make the question by moving have or has before the subject. Put yet at the end to ask if the expected action is finished. The pattern is: Have you finished the report yet (voce ja terminou o relatorio)."
    },
    {
      "titulo": "Short answer",
      "texto": "Answer the question with a short affirmative or negative response. Use yes with have or has, and use no with have not or has not. For a longer answer, add already or yet, such as yes, I have already finished (sim, ja terminei)."
    }
  ],
  "tabela": {
    "colunas": [
      "marker and use",
      "English example",
      "Portuguese translation"
    ],
    "linhas": [
      [
        "for. It shows a period of time.",
        "I have worked here for two years. This sentence is affirmative.",
        "Eu trabalho aqui por dois anos. Esta frase fica no afirmativo."
      ],
      [
        "since. It shows a start point.",
        "She has lived here since 2020. This sentence is affirmative.",
        "Ela mora aqui desde 2020. Esta frase fica no afirmativo."
      ],
      [
        "already. It shows a finished action.",
        "They have already sent the email. This sentence is affirmative.",
        "Eles ja enviaram o email. Esta frase fica no afirmativo."
      ],
      [
        "yet. It shows an unfinished expectation.",
        "I have not finished the task yet. This sentence is negative.",
        "Eu ainda nao terminei a tarefa. Esta frase fica no negativo."
      ],
      [
        "yet in questions. It asks about a finished action.",
        "Have you seen the results yet? This sentence is a question.",
        "Voce ja viu os resultados? Esta frase fica na pergunta."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I have worked at this company for two years. I have already completed many projects. I have not received my last bonus yet.",
      "pt": "Eu tenho trabalhado nesta empresa por dois anos. Eu ja completei muitos projetos. Eu ainda nao recebi meu ultimo bonus."
    },
    {
      "en": "She has lived in Brazil since 2019. She has already learned how to cook local food. She has not visited the coast yet.",
      "pt": "Ela mora no Brasil desde 2019. Ela ja aprendeu a cozinhar comida local. Ela ainda nao visitou a costa."
    },
    {
      "en": "We have known our neighbors for ten years. We have already invited them to a party. We have not heard their answer yet.",
      "pt": "Nos conhecemos nossos vizinhos por dez anos. Nos ja os convidamos para uma festa. Nos ainda nao ouvimos a resposta deles."
    },
    {
      "en": "He has not finished the report yet. He has worked on it for four hours. He has already sent the first part to his boss.",
      "pt": "Ele ainda nao terminou o relatorio. Ele trabalhou nele por quatro horas. Ele ja enviou a primeira parte para o chefe."
    },
    {
      "en": "I have not seen the movie yet. I have wanted to watch it for months. I have already bought the tickets for my friends.",
      "pt": "Eu ainda nao vi o filme. Eu quis ver por meses. Eu ja comprei os ingressos para meus amigos."
    },
    {
      "en": "They have studied together since May. They have already made a good plan. They have not chosen a topic yet.",
      "pt": "Eles estudam juntos desde maio. Eles ja fizeram um bom plano. Eles ainda nao escolheram um topico."
    },
    {
      "en": "I have not received his message yet. I have waited for an answer for three days. I have already read his last email.",
      "pt": "Eu ainda nao recebi a mensagem dele. Eu esperei por uma resposta por tres dias. Eu ja li o ultimo email dele."
    },
    {
      "en": "We have been sick for one week. We have already taken our medicine. We have not felt better yet.",
      "pt": "Estamos doentes por uma semana. Ja tomamos nosso remedio. Ainda nao nos sentimos melhor."
    },
    {
      "en": "My sister has already booked our flight. She has planned the trip for two weeks. She has not packed her bags yet.",
      "pt": "Minha irma ja reservou nosso voo. Ela planejou a viagem por duas semanas. Ela ainda nao fez as malas."
    },
    {
      "en": "I have not called my doctor yet. I have had this pain for a long time. I have already made an appointment for tomorrow.",
      "pt": "Eu ainda nao liguei para meu medico. Eu tenho essa dor por muito tempo. Eu ja marquei uma consulta para amanha."
    },
    {
      "en": "He has worked from home since January. He has already saved money for a car. He has not found a good model yet.",
      "pt": "Ele trabalha de casa desde janeiro. Ele ja economizou dinheiro para um carro. Ele ainda nao achou um bom modelo."
    },
    {
      "en": "We have not received the package yet. We have waited for it for two weeks. We have already checked the tracking page.",
      "pt": "Nos ainda nao recebemos o pacote. Nos esperamos por ele por duas semanas. Nos ja verificamos a pagina de rastreio."
    },
    {
      "en": "She has not visited her family since Christmas. She has missed them for several months. She has already bought a gift for her mother.",
      "pt": "Ela nao visita a familia dela desde o natal. Ela sentiu falta deles por varios meses. Ela ja comprou um presente para a mae dela."
    },
    {
      "en": "I have not understood this grammar rule yet. I have practiced for one hour today. I have already written five correct sentences.",
      "pt": "Eu ainda nao entendi esta regra de gramatica. Eu pratiquei por uma hora hoje. Eu ja escrevi cinco frases corretas."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "I have updated the spreadsheet for the team. I have already sent it to my manager. I have not received confirmation yet.",
      "pt": "Eu atualizei a planilha para a equipe. Eu ja enviei para meu gerente. Eu ainda nao recebi confirmacao."
    },
    {
      "contexto": "viagem",
      "en": "We have packed our bags for the trip. We have already checked the hotel address. We have not printed our tickets yet.",
      "pt": "Nos fizemos as malas para a viagem. Nos ja verificamos o endereco do hotel. Nos ainda nao imprimimos os bilhetes."
    },
    {
      "contexto": "WhatsApp",
      "en": "I have not answered his message yet. I have read it for ten minutes. I have already typed a reply and deleted it.",
      "pt": "Eu ainda nao respondi a mensagem dele. Eu li por dez minutos. Eu ja escrevi uma resposta e apaguei."
    },
    {
      "contexto": "reuniao",
      "en": "We have prepared the slides for the meeting. We have already tested the video link. We have not invited the client yet.",
      "pt": "Nos preparamos os slides para a reuniao. Nos ja testamos o link de video. Nos ainda nao convidamos o cliente."
    },
    {
      "contexto": "compras",
      "en": "I have added two items to my cart. I have already used a discount code. I have not paid yet.",
      "pt": "Eu adicionei dois itens ao meu carrinho. Eu ja usei um codigo de desconto. Eu ainda nao paguei."
    },
    {
      "contexto": "saude",
      "en": "She has rested for three days. She has already taken the medicine. She has not felt strong enough yet.",
      "pt": "Ela descansou por tres dias. Ela ja tomou o remedio. Ela ainda nao se sentiu forte o suficiente."
    },
    {
      "contexto": "estudo",
      "en": "He has studied English since last year. He has already learned many verbs. He has not mastered the tenses yet.",
      "pt": "Ele estuda ingles desde o ano passado. Ele ja aprendeu muitos verbos. Ele ainda nao dominou os tempos."
    }
  ],
  "vocabulario": [
    {
      "en": "for",
      "pt": "por",
      "exemplo": "I have waited for the bus for twenty minutes. The driver has not arrived yet. I have already called my friend."
    },
    {
      "en": "since",
      "pt": "desde",
      "exemplo": "She has worked here since 2020. She has already met many people. She has not changed teams yet."
    },
    {
      "en": "already",
      "pt": "ja",
      "exemplo": "We have already booked the restaurant. We have not chosen the wine yet. We have planned the date for two weeks."
    },
    {
      "en": "yet",
      "pt": "ainda nao",
      "exemplo": "He has not finished his homework yet. He has studied for one hour. He has already answered three questions."
    },
    {
      "en": "work",
      "pt": "trabalho",
      "exemplo": "I have worked at this office for five years. I have already trained new employees. I have not received a promotion yet."
    },
    {
      "en": "travel",
      "pt": "viagem",
      "exemplo": "We have traveled to four countries this year. We have already visited Europe. We have not planned a trip to Asia yet."
    },
    {
      "en": "message",
      "pt": "mensagem",
      "exemplo": "I have sent a message to my colleague. I have not received a reply yet. I have already explained the problem."
    },
    {
      "en": "meeting",
      "pt": "reuniao",
      "exemplo": "They have scheduled a meeting for tomorrow. They have already sent the agenda. They have not chosen a room yet."
    },
    {
      "en": "shopping",
      "pt": "compras",
      "exemplo": "I have done shopping for the party. I have already bought snacks. I have not ordered drinks yet."
    },
    {
      "en": "health",
      "pt": "saude",
      "exemplo": "She has cared for her health for months. She has already started a new diet. She has not felt strong yet."
    },
    {
      "en": "study",
      "pt": "estudo",
      "exemplo": "He has studied for the exam since Monday. He has already reviewed two chapters. He has not finished the last one yet."
    },
    {
      "en": "finish",
      "pt": "terminar",
      "exemplo": "We have not finished the project yet. We have worked on it for two weeks. We have already presented the first part."
    }
  ],
  "erros": [
    {
      "errado": "I lived here for ten years. Eu morei aqui por dez anos.",
      "certo": "I have lived here for ten years. Eu moro aqui ha dez anos.",
      "porque": "The past simple can sound like the action is finished and disconnected from now. Use the present perfect when you still live there now."
    },
    {
      "errado": "I have known her since five years. Eu sei dela desde cinco anos.",
      "certo": "I have known her for five years. Eu sei dela ha cinco anos.",
      "porque": "Since needs a point in time, such as Monday or 2019. For needs a period of time, such as five years."
    },
    {
      "errado": "I have been here for Monday. Eu estou aqui por segunda-feira.",
      "certo": "I have been here since Monday. Eu estou aqui desde segunda-feira.",
      "porque": "For marks a length of time, like two days or three weeks. Since marks the starting point of the action."
    },
    {
      "errado": "I have finished yet. Eu terminei ainda.",
      "certo": "I have not finished yet. Eu ainda nao terminei.",
      "porque": "Yet is used in negative sentences and questions, not in affirmative sentences. It means that something is expected but is not complete now."
    },
    {
      "errado": "I already have finished. Eu ja terminei.",
      "certo": "I have already finished. Eu ja terminei.",
      "porque": "Already usually goes between the auxiliary have and the past participle. The wrong order can sound like Portuguese word order."
    },
    {
      "errado": "I have seen that movie yesterday. Eu vi aquele filme ontem.",
      "certo": "I saw that movie yesterday. Eu vi aquele filme ontem.",
      "porque": "Yesterday is a finished time word, so it needs the past simple. Use the present perfect with time markers that connect the past to now."
    },
    {
      "errado": "I have already eat. Eu ja comi.",
      "certo": "I have already eaten. Eu ja comi.",
      "porque": "The present perfect needs have plus the past participle. Eat is the base form, while eaten is the past participle."
    }
  ],
  "contraste": "Use the present perfect with for and since when the situation connects the past to now. Use the past simple with ago or yesterday when the situation is closed. The example I have lived here since 2019 means that I still live here. Eu moro aqui desde 2019.",
  "pronuncia": "The auxiliary have in I have lived is often weak and short. The word already carries stress on the first syllable and a soft final t. The word yet is short and strong, usually at the end of a negative sentence.",
  "resumo": [
    "For shows a period of time.",
    "Since shows a starting point.",
    "Already shows completion before now.",
    "Yet shows expectation in negatives or questions."
  ],
  "checklist": [
    "Do you use for with a length of time? This means Voce usa for com um tempo.",
    "Do you use since with a starting point? This means Voce usa since com um ponto inicial.",
    "Do you put already between have and the past participle? This means Voce coloca already entre have e o participle passado.",
    "Do you use yet only in negatives or questions? This means Voce usa yet apenas em frases negativas ou perguntas.",
    "Do you use past simple with yesterday or ago? This means Voce usa past simple com ontem ou ago."
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000502';

update public.lessons set teach_content = $aula${
  "objetivo": "The student will learn to describe an action in progress in the past. The student will use the past continuous to show that something was happening. The student will connect it with another past action that interrupts it.",
  "situacao": "Last night, I was watching television at eight. My brother was cooking dinner in the kitchen. Suddenly, the power went off. The television stopped and the kitchen became dark. We were surprised because we were talking about the game.",
  "regra": "The past continuous describes an action that was already happening at a specific time in the past. It also describes a longer action that is interrupted by a shorter action. In English, the structure uses was or were plus the verb with ing. I use was with I, he, she, and it. You use were with you, we, and they. In Portuguese, the common pattern is estava or estavam plus a verb form that shows progress. English does not use a separate word for the action in progress, so the ing ending is important. Compare this: I was reading means Eu estava lendo, and it shows that the reading was in progress.",
  "formula": "Use subject plus was or were plus verb with ing for an action in progress. For interruption, use past continuous plus when plus simple past.",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "First, choose the subject and the verb for the action in progress. Then, select was for singular subjects and were for plural subjects. Finally, add ing to the main verb to show the action was happening."
    },
    {
      "titulo": "Afirmativa",
      "texto": "Make a positive sentence with subject plus was or were plus verb with ing. For example, I was studying at nine, which means Eu estava estudando as nove. Another example is They were playing in the park, which means Eles estavam jogando no parque."
    },
    {
      "titulo": "Negativa",
      "texto": "Make a negative sentence with was not or were not plus verb with ing. For example, She was not working yesterday, which means Ela nao estava trabalhando ontem. Another example is We were not sleeping at ten, which means Nos nao estavamos dormindo as dez."
    },
    {
      "titulo": "Pergunta",
      "texto": "Make a question by placing was or were before the subject and then adding verb with ing. For example, Was he cooking at noon, which means Ele estava cozinhando ao meio dia. Another example is Were you waiting for me, which means Voce estava esperando por mim."
    },
    {
      "titulo": "Resposta curta",
      "texto": "Short answers repeat was or were with the subject, and they do not repeat the verb with ing. For example, Yes, I was, which means Sim, eu estava. Another example is No, they were not, which means Nao, eles nao estavam."
    }
  ],
  "tabela": {
    "colunas": [
      "Tipo",
      "English",
      "Portugues"
    ],
    "linhas": [
      [
        "Afirmativa",
        "I was reading when he arrived.",
        "Eu estava lendo quando ele chegou."
      ],
      [
        "Negativa",
        "She was not sleeping at noon.",
        "Ela nao estava dormindo ao meio dia."
      ],
      [
        "Pergunta",
        "Were you studying when we called?",
        "Voce estava estudando quando nos ligamos?"
      ],
      [
        "Resposta curta",
        "Yes, I was.",
        "Sim, eu estava."
      ],
      [
        "Interrupcao",
        "They were talking when the lights went off.",
        "Eles estavam falando quando as luzes apagaram."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I was working on a report when my manager called me. I was not available at that moment.",
      "pt": "Eu estava trabalhando em um relatorio quando meu gerente me ligou. Eu nao estava disponivel naquele momento."
    },
    {
      "en": "She was driving to the airport when it started to rain. She was not happy about that.",
      "pt": "Ela estava dirigindo para o aeroporto quando comecou a chover. Ela nao estava feliz com isso."
    },
    {
      "en": "They were having a meeting when the internet stopped. They were not able to finish it.",
      "pt": "Eles estavam tendo uma reuniao quando a internet parou. Eles nao estavam conseguindo terminar."
    },
    {
      "en": "We were walking in the city when we saw a nice museum. We were very excited.",
      "pt": "Nos estavamos andando na cidade quando vimos um museu bonito. Nos estavamos muito animados."
    },
    {
      "en": "He was cooking dinner when the phone rang. He was not ready to answer it.",
      "pt": "Ele estava cozinhando o jantar quando o telefone tocou. Ele nao estava pronto para responder."
    },
    {
      "en": "You were reading an article when your colleague asked a question. You were not paying full attention.",
      "pt": "Voce estava lendo um artigo quando seu colega fez uma pergunta. Voce nao estava prestando atencao total."
    },
    {
      "en": "I was waiting for a bus when my friend sent a message. I was checking my phone.",
      "pt": "Eu estava esperando um onibus quando meu amigo enviou uma mensagem. Eu estava verificando meu celular."
    },
    {
      "en": "She was shopping for shoes when the store closed. She was not able to buy them.",
      "pt": "Ela estava fazendo compras de sapatos quando a loja fechou. Ela nao estava conseguindo comprar os sapatos."
    },
    {
      "en": "They were studying for the test when the power went out. They were using their notebooks.",
      "pt": "Eles estavam estudando para o teste quando a energia caiu. Eles estavam usando seus cadernos."
    },
    {
      "en": "We were traveling by train when we met an old friend. We were talking for hours.",
      "pt": "Nos estavamos viajando de trem quando encontramos um amigo antigo. Nos estavamos conversando por horas."
    },
    {
      "en": "Were you sleeping when the phone rang? I was not sure about the time.",
      "pt": "Voce estava dormindo quando o telefone tocou? Eu nao estava certo sobre o horario."
    },
    {
      "en": "Was he working when the client arrived? He was not at his desk.",
      "pt": "Ele estava trabalhando quando o cliente chegou? Ele nao estava em sua mesa."
    },
    {
      "en": "I was taking a shower when the alarm started. I was not wearing my glasses.",
      "pt": "Eu estava tomando banho quando o alarme comecou. Eu nao estava usando meus oculos."
    },
    {
      "en": "She was sending a message when her battery died. She was in a hurry.",
      "pt": "Ela estava enviando uma mensagem quando a bateria dela acabou. Ela estava com pressa."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "I was writing an email when my boss asked for a file. I was not ready to send it yet.",
      "pt": "Eu estava escrevendo um email quando meu chefe pediu um arquivo. Eu nao estava pronto para enviar ainda."
    },
    {
      "contexto": "viagem",
      "en": "She was checking into a hotel when her flight changed. She was not happy with the news.",
      "pt": "Ela estava fazendo check-in em um hotel quando seu voo mudou. Ela nao estava feliz com a noticia."
    },
    {
      "contexto": "WhatsApp",
      "en": "He was sending a message when his phone turned off. He was not able to finish the conversation.",
      "pt": "Ele estava enviando uma mensagem quando seu celular desligou. Ele nao estava conseguindo terminar a conversa."
    },
    {
      "contexto": "reuniao",
      "en": "We were discussing a project when the meeting ended. We were not able to solve the problem.",
      "pt": "Nos estavamos discutindo um projeto quando a reuniao terminou. Nos nao estavamos conseguindo resolver o problema."
    },
    {
      "contexto": "compras",
      "en": "I was looking for a gift when the store closed. I was not able to find anything.",
      "pt": "Eu estava procurando um presente quando a loja fechou. Eu nao estava conseguindo encontrar nada."
    },
    {
      "contexto": "saude",
      "en": "She was resting at home when the doctor called. She was not feeling well.",
      "pt": "Ela estava descansando em casa quando o medico ligou. Ela nao estava se sentindo bem."
    },
    {
      "contexto": "estudo",
      "en": "They were reading a chapter when the class started. They were not prepared for the test.",
      "pt": "Eles estavam lendo um capitulo quando a aula comecou. Eles nao estavam preparados para o teste."
    }
  ],
  "vocabulario": [
    {
      "en": "interrupt",
      "pt": "interromper",
      "exemplo": "I was working when my manager interrupted me. I was not ready to stop. Eu estava trabalhando quando meu gerente me interrompeu. Eu nao estava pronto para parar."
    },
    {
      "en": "while",
      "pt": "enquanto",
      "exemplo": "I was reading while my brother was cleaning. Eu estava lendo enquanto meu irmao estava limpando."
    },
    {
      "en": "when",
      "pt": "quando",
      "exemplo": "She was cooking when the phone rang. Ela estava cozinhando quando o telefone tocou."
    },
    {
      "en": "at that moment",
      "pt": "naquele momento",
      "exemplo": "He was walking at that moment. He was not seeing the sign. Ele estava andando naquele momento. Ele nao estava vendo a placa."
    },
    {
      "en": "meeting",
      "pt": "reuniao",
      "exemplo": "They were having a meeting when the power went out. Eles estavam tendo uma reuniao quando a energia caiu."
    },
    {
      "en": "message",
      "pt": "mensagem",
      "exemplo": "I was sending a message when my battery died. Eu estava enviando uma mensagem quando minha bateria acabou."
    },
    {
      "en": "phone",
      "pt": "telefone",
      "exemplo": "He was checking his phone when his boss arrived. Ele estava verificando seu telefone quando seu chefe chegou."
    },
    {
      "en": "study",
      "pt": "estudar",
      "exemplo": "We were studying for the test when the class ended. Nos estavamos estudando para o teste quando a aula terminou."
    },
    {
      "en": "travel",
      "pt": "viajar",
      "exemplo": "She was traveling by train when she met a friend. Ela estava viajando de trem quando encontrou um amigo."
    },
    {
      "en": "health",
      "pt": "saude",
      "exemplo": "He was resting at home when his health problem started. He was not able to work. Ele estava descansando em casa quando seu problema de saude comecou. Ele nao estava conseguindo trabalhar."
    },
    {
      "en": "shopping",
      "pt": "compras",
      "exemplo": "I was shopping for shoes when the store closed. Eu estava fazendo compras de sapatos quando a loja fechou."
    },
    {
      "en": "work",
      "pt": "trabalho",
      "exemplo": "I was working on a report when my manager called. Eu estava trabalhando em um relatorio quando meu gerente ligou."
    }
  ],
  "erros": [
    {
      "errado": "She sleeping when he arrived. (Ela estava dormindo quando ele chegou.)",
      "certo": "She was sleeping when he arrived. (Ela estava dormindo quando ele chegou.)",
      "porque": "Past Continuous needs was or were before the ing verb. The verb sleeping alone is not a complete past form."
    },
    {
      "errado": "They was playing soccer when it rained. (Eles estavam jogando futebol quando choveu.)",
      "certo": "They were playing soccer when it rained. (Eles estavam jogando futebol quando choveu.)",
      "porque": "Use were with they, we, and you. Use was only with I, he, she, and it."
    },
    {
      "errado": "He was sleep when the phone rang. (Ele estava dormir quando o telefone tocou.)",
      "certo": "He was sleeping when the phone rang. (Ele estava dormindo quando o telefone tocou.)",
      "porque": "The verb after was or were must be in the ing form. Sleep is a base verb and does not fit this structure."
    },
    {
      "errado": "I watched TV when the phone rang. (Eu assisti TV quando o telefone tocou.)",
      "certo": "I was watching TV when the phone rang. (Eu estava assistindo TV quando o telefone tocou.)",
      "porque": "Use Past Continuous for the longer action that was in progress. Use Past Simple for the short action that interrupted it."
    },
    {
      "errado": "I was walking to school when I was seeing a dog. (Eu estava andando para a escola quando estava vendo um cachorro.)",
      "certo": "I was walking to school when I saw a dog. (Eu estava andando para a escola quando vi um cachorro.)",
      "porque": "Use Past Simple for the short action that interrupts the longer action. The dog appeared once, so saw is better than was seeing."
    },
    {
      "errado": "I not was working when she called. (Eu nao estava trabalhando quando ela ligou.)",
      "certo": "I was not working when she called. (Eu nao estava trabalhando quando ela ligou.)",
      "porque": "Put not after was or were. Do not put not before was or were."
    },
    {
      "errado": "Did you were studying when he arrived? (Voce estava estudando quando ele chegou?)",
      "certo": "Were you studying when he arrived? (Voce estava estudando quando ele chegou?)",
      "porque": "Past Continuous questions put was or were before the subject. Do not use did with was or were."
    }
  ],
  "contraste": "Past Continuous describes a longer action in progress in the past. Past Simple describes a completed action or a short interruption. For example, I was watching TV when the phone rang, which means Eu estava assistindo TV quando o telefone tocou. The action of watching was in progress, and rang was the short interruption.",
  "pronuncia": "The auxiliary was often sounds like a weak wuz in fast speech. The ing ending has a soft nasal sound and not a strong g. The rhythm usually stresses the main ing verb and keeps was or were shorter.",
  "resumo": [
    "Use was or were plus ing.",
    "Use Past Continuous for longer actions.",
    "Use Past Simple for short interruptions.",
    "Check the subject before was or were."
  ],
  "checklist": [
    "Did I use was or were with the correct subject and the ing verb?",
    "Did I put not after was or were in negative sentences?",
    "Did I use Past Continuous for the longer action and Past Simple for the short interruption?",
    "Did I check that the action was in progress at a past moment?",
    "Did I practice the weak sound of was or were and the stress on the ing verb?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000504';

update public.lessons set teach_content = $aula${
  "objetivo": "In this lesson, you will learn to talk about facts and real future possibilities. You will use the zero conditional for general truths and the first conditional for likely future results. You will practice affirmative, negative, question, and short answer forms.",
  "situacao": "You are planning a trip with a Brazilian friend. You look at the weather and say, If it rains tomorrow, we will visit the museum. Se chover amanha, a gente vai visitar o museu. Your friend asks, If the museum closes early, what will we do? Se o museu fechar cedo, o que a gente vai fazer?",
  "regra": "The zero conditional describes facts that are always true or true in general. It uses present simple after if and present simple in the result. The first conditional describes a real future possibility, not a fantasy. It uses present simple after if and will plus the base verb in the result. In Portuguese, people often use future tense after if, but English uses present simple there. For example, If I have money, I will travel, and the Portuguese is Se eu tiver dinheiro, eu vou viajar. This pattern is safe because it separates the condition from the future result. You can also use may or can in the result when the future is possible but not certain.",
  "formula": "Zero conditional: If + present simple, present simple. First conditional: If + present simple, will + base verb.",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "First, decide if you talk about a general fact or a real future possibility. If you mean a fact, use the zero conditional with present simple in both parts. If you mean a real future situation, use the first conditional with present simple in the if clause and will in the result clause."
    },
    {
      "titulo": "afirmativa",
      "texto": "For affirmative sentences, place the if clause first or second and keep the verb in present simple after if. For a zero fact, say If water reaches 100 degrees Celsius, it boils, and translate it as Se a agua chega a 100 graus Celsius, ela ferve. For a first future possibility, say If she studies tonight, she will pass the test, and translate it as Se ela estudar hoje a noite, ela vai passar na prova."
    },
    {
      "titulo": "negativa",
      "texto": "To make a negative if clause, add do not before the verb in present simple. To make a negative result clause, use will not before the base verb. For example, If he does not call, I will not go, and the translation is Se ele nao ligar, eu nao vou."
    },
    {
      "titulo": "pergunta",
      "texto": "For a question, invert the subject and will in the result clause. Keep the if clause in present simple and do not add will after if. For example, ask Will you go if it rains, and translate it as Voce vai se chover?"
    },
    {
      "titulo": "resposta curta",
      "texto": "For short answers, use yes or no with the subject and will. Do not repeat the if clause unless you need more detail. For example, answer Yes, I will, and the translation is Sim, eu vou."
    }
  ],
  "tabela": {
    "colunas": [
      "English",
      "Portuguese",
      "Conditional type"
    ],
    "linhas": [
      [
        "If water reaches 100 degrees Celsius, it boils",
        "Se a agua chega a 100 graus Celsius, ela ferve",
        "Zero"
      ],
      [
        "If you press this button, the light turns on",
        "Se voce aperta este botao, a luz acende",
        "Zero"
      ],
      [
        "If it rains tomorrow, I will stay at home",
        "Se chover amanha, eu vou ficar em casa",
        "First"
      ],
      [
        "If she studies tonight, she will pass the test",
        "Se ela estudar hoje a noite, ela vai passar na prova",
        "First"
      ],
      [
        "If he does not call, I will not go",
        "Se ele nao ligar, eu nao vou",
        "First"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "If you heat water to 100 degrees, it boils. If it is cold outside, you wear a warm coat.",
      "pt": "Se voce aquece agua a 100 graus, ela ferve. Se faz frio, voce usa um casaco quente."
    },
    {
      "en": "If people are hungry, they eat food. If I am hungry later, I will eat a sandwich.",
      "pt": "Se as pessoas sentem fome, elas comem comida. Se eu tenho fome depois, eu vou comer um lanche."
    },
    {
      "en": "If you mix red and blue, you get purple. If she is free tonight, she will join us.",
      "pt": "Se voce mistura vermelho e azul, voce consegue roxo. Se ela esta livre hoje, ela vai se juntar a nos."
    },
    {
      "en": "If you do not sleep well, you feel tired. If they do not sleep well, they will feel tired tomorrow.",
      "pt": "Se voce nao dorme bem, voce se sente cansado. Se eles nao dormem bem, eles vao se sentir cansados amanha."
    },
    {
      "en": "If the bus leaves at 7, we arrive at 8. If the bus is late, we will take a taxi.",
      "pt": "Se o onibus sai as 7, nos chegamos as 8. Se o onibus esta atrasado, nos vamos pegar um taxi."
    },
    {
      "en": "If you press this button, the machine starts. If you press it again, the machine will stop.",
      "pt": "Se voce aperta este botao, a maquina liga. Se voce aperta de novo, a maquina vai parar."
    },
    {
      "en": "If the client sends the file today, we finish the report. If the client does not send it, we will ask for help.",
      "pt": "Se o cliente manda o arquivo hoje, nos terminamos o relatorio. Se o cliente nao manda, nos vamos pedir ajuda."
    },
    {
      "en": "If you have a ticket, you enter the museum. If you buy one now, you will enter before noon.",
      "pt": "Se voce tem um ingresso, voce entra no museu. Se voce compra agora, voce vai entrar antes do meio dia."
    },
    {
      "en": "If the phone vibrates, someone calls you. If it rings now, I will answer it.",
      "pt": "Se o celular vibra, uma pessoa liga para voce. Se toca agora, eu vou atender."
    },
    {
      "en": "If you take medicine, you feel better. If the pain is strong, you will see a doctor.",
      "pt": "Se voce toma medicamento, voce se sente melhor. Se a dor fica forte, voce vai ver um medico."
    },
    {
      "en": "If you practice English every day, your skills improve. If you practice this week, you will speak better in class.",
      "pt": "Se voce pratica ingles todo dia, suas habilidades melhoram. Se voce pratica esta semana, voce vai falar melhor na aula."
    },
    {
      "en": "If the price is low, people buy more. If the price drops tomorrow, we will buy it.",
      "pt": "Se o valor esta baixo, as pessoas compram mais. Se o valor cai amanha, nos vamos comprar."
    },
    {
      "en": "If the meeting starts at 9, we need to be there. If it starts early, we will join online.",
      "pt": "Se a reuniao inicia as 9, nos precisamos estar ali. Se ela inicia mais cedo, nos vamos entrar online."
    },
    {
      "en": "If you do not bring your passport, you cannot travel. If you lose it, you will go to the embassy.",
      "pt": "Se voce nao traz o passaporte, voce nao pode viajar. Se voce perde, voce vai para a embaixada."
    }
  ],
  "diaadia": [
    {
      "contexto": "No trabalho, voce fala com um colega. A frase usa condicao e resultado.",
      "en": "If the boss asks for a report, I send it. If the boss asks now, I will send it in one hour.",
      "pt": "Se o chefe pede um relatorio, eu envio. Se ele pede agora, eu vou enviar em uma hora."
    },
    {
      "contexto": "Em uma viagem, voce fala com um guia. A frase usa condicao real.",
      "en": "If you miss the train, you take another one. If you miss it tomorrow, you will wait for the next train.",
      "pt": "Se voce perde o trem, voce pega outro. Se voce perde amanha, voce espera o proximo trem."
    },
    {
      "contexto": "No WhatsApp, voce responde um amigo. A frase usa will para futuro.",
      "en": "If a friend sends a message, I reply. If I am busy, I will reply later.",
      "pt": "Se um amigo manda uma mensagem, eu respondo. Se estou ocupado, eu vou responder depois."
    },
    {
      "contexto": "Em uma reuniao, voce fala com o time. A frase usa condicao e resultado.",
      "en": "If the meeting ends early, we go back to work. If the client joins, we will present the plan.",
      "pt": "Se a reuniao acaba cedo, nos voltamos ao trabalho. Se o cliente entra, nos vamos apresentar o plano."
    },
    {
      "contexto": "Nas compras, voce pergunta o valor. A frase usa condicao real.",
      "en": "If the item is on sale, I buy it. If it is too expensive, I will look for another store.",
      "pt": "Se o item esta barato, eu compro. Se esta caro, eu vou procurar outra loja."
    },
    {
      "contexto": "Na saude, voce fala com o medico. A frase usa condicao e resultado.",
      "en": "If you have a fever, you rest at home. If the fever continues, you will call the clinic.",
      "pt": "Se voce tem febre, voce descansa em casa. Se a febre continua, voce vai ligar para a clinica."
    },
    {
      "contexto": "No estudo, voce faz um exercicio. A frase usa condicao real.",
      "en": "If you review the lesson, you remember it. If you review tonight, you will do well on the test.",
      "pt": "Se voce revisa a licao, voce lembra dela. Se voce revisa hoje, voce vai se sair bem na prova."
    }
  ],
  "vocabulario": [
    {
      "en": "if",
      "pt": "se",
      "exemplo": "The word if introduces a condition. The word if is common in zero and first conditional sentences."
    },
    {
      "en": "will",
      "pt": "vai",
      "exemplo": "The word will talks about a future result. It is useful in first conditional sentences."
    },
    {
      "en": "condition",
      "pt": "condicao",
      "exemplo": "A condition is the part that starts with if. The condition sets a rule or a possible situation."
    },
    {
      "en": "result",
      "pt": "resultado",
      "exemplo": "A result is what happens after the condition. The result can be a fact or a future action."
    },
    {
      "en": "fact",
      "pt": "fato",
      "exemplo": "A fact is something true or regular. Zero conditional often expresses facts and general truths."
    },
    {
      "en": "possible",
      "pt": "possivel",
      "exemplo": "A possible situation is something that may happen. First conditional talks about real future possibilities."
    },
    {
      "en": "rule",
      "pt": "regra",
      "exemplo": "A rule is something that always happens. We use zero conditional for rules and habits."
    },
    {
      "en": "plan",
      "pt": "plano",
      "exemplo": "A plan is a future decision. First conditional can show a plan after a condition."
    },
    {
      "en": "warning",
      "pt": "aviso",
      "exemplo": "A warning tells someone about a danger. First conditional can give a warning."
    },
    {
      "en": "chance",
      "pt": "chance",
      "exemplo": "A chance is a possibility. First conditional can talk about a real chance."
    },
    {
      "en": "future",
      "pt": "futuro",
      "exemplo": "The future is time after now. First conditional uses future meaning with will."
    },
    {
      "en": "present",
      "pt": "presente",
      "exemplo": "The present is time now. Zero and first conditional use present tense after if."
    }
  ],
  "erros": [
    {
      "errado": "If it will rain, the ground gets wet. Se vai chover, o solo fica molhado.",
      "certo": "If it rains, the ground gets wet. Se chove, o solo fica molhado.",
      "porque": "This is a zero conditional fact. The if clause uses present simple."
    },
    {
      "errado": "If I will have time, I will call you. Se eu terei tempo, eu vou ligar para voce.",
      "certo": "If I have time, I will call you. Se eu tiver tempo, eu vou ligar para voce.",
      "porque": "In a first conditional, the if clause uses present simple. The result clause uses will for a future action."
    },
    {
      "errado": "If you mix red and blue you get purple. Se voce mistura vermelho e azul, fica roxo.",
      "certo": "If you mix red and blue, you get purple. Se voce mistura vermelho e azul, fica roxo.",
      "porque": "A comma after the if clause makes the sentence clearer. It helps the reader hear the natural pause."
    },
    {
      "errado": "If people eat too much, they would get fat. Se pessoas comem demais, elas ficariam gordas.",
      "certo": "If people eat too much, they get fat. Se pessoas comem demais, elas ficam gordas.",
      "porque": "Zero conditional describes a general result. It uses present simple in both clauses."
    },
    {
      "errado": "If I win the lottery, I would travel. Se eu ganho a loteria, eu viajaria.",
      "certo": "If I win the lottery, I will travel. Se eu ganho a loteria, eu vou viajar.",
      "porque": "First conditional is for a real future possibility. Use will in the result clause, not would."
    },
    {
      "errado": "If he study hard, he will pass. Se ele estuda muito, ele vai passar.",
      "certo": "If he studies hard, he will pass. Se ele estuda muito, ele vai passar.",
      "porque": "The present simple needs third person s with he, she, or it. This is a common agreement error."
    },
    {
      "errado": "You study hard, you will pass. Voce estuda muito, voce vai passar.",
      "certo": "If you study hard, you will pass. Se voce estuda muito, voce vai passar.",
      "porque": "A condition needs if or unless before the condition clause. Without it, the sentence is not a conditional."
    }
  ],
  "contraste": "Zero conditional is for facts, as in If you heat water, it boils - Se voce aquece agua, ela ferve. First conditional is for real future possibilities, as in If it rains tomorrow, I will stay home - Se chover amanha, eu vou ficar em casa. Second conditional is for unreal situations, as in If I had money, I would travel - Se eu tivesse dinheiro, eu viajaria. Do not mix these structures because each one has a different meaning.",
  "pronuncia": "The word if is short and often weak in natural speech. The condition clause usually has a small pause before the result clause. The word will can sound quick and light before a main verb.",
  "resumo": [
    "Zero conditional is for facts. It uses present simple in both clauses.",
    "First conditional is for real future situations. It uses present simple after if and will in the result.",
    "Do not use will in the if clause. That rule protects the basic meaning.",
    "Use a comma when if comes first. The pause makes the sentence easier."
  ],
  "checklist": [
    "Can I use present simple after if in a zero conditional? This is the basic rule.",
    "Can I use will only in the result clause of a first conditional? This keeps the future meaning clear.",
    "Can I add a comma when the if clause comes first? This improves readability.",
    "Can I choose the correct conditional for facts or real future? This helps me speak clearly.",
    "Can I avoid would in first conditional? This prevents confusion with second conditional."
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000505';

commit;
