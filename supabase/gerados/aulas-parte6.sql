begin;

update public.lessons set teach_content = $aula${
  "objetivo": "The student will learn how to talk about past habits with used to. The student will learn how to give simple opinions about changes. The student will practice short answers and polite reasons. The student will connect past habits with present opinions.",
  "situacao": "Lucas and Ana meet in a cafe (Lucas e Ana se encontram em um cafe). Lucas says that he used to play football every day (Lucas diz que ele jogava futebol todos os dias). Ana says that she does not play football now (Ana diz que ela nao joga futebol agora). Lucas says that he prefers walking because it is easy (Lucas diz que ele prefere caminhar porque e facil). Ana agrees and says that the city is better for walking (Ana concorda e diz que a cidade e melhor para caminhar).",
  "regra": "Use used to for past habits that are not true now. Use it for repeated actions in the past. Do not use it for one past event. Do not confuse used to with be used to. In Portuguese, used to is similar to antes eu or eu costumava. The form used to does not change for I, you, he, or they. For negative, use did not use to and the base verb. For questions, use Did subject use to and the base verb. Give opinions with I think that and because to defend your point of view.",
  "formula": "used to + verb | did not use to + verb | Did + subject + use to + verb | Yes, subject did | No, subject did not | I think that + reason",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "Choose used to for repeated past habits (escolha used to para habitos passados repetidos). Choose did not use to for habits that stopped (escolha did not use to para habitos que pararam). Choose Did subject use to for questions (escolha Did subject use to para perguntas)."
    },
    {
      "titulo": "Afirmativa",
      "texto": "I used to play football every day (Eu jogava futebol todos os dias). She used to read before bed (Ela lia antes de dormir). They used to live in a small town (Eles moravam em uma cidade pequena)."
    },
    {
      "titulo": "Negativa",
      "texto": "I did not use to drink coffee (Eu nao costumava beber cafe). He did not use to study at night (Ele nao costumava estudar a noite). We did not use to go out on Sundays (Nos nao saiamos aos domingos)."
    },
    {
      "titulo": "Pergunta",
      "texto": "Did you use to swim in the sea (Voce costumava nadar no mar)? Did she use to like school (Ela gostava da escola)? Did they use to play here (Eles jogavam aqui)?"
    },
    {
      "titulo": "Resposta curta",
      "texto": "Yes, I did (Sim, eu fazia). No, I did not (Nao, eu nao fazia). Yes, she did (Sim, ela fazia)."
    }
  ],
  "tabela": {
    "colunas": [
      "Forma",
      "English",
      "Portuguese",
      "Example"
    ],
    "linhas": [
      [
        "Afirmativa",
        "I used to play",
        "Eu jogava",
        "I used to play football (Eu jogava futebol)"
      ],
      [
        "Negativa",
        "I did not use to play",
        "Eu nao jogava",
        "She did not use to study (Ela nao estudava)"
      ],
      [
        "Pergunta",
        "Did you use to play",
        "Voce jogava",
        "Did they use to swim (Eles costumavam nadar)"
      ],
      [
        "Resposta curta",
        "Yes, I did",
        "Sim, eu fazia",
        "No, I did not (Nao, eu nao fazia)"
      ],
      [
        "Opiniao",
        "I think that",
        "Na minha opiniao",
        "I think that walking is good (Na minha opiniao caminhar e bom)"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I used to arrive late at work. I think that was bad because it made my team wait.",
      "pt": "Eu costumava chegar atrasado no trabalho. Eu acho que era ruim porque fazia minha equipe esperar."
    },
    {
      "en": "She used to take photos on every trip. In my opinion, it is nice because she keeps memories.",
      "pt": "Ela costumava tirar fotos em toda viagem. Na minha opiniao, isso e bom porque ela guarda lembrancas."
    },
    {
      "en": "We used to answer WhatsApp messages quickly. I believe it is better now because we have more focus.",
      "pt": "Nos costumavamos responder mensagens no WhatsApp rapidamente. Eu acredito que agora e melhor porque temos mais foco."
    },
    {
      "en": "He used to stay silent in meetings. I think it was a problem because the team lost his ideas.",
      "pt": "Ele costumava ficar calado nas reunioes. Eu acho que era um problema porque a equipe perdia as ideias dele."
    },
    {
      "en": "They used to compare prices before shopping. I believe this habit saves money because it avoids bad choices.",
      "pt": "Eles costumavam comparar precos antes das compras. Eu acredito que esse habito economiza dinheiro porque evita escolhas ruins."
    },
    {
      "en": "I used to eat fast food every day. In my opinion, it was unhealthy because it made me tired.",
      "pt": "Eu costumava comer fast food todos os dias. Na minha opiniao, era pouco saudavel porque me deixava cansado."
    },
    {
      "en": "You used to study at the library. I think it helped you because the place was quiet.",
      "pt": "Voce costumava estudar na biblioteca. Eu acho que isso ajudava porque o lugar era silencioso."
    },
    {
      "en": "My mother used to make soup on cold nights. I believe it is comforting because it warms the family.",
      "pt": "Minha mae costumava fazer sopa em noites frias. Eu acredito que isso e reconfortante porque aquece a familia."
    },
    {
      "en": "I did not use to like coffee. Now I think it is useful because it helps me wake up.",
      "pt": "Eu nao costumava gostar de cafe. Agora eu acho que ele e util porque me ajuda a acordar."
    },
    {
      "en": "Did you use to ride a bike to school? I think it was healthy because it gave you daily exercise.",
      "pt": "Voce costumava andar de bicicleta para a escola? Eu acho que era saudavel porque dava exercicio diario."
    },
    {
      "en": "We used to play soccer after class. In my opinion, it built teamwork because everyone needed to cooperate.",
      "pt": "Nos costumavamos jogar futebol depois da aula. Na minha opiniao, isso criava trabalho em equipe porque todos precisavam cooperar."
    },
    {
      "en": "He used to forget his keys. I believe it is better now because he uses a simple routine.",
      "pt": "Ele costumava esquecer as chaves. Eu acredito que agora e melhor porque ele usa uma rotina simples."
    },
    {
      "en": "They did not use to drink much water. I think it was risky because it affected their health.",
      "pt": "Eles nao costumavam beber muita agua. Eu acho que era perigoso porque afetava a saude deles."
    },
    {
      "en": "I used to watch news on TV. Now I read online, and I think it is faster because I can choose sources.",
      "pt": "Eu costumava assistir noticias na TV. Agora eu leio online, e acho que e mais rapido porque posso escolher fontes."
    }
  ],
  "diaadia": [
    {
      "contexto": "Work situation: You talk with a coworker about old habits. You explain how your routine changed.",
      "en": "I used to check emails after work. I think it is better now because I rest more.",
      "pt": "Eu costumava verificar e-mails depois do trabalho. Eu acho que agora e melhor porque descanso mais."
    },
    {
      "contexto": "Travel situation: You describe a past trip habit to a friend. You give an opinion about why it was useful.",
      "en": "We used to plan every hour of the trip. In my opinion, it was stressful because we could not relax.",
      "pt": "Nos costumavamos planejar cada hora da viagem. Na minha opiniao, era estressante porque nao podiamos relaxar."
    },
    {
      "contexto": "WhatsApp situation: You explain why you do not answer quickly now. You ask a friend about an old habit.",
      "en": "Did you use to send many messages every day? I think it was fun, but now I prefer short chats.",
      "pt": "Voce costumava enviar muitas mensagens todos os dias? Eu acho que era divertido, mas agora prefiro conversas curtas."
    },
    {
      "contexto": "Meeting situation: You give feedback about past meeting habits. You recommend a better routine.",
      "en": "He used to interrupt people during meetings. I believe that was bad because it made colleagues feel ignored.",
      "pt": "Ele costumava interromper pessoas durante as reunioes. Eu acredito que era ruim porque fazia os colegas se sentirem ignorados."
    },
    {
      "contexto": "Shopping situation: You compare old and new habits. You give a reason for your opinion.",
      "en": "I used to buy clothes without a list. Now I think planning is smart because it prevents waste.",
      "pt": "Eu costumava comprar roupas sem lista. Agora eu acho que planejar e inteligente porque evita desperdicio."
    },
    {
      "contexto": "Health situation: You talk with a doctor about a past habit. You explain why you changed it.",
      "en": "I did not use to sleep eight hours. I think it is important now because my body feels stronger.",
      "pt": "Eu nao costumava dormir oito horas. Eu acho que agora e importante porque meu corpo fica mais forte."
    },
    {
      "contexto": "Study situation: You discuss old study habits with a classmate. You give a reason for a new opinion.",
      "en": "We used to study only before exams. I believe that was weak because we forgot the content quickly.",
      "pt": "Nos costumavamos estudar apenas antes das provas. Eu acredito que era fraco porque esqueciamos o conteudo rapidamente."
    }
  ],
  "vocabulario": [
    {
      "en": "used to: This expression talks about past habits. It shows that something does not happen now.",
      "pt": "costumava: Esta expressao fala de habitos passados. Ela mostra que algo nao acontece agora.",
      "exemplo": "I used to eat candy every day. I stopped because I wanted a healthier routine. Eu costumava comer doces todos os dias. Parei porque queria uma rotina mais saudavel."
    },
    {
      "en": "habit: This word means a repeated action. It can be good or bad depending on the result.",
      "pt": "habito: Esta palavra significa uma acao repetida. Ela pode ser boa ou ruim dependendo do resultado.",
      "exemplo": "Reading before bed is a good habit. It helps me relax after a long day. Ler antes de dormir e um bom habito. Isso me ajuda a relaxar depois de um dia longo."
    },
    {
      "en": "opinion: This word means what you think about something. You can give reasons to support it.",
      "pt": "opiniao: Esta palavra significa o que voce pensa sobre algo. Voce pode dar razoes para apoiar essa ideia.",
      "exemplo": "My opinion is that early meetings are hard. I need more time to wake up. Minha opiniao e que reunioes cedo sao dificeis. Preciso de mais tempo para acordar."
    },
    {
      "en": "because: This word introduces a reason. It connects an opinion to an explanation.",
      "pt": "porque: Esta palavra apresenta uma razao. Ela liga uma opiniao a uma explicacao.",
      "exemplo": "I think this rule is fair because it protects everyone. It makes the office safer. Eu acho que essa regra e justa porque protege todos. Isso deixa o escritorio mais seguro."
    },
    {
      "en": "routine: This word means a regular way to do things. It can help people save time.",
      "pt": "rotina: Esta palavra significa uma forma regular de fazer coisas. Ela pode ajudar pessoas a economizar tempo.",
      "exemplo": "I used to have a busy routine. Now I plan my tasks to reduce stress. Eu costumava ter uma rotina agitada. Agora planejo minhas tarefas para reduzir o estresse."
    },
    {
      "en": "change: This word means to make something different. It can be positive or negative.",
      "pt": "mudanca: Esta palavra significa tornar algo diferente. Ela pode ser positiva ou negativa.",
      "exemplo": "I changed my study routine because I wanted better results. I feel more confident now. Eu mudei minha rotina de estudo porque queria melhores resultados. Agora me sinto mais confiante."
    },
    {
      "en": "remember: This word means to bring a past event to your mind. It is often used with memories.",
      "pt": "lembrar: Esta palavra significa trazer um evento passado a sua mente. Ela e comum com memorias.",
      "exemplo": "I remember that we used to walk to school. It was simple and fun. Eu lembro que nos costumavamos andar para a escola. Era simples e divertido."
    },
    {
      "en": "avoid: This word means to stay away from something. It is useful when you describe risks.",
      "pt": "evitar: Esta palavra significa ficar longe de algo. Ela e util quando voce descreve riscos.",
      "exemplo": "I avoid buying food without a list. This habit helps me save money. Eu evito comprar comida sem lista. Esse habito me ajuda a economizar dinheiro."
    },
    {
      "en": "benefit: This word means a positive result. You can use it to support an opinion.",
      "pt": "beneficio: Esta palavra significa um resultado positivo. Voce pode usar essa palavra para apoiar uma opiniao.",
      "exemplo": "The benefit of sleeping well is more energy. It helps me focus at work. O beneficio de dormir bem e mais energia. Isso me ajuda a focar no trabalho."
    },
    {
      "en": "risk: This word means a possible danger. It can explain why a habit is bad.",
      "pt": "risco: Esta palavra significa um perigo possivel. Ela pode explicar por que um habito e ruim.",
      "exemplo": "Staying up late carries a risk for health. It can make you tired the next day. Ficar acordado ate tarde traz um risco para a saude. Isso pode deixar voce cansado no dia seguinte."
    },
    {
      "en": "compare: This word means to look at similarities and differences. It helps you evaluate choices.",
      "pt": "comparar: Esta palavra significa observar semelhancas e diferencas. Ela ajuda a avaliar escolhas.",
      "exemplo": "I compare prices before I shop. I think it is useful because it saves money. Eu comparo precos antes de comprar. Acho isso util porque economiza dinheiro."
    },
    {
      "en": "explain: This word means to make something clear. It is important when you give reasons.",
      "pt": "explicar: Esta palavra significa tornar algo claro. Ela e importante quando voce da razoes.",
      "exemplo": "I used to feel shy, but I explain my ideas now. It helps me work in meetings. Eu costumava me sentir timido, mas agora explico minhas ideias. Isso me ajuda a trabalhar em reunioes."
    }
  ],
  "erros": [
    {
      "errado": "I am used to wake up early. Eu estou acostumado a acordar cedo.",
      "certo": "I used to wake up early. Antigamente eu acordava cedo.",
      "porque": "Used to describes a past habit that is finished now. Be used to describes being familiar with something."
    },
    {
      "errado": "I used to like football now. Eu ainda gosto de futebol agora.",
      "certo": "I like football now. Eu gosto de futebol agora.",
      "porque": "Used to refers to a habit or state that ended in the past. It is not correct for a present habit or current taste."
    },
    {
      "errado": "I used to went to school by car. Antigamente eu ia de carro para a escola.",
      "certo": "I used to go to school by car. Antigamente eu ia de carro para a escola.",
      "porque": "After used to, the main verb stays in the base form. The past meaning is already on the expression used to."
    },
    {
      "errado": "I did not used to like fish. Eu quase nunca gostava de peixe.",
      "certo": "I did not use to like fish. Eu quase nunca gostava de peixe.",
      "porque": "In the negative, did not is the past marker. Use the base form use after did not."
    },
    {
      "errado": "Did you used to play football? Jogava futebol antes?",
      "certo": "Did you use to play football? Jogava futebol antes?",
      "porque": "In questions, did carries the past tense. The verb after you should be the base form use."
    },
    {
      "errado": "I think sport is good. Eu acho o esporte bom.",
      "certo": "I think sport is good because it helps me feel strong. Eu acho o esporte bom porque ele me faz sentir forte.",
      "porque": "An opinion is stronger when you add a reason. Because connects your idea to a clear explanation."
    },
    {
      "errado": "I used to visit Paris in 2019. Eu visitei Paris em 2019.",
      "certo": "I visited Paris in 2019. Eu visitei Paris em 2019.",
      "porque": "Used to is for repeated past habits or states. It is not for a single completed trip."
    }
  ],
  "contraste": "Used to talks about past habits that are finished now. It is different from be used to, which talks about being familiar with something. You use used to with the base verb, but you use be used to with a noun or ing form. This contrast helps you avoid mixing past habits with present comfort.",
  "pronuncia": "Used to often sounds like yusta to in natural speech. The final d can disappear when a consonant follows. The stress falls on the first word, so say USED to play tennis.",
  "resumo": [
    "Used to describes finished past habits.",
    "It needs the base verb after used to.",
    "Use did not use to for negatives.",
    "Add because to defend your opinion."
  ],
  "checklist": [
    "Can I say what I used to do every day?",
    "Can I make a negative sentence with did not use to?",
    "Can I ask a question with did you use to?",
    "Can I explain my opinion with because?",
    "Can I avoid using used to for present habits?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000510';

update public.lessons set teach_content = $aula${
  "objetivo": "This lesson shows how to use the past perfect to place one past event before another past event. It helps you tell a story with a clear time order. It also helps you avoid confusion when two actions happened in the past.",
  "situacao": "Last night I had cooked dinner before my friend arrived, and the Portuguese is Ontem a noite eu tinha cozinhado o jantar antes de meu amigo chegar. I had set the table, but she had not called me yet, and the Portuguese is Eu tinha posto a mesa, mas ela nao tinha ligado para mim ainda. When she came in, she said that she had missed the bus, and the Portuguese is Quando ela entrou, ela disse que tinha perdido o onibus. I understood that the cooking and setting happened before her arrival, and the Portuguese is Eu entendi que cozinhar e por a mesa aconteceram antes da chegada dela. The past perfect made the order clear without extra words, and the Portuguese is O passado perfeito tornou a ordem clara sem palavras extras.",
  "regra": "The past perfect uses had plus the past participle to show the earlier past action. The simple past uses the normal past form for the later past action. In Portuguese, this idea often appears with tinha plus the past participle, so the logic is similar. When you say I had eaten before I went out, the Portuguese is Eu tinha comido antes de sair. In that sentence, the eating happened first and the going out happened second. The word before can help, but the past perfect gives a stronger and clearer time marker. If you use only simple past, the listener may need to guess the order, and the story can feel confusing. If you use the past perfect for the first event and simple past for the second event, the narration becomes precise.",
  "formula": "Formula: Subject + had + past participle for the first past event. Use simple past for the second past event. This formula helps you sequence two past actions clearly.",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "Choose had plus the past participle for the action that happened first in the past. Choose simple past for the action that happened second, as in I went to school after I had eaten, and the Portuguese is Eu fui para a escola depois de ter comido. This choice makes the time order clear for the listener."
    },
    {
      "titulo": "Afirmativa",
      "texto": "Use subject plus had plus past participle to state that the first past action was complete before the second past action. Example: She had written the letter before she sent it, and the Portuguese is Ela tinha escrito a carta antes de enviar. This form tells the reader that writing happened first and sending happened second."
    },
    {
      "titulo": "Negativa",
      "texto": "Use had not plus past participle to say that the first past action did not happen before the second past action. Example: They had not seen the film when I called them, and the Portuguese is Eles nao tinham visto o filme quando eu liguei para eles. This form makes the negative earlier action clear and keeps the story order precise."
    },
    {
      "titulo": "Pergunta",
      "texto": "Start the question with had plus subject plus past participle to ask about the earlier past action. Example: Had you finished the report before the meeting started, and the Portuguese is Voce tinha terminado o relatorio antes da reuniao comecar. This form invites a yes or no answer and shows that the first action may have happened before the second action."
    },
    {
      "titulo": "Resposta curta",
      "texto": "Answer yes with yes plus subject plus had to confirm the earlier past action. Answer no with no plus subject plus had not to deny the earlier past action. Example: Yes, I had, and No, I had not, and the Portuguese is Sim, eu tinha, and Nao, eu nao tinha."
    }
  ],
  "tabela": {
    "colunas": [
      "English",
      "Portuguese",
      "Time order"
    ],
    "linhas": [
      [
        "I had left before she arrived. This shows that leaving happened first.",
        "Eu tinha partido antes de ela chegar. Isso mostra que a partida veio primeiro.",
        "The first action is to leave. The second action is to arrive."
      ],
      [
        "She had written the letter before she sent it. This shows that writing happened first.",
        "Ela tinha escrito a carta antes de enviar. Isso mostra que a escrita veio primeiro.",
        "The first action is to write. The second action is to send."
      ],
      [
        "They had not seen the film when I called them. This shows that seeing did not happen before calling.",
        "Eles nao tinham visto o filme quando eu liguei para eles. Isso mostra que ver nao aconteceu antes de ligar.",
        "The negative earlier action is to see. The later action is to call."
      ],
      [
        "Had you finished the report before the meeting started? This asks whether finishing happened first.",
        "Voce tinha terminado o relatorio antes da reuniao comecar? Isso pergunta se terminar veio primeiro.",
        "The first action is to finish. The second action is to start."
      ],
      [
        "You can answer yes with Yes, I had or no with No, I had not. This gives a short answer about the earlier action.",
        "Voce pode responder sim com Sim, eu tinha ou nao com Nao, eu nao tinha. Isso da uma resposta curta sobre o evento anterior.",
        "Yes confirms the earlier action. No denies the earlier action."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "By the time I arrived, the meeting had started.",
      "pt": "Quando eu cheguei, a reuniao ja tinha comecado."
    },
    {
      "en": "She had already eaten before we called her.",
      "pt": "Ela ja tinha comido antes de nos ligarmos."
    },
    {
      "en": "We had finished the report before the boss asked for it.",
      "pt": "Nos ja tinhamos terminado o relatorio antes de o chefe pedir."
    },
    {
      "en": "He had booked the hotel before he saw the price.",
      "pt": "Ele tinha reservado o hotel antes de ver o preco."
    },
    {
      "en": "I had saved the document before my computer crashed.",
      "pt": "Eu tinha salvado o documento antes de o computador travar."
    },
    {
      "en": "They had left the office before it started to rain.",
      "pt": "Eles tinham saido do escritorio antes de comecar a chover."
    },
    {
      "en": "You had already learned the basics before the class began.",
      "pt": "Voce ja tinha aprendido o basico antes de a aula comecar."
    },
    {
      "en": "After I had checked the email, I replied to the client.",
      "pt": "Depois que eu tinha verificado o email, eu respondi ao cliente."
    },
    {
      "en": "She had taken the medicine before she felt better.",
      "pt": "Ela tinha tomado o remedio antes de se sentir melhor."
    },
    {
      "en": "We had bought the tickets before the show sold out.",
      "pt": "Nos ja tinhamos comprado os ingressos antes de o show esgotar."
    },
    {
      "en": "He had studied English for two years before he moved to Canada.",
      "pt": "Ele tinha estudado ingles por dois anos antes de se mudar para o Canada."
    },
    {
      "en": "I had sent the message before they read it.",
      "pt": "Eu tinha enviado a mensagem antes de eles lerem."
    },
    {
      "en": "They had already paid the bill when the waiter came.",
      "pt": "Eles ja tinham pago a conta quando o atendente chegou."
    },
    {
      "en": "She had forgotten the keys before she realized it.",
      "pt": "Ela tinha esquecido as chaves antes de perceber."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "I had completed the task before my manager checked it.",
      "pt": "Eu tinha completado a tarefa antes de meu gerente verificar."
    },
    {
      "contexto": "viagem",
      "en": "We had packed our bags before the taxi arrived.",
      "pt": "Nos tinhamos feito as malas antes de o taxi chegar."
    },
    {
      "contexto": "WhatsApp",
      "en": "She had read the message before she replied.",
      "pt": "Ela tinha lido a mensagem antes de responder."
    },
    {
      "contexto": "reuniao",
      "en": "They had prepared the slides before the clients entered.",
      "pt": "Eles tinham preparado os slides antes de os clientes entrarem."
    },
    {
      "contexto": "compras",
      "en": "I had compared the prices before I bought the phone.",
      "pt": "Eu tinha comparado os precos antes de comprar o celular."
    },
    {
      "contexto": "saude",
      "en": "He had taken his medicine before he felt dizzy.",
      "pt": "Ele tinha tomado o remedio antes de sentir tontura."
    },
    {
      "contexto": "estudo",
      "en": "We had reviewed the notes before the exam started.",
      "pt": "Nos tinhamos revisado as notas antes de o exame comecar."
    }
  ],
  "vocabulario": [
    {
      "en": "by the time",
      "pt": "ate o momento em que",
      "exemplo": "By the time I woke up, my brother had left. Ate o momento em que eu acordei, meu irmao tinha saido."
    },
    {
      "en": "already",
      "pt": "ja",
      "exemplo": "She had already finished the work. Ela ja tinha terminado o trabalho."
    },
    {
      "en": "before",
      "pt": "antes de",
      "exemplo": "He had left before we arrived. Ele tinha saido antes de nos chegarmos."
    },
    {
      "en": "after",
      "pt": "depois de",
      "exemplo": "After I had eaten, I went for a walk. Depois que eu tinha comido, eu fui passear."
    },
    {
      "en": "when",
      "pt": "quando",
      "exemplo": "When the teacher arrived, the students had already left. Quando a professora chegou, os alunos ja tinham saido."
    },
    {
      "en": "finish",
      "pt": "terminar",
      "exemplo": "We had finished the project before Friday. Nos tinhamos terminado o projeto antes de sexta."
    },
    {
      "en": "start",
      "pt": "comecar",
      "exemplo": "The movie had started before we bought tickets. O filme tinha comecado antes de nos comprarmos ingressos."
    },
    {
      "en": "leave",
      "pt": "sair",
      "exemplo": "They had left the house before it rained. Eles tinham saido da casa antes de chover."
    },
    {
      "en": "arrive",
      "pt": "chegar",
      "exemplo": "I had arrived before the meeting started. Eu tinha chegado antes de a reuniao comecar."
    },
    {
      "en": "book",
      "pt": "reservar",
      "exemplo": "She had booked the flight before the price changed. Ela tinha reservado o voo antes de o preco mudar."
    },
    {
      "en": "pay",
      "pt": "pagar",
      "exemplo": "We had paid the invoice before the deadline. Nos tinhamos pago a fatura antes do prazo."
    },
    {
      "en": "forget",
      "pt": "esquecer",
      "exemplo": "He had forgotten his password before the login failed. Ele tinha esquecido a senha antes de o login falhar."
    }
  ],
  "erros": [
    {
      "errado": "I had went to the bank after I had bought bread. Sentido em portugues: Eu tinha ido ao banco depois de ter comprado pao.",
      "certo": "I had gone to the bank after I had bought bread. Traducao: Eu tinha ido ao banco depois de ter comprado pao.",
      "porque": "The auxiliary had must be followed by a past participle, not the base form. The past participle of go is gone, so the correct form is had gone."
    },
    {
      "errado": "I had got up and I had taken a shower before I left the house. Sentido em portugues: Eu me levantei e tomei banho antes de sair de casa.",
      "certo": "I got up and I took a shower before I left the house. Traducao: Eu me levantei e tomei banho antes de sair de casa.",
      "porque": "When the sequence is already clear with and or before, Past Perfect is not necessary. Use Past Simple for normal past actions unless you need to show an earlier past action."
    },
    {
      "errado": "Did you had finished your report before the meeting? Sentido em portugues: Voce tinha terminado seu relatorio antes da reuniao?",
      "certo": "Had you finished your report before the meeting? Traducao: Voce tinha terminado seu relatorio antes da reuniao?",
      "porque": "Past Perfect questions use had before the subject, not the auxiliary did. The auxiliary did is used for Past Simple questions, not for this structure."
    },
    {
      "errado": "I had seen that movie yesterday. Sentido em portugues: Eu tinha visto aquele filme ontem.",
      "certo": "I saw that movie yesterday. Traducao: Eu vi aquele filme ontem.",
      "porque": "Yesterday is a finished past time, so Past Simple is the natural choice. Past Perfect needs another past reference point, not just a simple past time marker."
    },
    {
      "errado": "I had lost my keys, so I cannot open the door now. Sentido em portugues: Eu tinha perdido minhas chaves, entao nao consigo abrir a porta agora.",
      "certo": "I have lost my keys, so I cannot open the door now. Traducao: Eu perdi minhas chaves, entao nao consigo abrir a porta agora.",
      "porque": "The result is relevant now, so Present Perfect is better for a past action with present effect. Past Perfect would move the loss further back before another past event."
    },
    {
      "errado": "I had been wait for two hours when she arrived. Sentido em portugues: Eu estava esperando havia duas horas quando ela chegou.",
      "certo": "I had been waiting for two hours when she arrived. Traducao: Eu estava esperando havia duas horas quando ela chegou.",
      "porque": "After had been, use the -ing form to build the Past Perfect Continuous. The verb wait must become waiting to show an ongoing action before another past event."
    },
    {
      "errado": "I had finished my homework before I had gone to bed. Sentido em portugues: Eu tinha terminado minha tarefa antes de ter ido para a cama.",
      "certo": "I had finished my homework before I went to bed. Traducao: Eu tinha terminado minha tarefa antes de ir para a cama.",
      "porque": "The word before already shows the order, so the later event should use Past Simple. Use Past Perfect only for the action that happened first in the past sequence."
    }
  ],
  "contraste": "The Past Perfect shows an action that happened before another past action. The Past Simple shows a finished action at a past time. Use Past Simple when the order is clear or there is only one past event. Use Past Perfect when you need to move the focus back in time.",
  "pronuncia": "The word had often sounds short and weak in fast speech. The past participle can carry the main stress, while had may be light. Do not stress every word, because the listener needs the content words.",
  "resumo": [
    "Past Perfect uses had plus past participle.",
    "It shows the first of two past events.",
    "Use it with words like before, after, when, and by.",
    "Do not use it for a single past action."
  ],
  "checklist": [
    "Did I use had plus a past participle?",
    "Did I mark which past event happened first?",
    "Did I avoid Past Perfect for a single past action?",
    "Did I use before, after, when, or by correctly?",
    "Can I explain the sequence to a listener?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000602';

update public.lessons set teach_content = $aula${
  "objetivo": "The objective is to talk about an unreal past and its imaginary consequence. You can express regret about a past decision. You can also criticise past choices politely with this structure.",
  "situacao": "Lucas did not study for the exam last week. He failed the exam and feels sorry now. If he had studied, he would have passed. His friend says he should have asked for help. Lucas says he regretted his choice. This scene uses a real past event and an imagined past result.",
  "regra": "In Portuguese, you may say Se eu tivesse estudado, eu teria passado. The Third Conditional has the same logic. It uses had plus past participle in the if clause. It uses would have plus past participle in the result clause. The past event is finished and untrue. The imagined result is also finished and untrue. This structure is different from the Second Conditional because it refers to the past, not the present. You can use could have or might have to make the criticism softer. It is important to keep both parts in the past perfect form and the perfect modal form.",
  "formula": "The formula is If plus subject plus had plus past participle, plus subject plus would have plus past participle. You can also use could have or might have in the result. The comma appears after the if clause when it comes first.",
  "passos": [
    {
      "titulo": "Choose the form",
      "texto": "First decide whether the condition clause comes before the result clause. Then write the condition clause with had plus past participle. Finally write the result clause with would have plus past participle."
    },
    {
      "titulo": "Affirmative",
      "texto": "Use If plus subject plus had plus past participle, subject plus would have plus past participle. For example, If I had known, I would have come. Se eu tivesse sabido, eu teria vindo."
    },
    {
      "titulo": "Negative",
      "texto": "Use had not plus past participle in the condition clause. Use would not have plus past participle in the result clause. For example, If she had not left, she would not have missed the train, and in Portuguese you can say Se ela nao tivesse saido, ela nao teria perdido o trem."
    },
    {
      "titulo": "Question",
      "texto": "Start with Had plus subject plus past participle. Then add would plus subject plus have plus past participle in the result clause. For example, Had you studied, would you have passed, or in Portuguese, Voce teria passado se tivesse estudado?"
    },
    {
      "titulo": "Short answer",
      "texto": "Use Yes, subject plus would have, or No, subject plus would not have. Do not repeat the full if clause in a short answer. For example, Yes, I would have, and in Portuguese, Sim, eu teria."
    }
  ],
  "tabela": {
    "colunas": [
      "English example and Portuguese translation",
      "Explanation"
    ],
    "linhas": [
      [
        "If she had called, she would have known. Se ela tivesse ligado, ela teria sabido.",
        "This sentence describes an unreal past condition. It shows a past event that did not happen and an imagined result."
      ],
      [
        "If he had not missed the bus, he would have arrived on time. Se ele nao tivesse perdido o onibus, ele teria chegado a tempo.",
        "This sentence uses a negative past condition. It explains how a different past choice could change a past result."
      ],
      [
        "Had they invited you, would you have gone? Eles teriam ido se tivessem convidado voce?",
        "This sentence asks about an unreal past situation. It uses inversion to form a Third Conditional question."
      ],
      [
        "If I had seen the message, I might have replied earlier. Se eu tivesse visto a mensagem, eu poderia ter respondido antes.",
        "This sentence uses might have for a softer imaginary result. It sounds less direct than would have."
      ],
      [
        "If I had prepared better, the meeting would not have failed. Se eu tivesse preparado melhor, a reuniao nao teria falhado.",
        "This sentence expresses regret and polite criticism. It refers to a completed past event that did not happen as imagined."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "If you had reviewed the email, you would have noticed the error. It is a polite way to point out a past mistake.",
      "pt": "Se voce tivesse revisado o e-mail, teria notado o erro. Isso e uma forma educada de apontar um erro passado."
    },
    {
      "en": "If I had left the office earlier, I would not have missed the last train. The delay was not your fault.",
      "pt": "Se eu tivesse saido do escritorio mais cedo, nao teria perdido o ultimo trem. O atraso nao foi culpa sua."
    },
    {
      "en": "If she had asked for help, she would have finished the task on time. She should not blame herself too much.",
      "pt": "Se ela tivesse pedido ajuda, teria concluido a tarefa no prazo. Ela nao deve se culpar demais."
    },
    {
      "en": "If we had booked the flight early, we would have paid less money. The price increased because of the late decision.",
      "pt": "Se a gente tivesse reservado o voo com antecedencia, teria pago menos dinheiro. O preco subiu por causa da decisao tardia."
    },
    {
      "en": "If you had taken the medicine, you would have felt better today. It is hard to know the result now.",
      "pt": "Se voce tivesse tomado o remedio, teria se sentido melhor hoje. Isso e dificil saber o resultado agora."
    },
    {
      "en": "If he had studied more, he would have passed the exam. He can try again in the next month.",
      "pt": "Se ele tivesse estudado mais, teria passado na prova. Ele pode tentar de novo no proximo mes."
    },
    {
      "en": "If they had sent the invoice, the client would not have complained. The problem was easy to avoid.",
      "pt": "Se eles tivessem enviado a fatura, o cliente nao teria reclamado. O problema era facil de evitar."
    },
    {
      "en": "If I had known about the traffic, I would have used another route. The meeting started without me.",
      "pt": "Se eu tivesse sabido sobre o transito, teria usado outra rota. A reuniao comecou sem mim."
    },
    {
      "en": "If she had saved money, she would have bought that laptop. It was a difficult choice at the time.",
      "pt": "Se ela tivesse economizado dinheiro, teria comprado aquele notebook. Foi uma escolha dificil na epoca."
    },
    {
      "en": "If we had checked the weather, we would have brought an umbrella. The picnic got very wet.",
      "pt": "Se a gente tivesse conferido o tempo, teria levado um guarda chuva. O picnic ficou muito molhado."
    },
    {
      "en": "If you had called me back, I would have helped you with the form. It is not too late to ask now.",
      "pt": "Se voce tivesse me ligado de volta, eu teria ajudado voce com o formulario. Ainda nao e tarde para pedir agora."
    },
    {
      "en": "If he had listened to the advice, he would not have lost the contract. That was a serious mistake.",
      "pt": "Se ele tivesse ouvido o conselho, nao teria perdido o contrato. Isso foi um erro serio."
    },
    {
      "en": "If I had arrived on time, I would have seen the presentation. It is okay to admit that now.",
      "pt": "Se eu tivesse chegado na hora, teria visto a apresentacao. Isso e bem admitir esse erro agora."
    },
    {
      "en": "If they had updated the system, the error would not have appeared. The team learned from that incident.",
      "pt": "Se eles tivessem atualizado o sistema, o erro nao teria aparecido. A equipe aprendeu com esse incidente."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "If you had sent the report earlier, the manager would have approved it. It is polite to use this structure when you discuss a past work problem.",
      "pt": "Se voce tivesse enviado o relatorio mais cedo, o gerente teria aprovado. Usar essa estrutura e educado quando voce fala de um problema passado no trabalho."
    },
    {
      "contexto": "viagem",
      "en": "If we had checked the passport, we would not have missed the flight. That trip could have been much less stressful.",
      "pt": "Se a gente tivesse conferido o passaporte, nao teria perdido o voo. Aquela viagem poderia ter sido muito menos estressante."
    },
    {
      "contexto": "WhatsApp",
      "en": "If you had replied to my message, I would not have worried. It is common to use this structure in informal chats.",
      "pt": "Se voce tivesse respondido a minha mensagem, eu nao teria me preocupado. Usar essa estrutura em conversas informais e comum."
    },
    {
      "contexto": "reuniao",
      "en": "If she had shared the agenda, we would have made a better decision. You can say this without sounding aggressive.",
      "pt": "Se ela tivesse compartilhado a pauta, a gente teria tomado uma decisao melhor. Voce pode dizer isso sem parecer agressivo."
    },
    {
      "contexto": "compras",
      "en": "If I had compared the prices, I would have saved more money. It is a good way to talk about a shopping mistake.",
      "pt": "Se eu tivesse comparado os precos, teria economizado mais dinheiro. Essa e uma boa forma de falar de um erro de compra."
    },
    {
      "contexto": "saude",
      "en": "If he had visited the doctor, he would have recovered faster. It is important to be kind when talking about health.",
      "pt": "Se ele tivesse visitado o medico, teria se recuperado mais rapido. Isso e importante ser gentil ao falar de saude."
    },
    {
      "contexto": "estudo",
      "en": "If you had read the text, you would have answered the question. This can help a student accept a past mistake.",
      "pt": "Se voce tivesse lido o texto, teria respondido a pergunta. Isso pode ajudar um aluno a aceitar um erro passado."
    }
  ],
  "vocabulario": [
    {
      "en": "regret",
      "pt": "Arrependimento. Isso e um sentimento ruim por algo no passado.",
      "exemplo": "She felt regret about the missed call. She said she would have answered if her phone had not been silent."
    },
    {
      "en": "blame",
      "pt": "Culpar. Isso e dizer que a pessoa tem responsabilidade pelo problema.",
      "exemplo": "Do not blame the team for one small error. If they had known, they would have fixed it quickly."
    },
    {
      "en": "apologize",
      "pt": "Pedir desculpas. Isso e dizer que voce errou e sente muito.",
      "exemplo": "He had to apologize for the late reply. If he had been honest, the client would not have been angry."
    },
    {
      "en": "postpone",
      "pt": "Adiar. Isso e mover algo para depois.",
      "exemplo": "They decided to postpone the meeting. If we had postponed it earlier, it would have been easier."
    },
    {
      "en": "cancel",
      "pt": "Cancelar. Isso e fazer algo nao acontecer.",
      "exemplo": "The company had to cancel the event. If we had canceled it before, we would have saved money."
    },
    {
      "en": "miss",
      "pt": "Perder. Isso e nao chegar a tempo ou nao pegar algo.",
      "exemplo": "I did not want to miss the bus. If I had left earlier, I would not have missed it."
    },
    {
      "en": "pass",
      "pt": "Passar. Isso e ter sucesso em um teste.",
      "exemplo": "She hoped to pass the course. If she had studied more, she would have passed it."
    },
    {
      "en": "fail",
      "pt": "Reprovar. Isso e nao ter sucesso em um teste.",
      "exemplo": "He did not want to fail the test. If he had reviewed the notes, he would not have failed."
    },
    {
      "en": "review",
      "pt": "Revisar. Isso e olhar algo de novo para corrigir.",
      "exemplo": "Please review the file before sending it. If you had reviewed it, you would have found the error."
    },
    {
      "en": "deadline",
      "pt": "Prazo. Isso e a data limite para terminar algo.",
      "exemplo": "The team missed the final deadline. If we had started earlier, we would have met the deadline."
    },
    {
      "en": "mistake",
      "pt": "Erro. Isso e algo errado que aconteceu.",
      "exemplo": "Everyone made a mistake in the report. If we had checked it, the mistake would not have happened."
    },
    {
      "en": "consequence",
      "pt": "Consequencia. Isso e o resultado de algo que aconteceu.",
      "exemplo": "The consequence was a long delay. If they had warned us, we would have avoided the consequence."
    }
  ],
  "erros": [
    {
      "errado": "If you would have asked me, I would have helped. (PT: Se voce tivesse perguntado, eu teria ajudado.)",
      "certo": "If you had asked me, I would have helped. (PT: Se voce tivesse perguntado, eu teria ajudado.)",
      "porque": "The if clause describes an unreal past condition. It needs past perfect, not would have."
    },
    {
      "errado": "If I had studied, I passed the exam. (PT: Se eu tivesse estudado, eu teria passado no exame.)",
      "certo": "If I had studied, I would have passed the exam. (PT: Se eu tivesse estudado, eu teria passado no exame.)",
      "porque": "The result clause must show an imaginary past consequence. It uses would have plus a past participle."
    },
    {
      "errado": "If I had studied, I would pass the exam. (PT: Se eu tivesse estudado, eu teria passado no exame.)",
      "certo": "If I had studied, I would have passed the exam. (PT: Se eu tivesse estudado, eu teria passado no exame.)",
      "porque": "This sentence mixes a past condition with a present result. A true third conditional needs would have plus past participle."
    },
    {
      "errado": "If I had known, I would have tell him. (PT: Se eu tivesse sabido, eu teria dito para ele.)",
      "certo": "If I had known, I would have told him. (PT: Se eu tivesse sabido, eu teria dito para ele.)",
      "porque": "The verb after have must be a past participle. Tell is base form, while told is past participle."
    },
    {
      "errado": "If I had went to Brazil, I would have learned Portuguese. (PT: Se eu tivesse ido ao Brasil, eu teria aprendido portugues.)",
      "certo": "If I had gone to Brazil, I would have learned Portuguese. (PT: Se eu tivesse ido ao Brasil, eu teria aprendido portugues.)",
      "porque": "The past participle of go is gone, not went. Went is simple past, not past perfect."
    },
    {
      "errado": "If I studied, I would have passed the exam. (PT: Se eu tivesse estudado, eu teria passado no exame.)",
      "certo": "If I had studied, I would have passed the exam. (PT: Se eu tivesse estudado, eu teria passado no exame.)",
      "porque": "Simple past in the if clause suggests a real or general condition. Third conditional needs past perfect for an unreal past condition."
    },
    {
      "errado": "If I had study, I would have passed the exam. (PT: Se eu tivesse estudado, eu teria passado no exame.)",
      "certo": "If I had studied, I would have passed the exam. (PT: Se eu tivesse estudado, eu teria passado no exame.)",
      "porque": "The if clause uses had plus a past participle. Study needs studied, not study, in past perfect."
    }
  ],
  "contraste": "The second conditional describes an unreal present or future situation. It uses if plus past simple and would plus base verb. The third conditional describes an unreal past situation. It uses if plus past perfect and would have plus past participle.",
  "pronuncia": "The phrase if I had can sound like if I ad in fast speech. The phrase would have can sound like would of, but write would have in formal English. The phrase had had can sound like had ad, so use careful rhythm to show the condition and result.",
  "resumo": [
    "Use third conditional for unreal past events.",
    "The if clause needs past perfect.",
    "The result clause needs would have plus past participle.",
    "It can express regret and polite criticism."
  ],
  "checklist": [
    "Can I identify an unreal past event? Check if the situation already happened.",
    "Can I use past perfect in the if clause? Remember had plus past participle.",
    "Can I use would have plus past participle in the result clause? Do not use would in the if clause.",
    "Can I avoid would in the if clause? Use had instead when talking about the past.",
    "Can I express regret politely? Think of an unreal past choice and its imaginary result."
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000603';

update public.lessons set teach_content = $aula${
  "objetivo": "This lesson teaches how to connect a past choice with a present situation. It also teaches how a present habit can explain a past result. You will use clear verb forms to show cause and effect across time.",
  "situacao": "Maria had a job in another city last year. She did not take the job because she wanted to stay near her family. Today she lives in a small apartment and works from home. She often thinks about the life she could have had. This situation is a mixed conditional because a past choice affects a present feeling.",
  "regra": "Mixed conditionals join two time frames in one sentence. A past condition can explain a present result, so use past perfect in the if clause and would plus base verb in the result clause. Example: If I had studied, I would be in London now. Translation: Se eu tivesse estudado, eu estaria em Londres agora. A present condition can explain a past result, so use simple past in the if clause and would have plus past participle in the result clause. Example: If I were organized, I would have passed the exam. Translation: Se eu fosse mais organizado, eu teria passado na prova. In Portuguese, the logic is similar, but the verb forms are often longer and less fixed. In English, the pattern is strict, so you must choose the correct time in each clause. This precision helps you link old choices to current feelings and current habits to old outcomes.",
  "formula": "If + past perfect, would + base verb. If + simple past, would have + past participle.",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "First, decide if the condition is past or present. Then decide if the result is present or past. This choice tells you which verb forms to use."
    },
    {
      "titulo": "afirmativa",
      "texto": "Use the correct past perfect in the if clause and would plus base verb in the main clause. Example: If I had studied, I would be in London now. Translation: Se eu tivesse estudado, eu estaria em Londres agora."
    },
    {
      "titulo": "negativa",
      "texto": "Place not after would in the main clause. Example: If she had called, I would not be sad. Translation: Se ela tivesse ligado, eu nao estaria triste."
    },
    {
      "titulo": "pergunta",
      "texto": "Move would before the subject to make a question. Example: If a person had saved money, would that person be happy now? Translation: Se uma pessoa tivesse guardado dinheiro, ela estaria feliz agora?"
    },
    {
      "titulo": "resposta curta",
      "texto": "Short answers use yes or no plus the subject and would. Example: Yes, I would, or No, I would not. Translation: Sim, eu estaria, ou Nao, eu nao estaria."
    }
  ],
  "tabela": {
    "colunas": [
      "Tipo",
      "Ingles",
      "Portugues"
    ],
    "linhas": [
      [
        "past condition + present result",
        "If I had studied, I would be in London now.",
        "Se eu tivesse estudado, eu estaria em Londres agora."
      ],
      [
        "present condition + past result",
        "If I were organized, I would have passed the exam.",
        "Se eu fosse mais organizado, eu teria passado na prova."
      ],
      [
        "negative form",
        "If she had called, I would not be sad.",
        "Se ela tivesse ligado, eu nao estaria triste."
      ],
      [
        "question form",
        "If a person had saved money, would that person be happy now?",
        "Se uma pessoa tivesse guardado dinheiro, ela estaria feliz agora?"
      ],
      [
        "short answer",
        "Yes, I would. No, I would not.",
        "Sim, eu estaria. Nao, eu nao estaria."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "This pattern links a past choice to a present situation. If I had chosen another career, I would be happier now.",
      "pt": "Este modelo liga uma escolha passada a uma situacao presente. Se eu tivesse escolhido outra carreira, eu estaria mais feliz agora."
    },
    {
      "en": "This sentence shows a past action and a present result. If she had taken the job, she would live in Lisbon now.",
      "pt": "Esta frase mostra uma acao passada e um resultado presente. Se ela tivesse aceito o trabalho, ela moraria em Lisboa agora."
    },
    {
      "en": "This pattern links a present state to a past result. If he were not afraid of flying, he would have joined us in Paris.",
      "pt": "Este modelo liga um estado presente a um resultado passado. Se ele nao tivesse medo de voar, ele teria se juntado a nos em Paris."
    },
    {
      "en": "This sentence uses a present fact to explain a past outcome. If she did not speak English, she would not have received that promotion.",
      "pt": "Esta frase usa um fato presente para explicar um resultado passado. Se ela nao falasse ingles, ela nao teria recebido aquela promocao."
    },
    {
      "en": "This pattern connects a past decision to a current benefit. If I had booked earlier, I would have a cheaper hotel now.",
      "pt": "Este modelo conecta uma decisao passada a um beneficio atual. Se eu tivesse reservado antes, eu teria um hotel mais barato agora."
    },
    {
      "en": "This sentence links a present personality trait to a past mistake. If he were more careful, he would not have made that mistake.",
      "pt": "Esta frase liga um traco presente de personalidade a um erro passado. Se ele fosse mais cuidadoso, ele nao teria cometido aquele erro."
    },
    {
      "en": "This pattern connects a past action to a present location. If we had left on time, we would be at the airport now.",
      "pt": "Este modelo conecta uma acao passada a uma localizacao presente. Se nos tivessemos saido no horario, nos estariamos no aeroporto agora."
    },
    {
      "en": "This sentence links a present fact to a past possibility. If she did not have a car, she would not have gone to the countryside.",
      "pt": "Esta frase liga um fato presente a uma possibilidade passada. Se ela nao tivesse carro, ela nao teria ido ao campo."
    },
    {
      "en": "This pattern connects a past action to a present feeling. If I had asked for help, I would not be so tired now.",
      "pt": "Este modelo conecta uma acao passada a um sentimento presente. Se eu tivesse pedido ajuda, eu nao estaria tao cansado agora."
    },
    {
      "en": "This sentence links a present habit to a past failure. If they were better organized, they would not have missed the deadline.",
      "pt": "Esta frase liga um habito presente a uma falha passada. Se eles fossem mais organizados, eles nao teriam perdido o prazo."
    },
    {
      "en": "This pattern connects a past habit to a present opportunity. If he had saved money, he would travel more now.",
      "pt": "Este modelo conecta um habito passado a uma oportunidade presente. Se ele tivesse economizado dinheiro, ele viajaria mais agora."
    },
    {
      "en": "This sentence links a present knowledge fact to a past result. If she did not know the rules, she would not have passed the test.",
      "pt": "Esta frase liga um fato presente de conhecimento a um resultado passado. Se ela nao soubesse as regras, ela nao teria passado no teste."
    },
    {
      "en": "This pattern connects a past action to a present problem. If I had listened to the warning, I would not be in this problem now.",
      "pt": "Este modelo conecta uma acao passada a um problema presente. Se eu tivesse ouvido o aviso, eu nao estaria neste problema agora."
    },
    {
      "en": "This sentence links a present identity fact to a past result. If he were a native speaker, he would have understood the joke.",
      "pt": "Esta frase liga um fato presente de identidade a um resultado passado. Se ele fosse um falante nativo, ele teria entendido a piada."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "At work, you may regret a past decision. If I had accepted that offer, I would have a better position now.",
      "pt": "No trabalho, voce pode se arrepender de uma decisao passada. Se eu tivesse aceitado aquela oferta, eu teria um cargo melhor agora."
    },
    {
      "contexto": "viagem",
      "en": "During travel planning, past choices affect present options. If we had checked the weather, we would not be stuck here now.",
      "pt": "Durante o planejamento da viagem, escolhas passadas afetam opcoes presentes. Se nos tivessemos conferido o clima, nos nao estaríamos presos aqui agora."
    },
    {
      "contexto": "WhatsApp",
      "en": "In messages, people talk about past actions and present feelings. If she had read my message, she would not be upset now.",
      "pt": "Em mensagens, as pessoas falam de acoes passadas e sentimentos presentes. Se ela tivesse lido minha mensagem, ela nao estaria irritada agora."
    },
    {
      "contexto": "reuniao",
      "en": "In a meeting, you can connect old preparation to current confidence. If I had reviewed the data, I would not be nervous now.",
      "pt": "Em uma reuniao, voce pode ligar a preparacao antiga a confianca atual. Se eu tivesse revisado os dados, eu nao estaria nervoso agora."
    },
    {
      "contexto": "compras",
      "en": "After shopping, you can link a past choice to a present need. If I had compared prices, I would not have this expensive item now.",
      "pt": "Depois das compras, voce pode ligar uma escolha passada a uma necessidade presente. Se eu tivesse comparado os precos, eu nao teria este item caro agora."
    },
    {
      "contexto": "saude",
      "en": "About health, past habits affect present condition. If he had slept more, he would feel better now.",
      "pt": "Sobre saude, habitos passados afetam a condicao presente. Se ele tivesse dormido mais, ele se sentiria melhor agora."
    },
    {
      "contexto": "estudo",
      "en": "In study, past effort affects present results. If they had studied daily, they would know the material now.",
      "pt": "No estudo, o esforco passado afeta os resultados presentes. Se eles tivessem estudado diariamente, eles saberiam o material agora."
    }
  ],
  "vocabulario": [
    {
      "en": "past",
      "pt": "passado",
      "exemplo": "This clause refers to a finished time. It often uses past perfect in mixed conditionals."
    },
    {
      "en": "present",
      "pt": "presente",
      "exemplo": "This result is true now. It often uses would plus a base verb."
    },
    {
      "en": "choice",
      "pt": "escolha",
      "exemplo": "A past choice can change a present feeling. If I had made another choice, I would be more relaxed now."
    },
    {
      "en": "result",
      "pt": "resultado",
      "exemplo": "A result is what happens because of an action. Mixed conditionals show a result now or then."
    },
    {
      "en": "consequence",
      "pt": "consequencia",
      "exemplo": "A consequence follows a decision. If he had ignored the sign, he would have a fine now."
    },
    {
      "en": "regret",
      "pt": "arrependimento",
      "exemplo": "Regret often appears with past conditionals. If she had left earlier, she would not be tired now."
    },
    {
      "en": "condition",
      "pt": "condicao",
      "exemplo": "A condition sets the if clause. In this lesson, the condition may be past or present."
    },
    {
      "en": "clause",
      "pt": "clausula",
      "exemplo": "A clause has a subject and a verb. The if clause and the result clause can use different times."
    },
    {
      "en": "would",
      "pt": "faria",
      "exemplo": "Would marks a present or future result. If I had more money, I would travel more now."
    },
    {
      "en": "could",
      "pt": "poderia",
      "exemplo": "Could marks ability or possibility. If she had practiced, she could speak better now."
    },
    {
      "en": "might",
      "pt": "talvez",
      "exemplo": "Might marks a weaker result. If they had warned us, we might be safer now."
    },
    {
      "en": "now",
      "pt": "agora",
      "exemplo": "Now shows the present time. It helps connect a past action to a current state."
    }
  ],
  "erros": [
    {
      "errado": "If I would have studied, I would be rich now. (Se eu teria estudado, eu estaria rico agora.)",
      "certo": "If I had studied, I would be rich now. (Se eu tivesse estudado, eu estaria rico agora.)",
      "porque": "The if clause needs past perfect for a past condition. The modal verb would is used in the result clause, not in the if clause."
    },
    {
      "errado": "If I have studied, I would be rich now. (Se eu tenho estudado, eu estaria rico agora.)",
      "certo": "If I had studied, I would be rich now. (Se eu tivesse estudado, eu estaria rico agora.)",
      "porque": "Present perfect connects past to present, but a mixed conditional needs a finished past condition. Use had plus past participle to show the action was completed before the present result."
    },
    {
      "errado": "If I had saved money, I would have been rich now. (Se eu tivesse economizado dinheiro, eu teria sido rico agora.)",
      "certo": "If I had saved money, I would be rich now. (Se eu tivesse economizado dinheiro, eu estaria rico agora.)",
      "porque": "The result clause describes a present situation, so it needs would plus base verb. Would have plus past participle describes a past result, not a result that exists now."
    },
    {
      "errado": "If I am rich, I would have bought that house last year. (Se eu sou rico, eu teria comprado aquela casa no ano passado.)",
      "certo": "If I were rich, I would have bought that house last year. (Se eu fosse rico, eu teria comprado aquela casa no ano passado.)",
      "porque": "An unreal present condition uses past form were, not present form am. The result clause uses would have plus past participle because the result refers to a past event."
    },
    {
      "errado": "If I would have more time, I would have visited you last week. (Se eu teria mais tempo, eu teria visitado voce na semana passada.)",
      "certo": "If I had more time, I would have visited you last week. (Se eu tivesse mais tempo, eu teria visitado voce na semana passada.)",
      "porque": "The if clause for an unreal present state uses simple past had. The modal verb would is used only in the result clause to express the imagined past result."
    },
    {
      "errado": "If he was taller, he would have played basketball last year. (Se ele era mais alto, ele teria jogado basquete no ano passado.)",
      "certo": "If he were taller, he would have played basketball last year. (Se ele fosse mais alto, ele teria jogado basquete no ano passado.)",
      "porque": "In formal English, were is used with I, he, she, and it for unreal present conditions. Was is common in informal speech, but B2 students should practice were for precision."
    },
    {
      "errado": "If I had learned English, I am a translator now. (Se eu tivesse aprendido ingles, eu sou tradutor agora.)",
      "certo": "If I had learned English, I would be a translator now. (Se eu tivesse aprendido ingles, eu seria tradutor agora.)",
      "porque": "A present result that depends on an unreal past condition needs would plus base verb. The simple present am states a real fact, so it does not express the imagined consequence."
    }
  ],
  "contraste": "The third conditional talks about a past condition and a past result. The mixed conditional can connect a past condition with a present result. The mixed conditional can also connect a present condition with a past result. In the third conditional, both clauses refer to past time.",
  "pronuncia": "The phrase would have often has a weak sound in connected speech. The word had is usually short and unstressed after if. The rhythm of mixed conditionals stresses the main verb and the time word.",
  "resumo": [
    "Use had plus past participle in the if clause for a past condition.",
    "Use would plus base verb in the result clause for a present result.",
    "Use were for an unreal present condition with I, he, she, or it.",
    "Use time words like now or last year to show the mixed time."
  ],
  "checklist": [
    "Do I use had plus past participle in the if clause for a past condition?",
    "Do I use would plus base verb when the result is true now?",
    "Do I use would have plus past participle when the result is in the past?",
    "Do I avoid would in the if clause?",
    "Do I use were for unreal present conditions in formal English?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000604';

update public.lessons set teach_content = $aula${
  "objetivo": "Learn how to report statements in professional contexts. Use reported speech to share what another person said accurately. Apply backshift when the reporting verb is in the past. Practice clear sentences without contractions.",
  "situacao": "You are in a meeting and your manager speaks to a client. Later you need to tell your team what the client said. The client said that the delivery date was urgent. You report the statement with a past reporting verb. This helps the team understand the original message.",
  "regra": "Reported speech changes direct statements into indirect sentences. The reporting verb often uses said or told. When the reporting verb is past, the verb in the reported clause usually shifts back. Present simple becomes past simple in English. Present continuous becomes past continuous. Past simple can become past perfect when the timeline is clear. Portuguese often keeps the original tense, so English requires more attention. The word that is optional but useful for clarity. Pronouns and time words may change to match the new perspective. This rule keeps professional reports accurate and natural.",
  "formula": "Use Subject + reporting verb + that + reported clause. Change the verb tense back when the reporting verb is past. Keep the reported clause in statement order, not question order.",
  "passos": [
    {
      "titulo": "Choose the form",
      "texto": "First decide if the original sentence is affirmative, negative, or a question. Then choose a past reporting verb such as said or told. Finally keep the statement order in the reported clause."
    },
    {
      "titulo": "Affirmative statements",
      "texto": "Use said that to report a positive statement. Change the original verb according to the backshift rule. For example, I am busy becomes He said that he was busy, which means Eu estou ocupado becomes Ele disse que estava ocupado."
    },
    {
      "titulo": "Negative statements",
      "texto": "Use did not or do not to report negative statements accurately. Keep the negative meaning in the reported clause. For example, They do not know becomes She said that they did not know, which means Eles nao sabem becomes Ela disse que eles nao sabiam."
    },
    {
      "titulo": "Question statements",
      "texto": "Use if or whether to report a yes or no question. Keep the reported clause in statement order. For example, the direct question Does she like coffee becomes He asked if she liked coffee, which means a pergunta Ela gosta de cafe becomes Ele perguntou se ela gostava de cafe."
    },
    {
      "titulo": "Short answers",
      "texto": "Short answers in direct speech often become full clauses in reported speech. Change yes or no into a statement with the correct verb. For example, Yes, I do becomes She said that she did, which means Sim, eu trabalho becomes Ela disse que ela trabalhava."
    }
  ],
  "tabela": {
    "colunas": [
      "Direct statement",
      "Reported statement",
      "Portuguese translation"
    ],
    "linhas": [
      [
        "I am busy.",
        "He said that he was busy.",
        "Eu estou ocupado. Ele disse que estava ocupado."
      ],
      [
        "She works here.",
        "He said that she worked there.",
        "Ela trabalha aqui. Ele disse que ela trabalhava la."
      ],
      [
        "They do not know.",
        "She said that they did not know.",
        "Eles nao sabem. Ela disse que eles nao sabiam."
      ],
      [
        "Does she like coffee?",
        "He asked if she liked coffee.",
        "Ela gosta de cafe? Ele perguntou se ela gostava de cafe."
      ],
      [
        "Yes, I do.",
        "She said that she did.",
        "Sim, eu trabalho. Ela disse que ela trabalhava."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "Direct speech: I am ready. Reported speech: He said that he was ready. Use that to connect the two parts.",
      "pt": "Discurso direto: Estou pronto. Discurso indireto: Ele disse que estava pronto. Use a palavra that para ligar as duas partes."
    },
    {
      "en": "Direct speech: I am working now. Reported speech: She said that she was working then. Present continuous changes to past continuous.",
      "pt": "Discurso direto: Estou trabalhando agora. Discurso indireto: Ela disse que estava trabalhando entao. O presente continuo muda para o passado continuo."
    },
    {
      "en": "Direct speech: I have finished the task. Reported speech: He said that he had finished the task. Present perfect changes to past perfect.",
      "pt": "Discurso direto: Terminei a tarefa. Discurso indireto: Ele disse que tinha terminado a tarefa. O presente perfeito muda para o passado perfeito."
    },
    {
      "en": "Direct speech: I saw the email. Reported speech: She said that she had seen the email. Simple past changes to past perfect.",
      "pt": "Discurso direto: Vi o email. Discurso indireto: Ela disse que tinha visto o email. O passado simples muda para o passado perfeito."
    },
    {
      "en": "Direct speech: I will call the client. Reported speech: He said that he would call the client. Will changes to would.",
      "pt": "Discurso direto: Vou ligar para o cliente. Discurso indireto: Ele disse que ligaria para o cliente. Will muda para would."
    },
    {
      "en": "Direct speech: I can help today. Reported speech: She said that she could help that day. Can changes to could.",
      "pt": "Discurso direto: Posso ajudar hoje. Discurso indireto: Ela disse que poderia ajudar naquele dia. Can muda para could."
    },
    {
      "en": "Direct speech: I must leave early. Reported speech: He said that he had to leave early. Must often changes to had to.",
      "pt": "Discurso direto: Preciso sair cedo. Discurso indireto: Ele disse que tinha que sair cedo. Must muitas vezes muda para had to."
    },
    {
      "en": "Direct speech: I do not know the answer. Reported speech: She said that she did not know the answer. Do not changes to did not.",
      "pt": "Discurso direto: Nao sei a resposta. Discurso indireto: Ela disse que nao sabia a resposta. Do not muda para did not."
    },
    {
      "en": "Direct speech: I am sorry for the delay. Reported speech: He said that he was sorry for the delay. Be verbs change to was or were.",
      "pt": "Discurso direto: Sinto muito pelo atraso. Discurso indireto: Ele disse que sentia muito pelo atraso. Verbos be mudam para was ou were."
    },
    {
      "en": "Direct speech: I have to send the report. Reported speech: She said that she had to send the report. Have to changes to had to.",
      "pt": "Discurso direto: Tenho que enviar o relatorio. Discurso indireto: Ela disse que tinha que enviar o relatorio. Have to muda para had to."
    },
    {
      "en": "Direct speech: I was late yesterday. Reported speech: He said that he had been late the day before. Was changes to had been.",
      "pt": "Discurso direto: Cheguei atrasado ontem. Discurso indireto: Ele disse que tinha chegado atrasado no dia anterior. Was muda para had been."
    },
    {
      "en": "Direct speech: I had already left. Reported speech: She said that she had already left. Past perfect often stays the same.",
      "pt": "Discurso direto: Ja tinha saido. Discurso indireto: Ela disse que ja tinha saido. O passado perfeito muitas vezes fica igual."
    },
    {
      "en": "Direct speech: I would like a refund. Reported speech: He said that he would like a refund. Would often stays the same.",
      "pt": "Discurso direto: Gostaria de um reembolso. Discurso indireto: Ele disse que gostaria de um reembolso. Would muitas vezes fica igual."
    },
    {
      "en": "Direct speech: I could wait for the manager. Reported speech: She said that she could wait for the manager. Could often stays the same.",
      "pt": "Discurso direto: Eu podia esperar pelo gerente. Discurso indireto: Ela disse que podia esperar pelo gerente. Could muitas vezes fica igual."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "The manager said that the report was complete. You can write this in an email. Use reported speech to sound professional.",
      "pt": "O gerente disse que o relatorio estava completo. Voce pode escrever isso em um email. Use discurso indireto para soar profissional."
    },
    {
      "contexto": "viagem",
      "en": "The hotel said that breakfast was at seven. You can tell your group this. Use a clear verb like said.",
      "pt": "O hotel disse que o cafe da manha era as sete. Voce pode contar isso ao grupo. Use um verbo claro como disse."
    },
    {
      "contexto": "WhatsApp",
      "en": "My friend said that she would arrive soon. You can repeat this in a message. Reported speech keeps the meaning clear.",
      "pt": "Minha amiga disse que chegaria logo. Voce pode repetir isso em uma mensagem. O discurso indireto mantem o significado claro."
    },
    {
      "contexto": "reuniao",
      "en": "The team said that the deadline was too short. You can report this to the client. Use that to connect the clause.",
      "pt": "A equipe disse que o prazo era curto demais. Voce pode reportar isso ao cliente. Use that para ligar a oracao."
    },
    {
      "contexto": "compras",
      "en": "The store said that the item was not in stock. You can tell a customer this. Use did not for a negative report.",
      "pt": "A loja disse que o item nao estava em estoque. Voce pode contar isso a um cliente. Use did not para um relato negativo."
    },
    {
      "contexto": "saude",
      "en": "The doctor said that I should drink more water. You can tell your family this. Should often stays the same in reported speech.",
      "pt": "O medico disse que eu deveria beber mais agua. Voce pode contar isso a familia. Should muitas vezes fica igual no discurso indireto."
    },
    {
      "contexto": "estudo",
      "en": "The teacher said that the exam would be easy. You can share this with a classmate. Use would to report a future promise.",
      "pt": "O professor disse que a prova seria facil. Voce pode compartilhar isso com um colega. Use would para reportar uma promessa futura."
    }
  ],
  "vocabulario": [
    {
      "en": "direct speech",
      "pt": "discurso direto",
      "exemplo": "Direct speech is the exact words from a person. O discurso direto sao as palavras exatas de uma pessoa."
    },
    {
      "en": "reported speech",
      "pt": "discurso indireto",
      "exemplo": "Reported speech tells what a person said. O discurso indireto conta o que uma pessoa disse."
    },
    {
      "en": "backshift",
      "pt": "mudanca de tempo",
      "exemplo": "Backshift moves the verb to a past form. A mudanca de tempo move o verbo para uma forma passada."
    },
    {
      "en": "say",
      "pt": "dizer",
      "exemplo": "She said that she would send the file. Ela disse que enviaria o arquivo."
    },
    {
      "en": "tell",
      "pt": "contar",
      "exemplo": "He told me that the meeting was canceled. Ele me contou que a reuniao foi cancelada."
    },
    {
      "en": "that",
      "pt": "que",
      "exemplo": "He said that he was ready. Ele disse que estava pronto."
    },
    {
      "en": "was",
      "pt": "era ou estava",
      "exemplo": "They said that the office was closed. Eles disseram que o escritorio estava fechado."
    },
    {
      "en": "were",
      "pt": "eram ou estavam",
      "exemplo": "She said that the files were missing. Ela disse que os arquivos estavam faltando."
    },
    {
      "en": "had",
      "pt": "tinha",
      "exemplo": "He said that he had the data. Ele disse que tinha os dados."
    },
    {
      "en": "would",
      "pt": "faria ou iria",
      "exemplo": "She said that she would help. Ela disse que ajudaria."
    },
    {
      "en": "could",
      "pt": "podia",
      "exemplo": "He said that he could wait. Ele disse que podia esperar."
    },
    {
      "en": "statement",
      "pt": "afirmacao",
      "exemplo": "The report includes one statement from the manager. O relatorio inclui uma afirmacao do gerente."
    }
  ],
  "erros": [
    {
      "errado": "He said that he is busy. (Ele disse que ele esta ocupado.)",
      "certo": "He said that he was busy. (Ele disse que ele estava ocupado.)",
      "porque": "The reporting verb said is in the past, so the original present tense usually shifts to the past. This helps the listener understand that the statement was made before the report."
    },
    {
      "errado": "He said that he saw the email yesterday. (Ele disse que ele viu o email ontem.)",
      "certo": "He said that he had seen the email the day before. (Ele disse que ele tinha visto o email no dia anterior.)",
      "porque": "A past action inside the reported statement often shifts to the past perfect. The time word also changes because the report happens later."
    },
    {
      "errado": "She said that she is leaving tomorrow. (Ela disse que ela esta saindo amanha.)",
      "certo": "She said that she was leaving the next day. (Ela disse que ela estava saindo no dia seguinte.)",
      "porque": "The present continuous shifts to the past continuous after a past reporting verb. The word tomorrow must become the next day because the reference point changes."
    },
    {
      "errado": "He said that I am late. (Ele disse que eu estou atrasado.)",
      "certo": "He said that he was late. (Ele disse que ele estava atrasado.)",
      "porque": "Pronouns must match the original speaker, not the person being told. If he spoke about himself, the correct pronoun is he in the report."
    },
    {
      "errado": "He said me that he can help. (Ele disse para mim que ele pode ajudar.)",
      "certo": "He told me that he could help. (Ele disse para mim que ele podia ajudar.)",
      "porque": "The verb say does not take a personal object directly, so tell is the correct reporting verb here. The modal can also shift to could after a past reporting verb."
    },
    {
      "errado": "She said if she was tired. (Ela disse se ela estava cansada.)",
      "certo": "She said that she was tired. (Ela disse que ela estava cansada.)",
      "porque": "Statements use that, not if, because if introduces reported yes/no questions. The original statement did not ask whether she was tired."
    },
    {
      "errado": "The manager said that the report is on the desk now. (O gerente disse que o relatorio esta na mesa agora.)",
      "certo": "The manager said that the report was on the desk then. (O gerente disse que o relatorio estava na mesa naquele momento.)",
      "porque": "The reporting verb is in the past, so the original present state shifts to the past. The word now changes to then because the report refers to another moment."
    }
  ],
  "contraste": "Direct speech keeps the exact words: She said, \"I am ready\" (Ela disse, Eu estou pronta). Reported speech changes the words: She said that she was ready (Ela disse que ela estava pronta). Do not use a question mark in a reported statement (Sem ponto de interrogacao em uma declaracao indireta). Use that for statements, not if, unless the original is a yes/no question (Use that para declaracoes, em vez de if, a menos que a frase original seja uma pergunta de resposta curta).",
  "pronuncia": "The word said has the short e sound, not the long a sound (A palavra said tem som de e curto, sem som de a longo). The word that often sounds weak in reported speech (A palavra that soa fraca na fala indireta). The rhythm places stress on the reporting verb and the new information (O ritmo destaca o verbo de relato e a nova informacao).",
  "resumo": [
    "Report statements with that.",
    "Backshift present to past.",
    "Backshift past to past perfect.",
    "Change time and pronouns carefully."
  ],
  "checklist": [
    "Did you use that for a reported statement?",
    "Did you shift the verb tense correctly?",
    "Did you change time words like today and now?",
    "Did you choose the right pronoun for the original speaker?",
    "Did you use tell with a person and say without a person?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000605';

commit;
