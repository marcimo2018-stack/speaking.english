begin;

update public.lessons set teach_content = $aula${
  "objetivo": "In this lesson, you will learn the passive voice. You will focus on the action and not on the person who does it. You will describe processes and results with clear sentences. This structure is useful for news, science, and work reports.",
  "situacao": "The coffee is made every morning, O cafe e feito toda manha. The bags are packed by workers, Os sacos sao embalados por trabalhadores. The quality is checked by the manager, A qualidade e verificada pelo gerente. The products are sent to stores, Os produtos sao enviados para lojas. The results are reported in the meeting, Os resultados sao informados na reuniao.",
  "regra": "The passive voice changes the focus from the doer to the action or result. In Portuguese, you can use ser with a participle, like a porta foi aberta. In English, you use the verb to be plus the past participle. The person who does the action can disappear, because the result is more important. Use by only when the agent is necessary. The passive is common in processes, news, rules, and science. The active sentence has the subject before the verb. The passive sentence moves the object to the subject position.",
  "formula": "Use the verb to be in the required tense plus the past participle. The optional agent appears after the word by.",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "First choose the tense of the verb to be. Then use the past participle of the main verb. This gives the basic passive form."
    },
    {
      "titulo": "afirmativa",
      "texto": "Use a positive form of the verb to be. Add the past participle to show the action. Example: The letter is written, A carta e escrita."
    },
    {
      "titulo": "negativa",
      "texto": "Use the negative form of the verb to be. Keep the past participle after the main verb. Example: The window is not opened, A janela nao e aberta."
    },
    {
      "titulo": "pergunta",
      "texto": "Start the sentence with the verb to be. Keep the past participle in the passive form. Example: Is the report finished, O relatorio esta terminado?"
    },
    {
      "titulo": "resposta curta",
      "texto": "Answer with yes or no plus the verb to be. Use the same tense from the question. Example: Yes, it is, Sim, esta."
    }
  ],
  "tabela": {
    "colunas": [
      "passive",
      "translation"
    ],
    "linhas": [
      [
        "The coffee is made every morning",
        "O cafe e feito toda manha"
      ],
      [
        "The bags are packed by workers",
        "Os sacos sao embalados por trabalhadores"
      ],
      [
        "The quality is checked by the manager",
        "A qualidade e verificada pelo gerente"
      ],
      [
        "The products are sent to stores",
        "Os produtos sao enviados para lojas"
      ],
      [
        "The results are reported in the meeting",
        "Os resultados sao informados na reuniao"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "The report is sent by email every morning. It is reviewed before the meeting.",
      "pt": "O relatorio e enviado por email toda manha. E revisado antes da reuniao."
    },
    {
      "en": "The product is made in Brazil. It is sold in many countries.",
      "pt": "O produto e feito no Brasil. E vendido em muitos paises."
    },
    {
      "en": "The package was delivered yesterday. It was signed for at the door.",
      "pt": "O pacote foi entregue ontem. Foi assinado na porta."
    },
    {
      "en": "The documents are checked by the lawyer. They are approved before the contract is signed.",
      "pt": "Os documentos sao conferidos pelo advogado. Sao aprovados antes que o contrato seja assinado."
    },
    {
      "en": "The car is repaired in two hours. The driver is informed in the lobby.",
      "pt": "O carro e consertado em duas horas. O motorista e informado no saguao."
    },
    {
      "en": "The room is cleaned every day. The guest is informed at the front desk.",
      "pt": "O quarto e limpo todos os dias. O hospede e informado na recepcao."
    },
    {
      "en": "The payment is processed online. The receipt is sent to the buyer.",
      "pt": "O pagamento e processado online. O recibo e enviado ao comprador."
    },
    {
      "en": "The application is reviewed by the manager. The candidate is contacted after one week.",
      "pt": "A candidatura e revisada pelo gerente. O candidato e contatado depois de uma semana."
    },
    {
      "en": "The bridge was built in 2010. It is used by thousands of people every day.",
      "pt": "A ponte foi construida em 2010. Ela e usada por milhares de pessoas todos os dias."
    },
    {
      "en": "The water is boiled before use. It is stored in a clean bottle.",
      "pt": "A agua e fervida antes do uso. Ela e guardada em uma garrafa limpa."
    },
    {
      "en": "The meeting is held every Friday. The results are shared in the group chat.",
      "pt": "A reuniao e feita toda sexta-feira. Os resultados sao compartilhados no chat do grupo."
    },
    {
      "en": "The photo was taken at the airport. The image is posted on the social network.",
      "pt": "A foto foi tirada no aeroporto. A imagem e postada na rede social."
    },
    {
      "en": "The homework is submitted through the portal. It is graded by Monday.",
      "pt": "A tarefa e enviada pelo portal. E avaliada ate segunda-feira."
    },
    {
      "en": "The vaccine is given in the clinic. The patient is observed for fifteen minutes.",
      "pt": "A vacina e aplicada na clinica. O paciente e observado por quinze minutos."
    }
  ],
  "diaadia": [
    {
      "contexto": "Situacao de trabalho. A equipe precisa relatar processos.",
      "en": "The report is saved in the folder. It is checked every afternoon.",
      "pt": "O relatorio e salvo na pasta. E conferido toda tarde."
    },
    {
      "contexto": "Situacao de viagem. O passageiro recebe avisos no aeroporto.",
      "en": "The flight is delayed by two hours. The passengers are informed at the gate.",
      "pt": "O voo e atrasado por duas horas. Os passageiros sao informados no portao."
    },
    {
      "contexto": "Situacao de WhatsApp. Os amigos combinam uma reuniao.",
      "en": "The message is read by the group. The reply is sent after lunch.",
      "pt": "A mensagem e lida pelo grupo. A resposta e enviada depois do almoco."
    },
    {
      "contexto": "Situacao de reuniao. A equipe registra decisoes e prazos.",
      "en": "The agenda is shared before the call. The decisions are recorded in the notes.",
      "pt": "A pauta e compartilhada antes da chamada. As decisoes sao registradas nas notas."
    },
    {
      "contexto": "Situacao de compras. O cliente acompanha o pedido.",
      "en": "The order is confirmed by the store. The delivery time is updated in the app.",
      "pt": "O pedido e confirmado pela loja. O prazo de entrega e atualizado no aplicativo."
    },
    {
      "contexto": "Situacao de saude. O paciente recebe orientacoes no consultorio.",
      "en": "The test is performed at the hospital. The result is sent to the doctor.",
      "pt": "O exame e feito no hospital. O resultado e enviado ao medico."
    },
    {
      "contexto": "Situacao de estudo. O aluno revisa a licao com exemplos.",
      "en": "The lesson is reviewed every evening. The questions are answered in class.",
      "pt": "A licao e revisada toda noite. As perguntas sao respondidas na aula."
    }
  ],
  "vocabulario": [
    {
      "en": "process",
      "pt": "processo",
      "exemplo": "The process is slow. The result is checked every day."
    },
    {
      "en": "result",
      "pt": "resultado",
      "exemplo": "The result is positive. It is shared with the team."
    },
    {
      "en": "sent",
      "pt": "enviado",
      "exemplo": "The email is sent now. It is read by the manager later."
    },
    {
      "en": "made",
      "pt": "feito",
      "exemplo": "The cake is made in the kitchen. It is served warm."
    },
    {
      "en": "produced",
      "pt": "produzido",
      "exemplo": "The parts are produced in the factory. They are tested before shipping."
    },
    {
      "en": "completed",
      "pt": "concluido",
      "exemplo": "The task is completed on time. The report is saved in the system."
    },
    {
      "en": "checked",
      "pt": "conferido",
      "exemplo": "The list is checked twice. The errors are corrected quickly."
    },
    {
      "en": "delivered",
      "pt": "entregue",
      "exemplo": "The box is delivered today. It is opened by the customer at home."
    },
    {
      "en": "repaired",
      "pt": "consertado",
      "exemplo": "The phone is repaired in one hour. The fee is paid by the owner."
    },
    {
      "en": "allowed",
      "pt": "permitido",
      "exemplo": "Smoking is not allowed in the lab. The rules are followed by everyone."
    },
    {
      "en": "required",
      "pt": "necessario",
      "exemplo": "The form is required for the request. The manager approves it after review."
    },
    {
      "en": "known",
      "pt": "conhecido",
      "exemplo": "The brand is known in the city. Its products are sold online."
    }
  ],
  "erros": [
    {
      "errado": "The email sent yesterday. (O email foi enviado ontem.)",
      "certo": "The email was sent yesterday. (O email foi enviado ontem.)",
      "porque": "The passive needs the auxiliary be. Without was, the sentence has no passive structure."
    },
    {
      "errado": "The letter was wrote last week. (A carta foi escrita na semana passada.)",
      "certo": "The letter was written last week. (A carta foi escrita na semana passada.)",
      "porque": "The passive uses the past participle, not the simple past. The correct participle of write is written."
    },
    {
      "errado": "The house was build for the family. (A casa foi construida para a familia.)",
      "certo": "The house was built for the family. (A casa foi construida para a familia.)",
      "porque": "Irregular verbs have special past participles. The participle of build is built, not build."
    },
    {
      "errado": "The product was made in a factory for China. (O produto foi feito em uma fabrica para a China.)",
      "certo": "The product was made in a factory in China. (O produto foi feito em uma fabrica na China.)",
      "porque": "The preposition in shows location. For China changes the meaning to destination or purpose."
    },
    {
      "errado": "The report is sent yesterday. (O relatorio foi enviado ontem.)",
      "certo": "The report was sent yesterday. (O relatorio foi enviado ontem.)",
      "porque": "Yesterday requires past tense. The auxiliary be must match the time of the action."
    },
    {
      "errado": "The accident was happened on the road. (O acidente aconteceu na estrada.)",
      "certo": "The accident happened on the road. (O acidente aconteceu na estrada.)",
      "porque": "Happen is intransitive and cannot take a passive form. Use the active past form instead."
    },
    {
      "errado": "The documents sign every day. (Os documentos sao assinados todo dia.)",
      "certo": "The documents are signed every day. (Os documentos sao assinados todo dia.)",
      "porque": "The documents do not sign themselves, so the action is received. Use are plus signed for present passive."
    }
  ],
  "contraste": "Passive shifts focus to the action; Active shifts focus to the doer; passivo foca a acao, ativo foca quem faz. The report was sent today; a equipe enviou o relatorio hoje. Present perfect uses has plus past participle; passive uses is plus past participle. The work has been finished is a passive perfect form; the work finished is an active form.",
  "pronuncia": "The word was is often weak in fast speech, so it sounds like a short uh. The past participle often ends with a soft t or d, like sent or loved. The rhythm stresses the main action word and the object, not the small be words.",
  "resumo": [
    "Passive shifts focus to the action.",
    "Use be plus past participle.",
    "Match the tense of be to the time.",
    "Add by only when the agent matters."
  ],
  "checklist": [
    "Can I form the passive with be plus past participle?",
    "Can I choose the correct tense of be?",
    "Can I use by only when the agent is important?",
    "Can I avoid passive forms with intransitive verbs like happen?",
    "Can I describe a process without naming the person?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000507';

update public.lessons set teach_content = $aula${
  "objetivo": "The student will imagine unreal situations. The student will give hypothetical answers. The student will use second conditional in simple sentences.",
  "situacao": "Maria looks at the broken phone and thinks about another result. Maria olha para o celular quebrado e pensa em outro resultado. If she had saved money, she would buy a new phone now. Se ela tivesse guardado dinheiro, ela compraria um celular novo agora. She does not have enough cash today. Ela nao tem dinheiro suficiente hoje.",
  "regra": "The second conditional talks about unreal or unlikely situations. It is used when the condition is not true now or is very improbable. The if clause uses the simple past, even though the meaning is present or future. The result clause uses would plus a base verb. In Portuguese, this idea often uses se plus the imperfect subjunctive and the future of the preterite. For example, If I had time, I would study more. Se eu tivesse tempo, eu estudaria mais. The past form does not mean past time here; it means imaginary time.",
  "formula": "If + past simple, would + base verb. In formal English, use were for I, he, she, and it.",
  "passos": [
    {
      "titulo": "Choose the form",
      "texto": "Choose whether the situation is imaginary, unreal, or unlikely. Use second conditional when the condition is not true now. Example: If I knew the answer, I would say it, and in Portuguese it is Se eu soubesse a resposta, eu falaria."
    },
    {
      "titulo": "Affirmative sentences",
      "texto": "Make affirmative sentences with if plus past simple and would plus base verb. The if clause states the imaginary condition, and the result clause states the imagined result. Example: If she had a car, she would go to work, and in Portuguese it is Se ela tivesse um carro, ela iria para o trabalho."
    },
    {
      "titulo": "Negative sentences",
      "texto": "Make negative sentences by adding not after would or by using did not in the if clause. The word not keeps the sentence negative without changing the structure. Example: If I did not have time, I would not call, and in Portuguese it is Se eu nao tivesse tempo, eu nao ligaria."
    },
    {
      "titulo": "Question form",
      "texto": "Make questions by moving would to the beginning of the result clause. The if clause usually stays in the same place after the question. Example: Would you travel if you had money, and in Portuguese it is Voce viajaria se tivesse dinheiro?"
    },
    {
      "titulo": "Short answers",
      "texto": "Give short answers with yes or no plus the auxiliary would. The short answer repeats the subject and the auxiliary from the question. Example: Yes, I would, and in Portuguese it is Sim, eu viajaria."
    }
  ],
  "tabela": {
    "colunas": [
      "English sentence",
      "Portuguese translation",
      "Function"
    ],
    "linhas": [
      [
        "If I had time, I would study",
        "Se eu tivesse tempo, eu estudaria",
        "Unreal present condition"
      ],
      [
        "If she were rich, she would travel",
        "Se ela fosse rica, ela viajaria",
        "Hypothetical result"
      ],
      [
        "If we knew the answer, we would tell you",
        "Se nos sabessemos a resposta, nos diriamos a voce",
        "Unlikely knowledge"
      ],
      [
        "If he did not like coffee, he would drink tea",
        "Se ele nao gostasse de cafe, ele beberia cha",
        "Negative condition"
      ],
      [
        "Would you help me if you could",
        "Voce me ajudaria se pudesse",
        "Question form"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "If I had more money, I would travel to Brazil. I would visit Rio de Janeiro. I would eat local food.",
      "pt": "Se eu tivesse mais dinheiro, eu viajaria para o Brasil. Eu visitaria o Rio de Janeiro. Eu comeria comida local."
    },
    {
      "en": "If she knew English, she would watch movies without subtitles. She would understand songs. She would feel more confident.",
      "pt": "Se ela soubesse ingles, ela assistiria a filmes sem legendas. Ela entenderia musicas. Ela se sentiria mais confiante."
    },
    {
      "en": "If they lived in another city, they would visit you more often. They would bring gifts. They would spend time with your family.",
      "pt": "Se eles morassem em outra cidade, eles visitariam voce com mais regularidade. Eles trariam presentes. Eles passariam tempo com sua familia."
    },
    {
      "en": "If he were the boss, he would change the rules. He would give more freedom. He would support the team.",
      "pt": "Se ele fosse o dono, ele mudaria as regras. Ele daria mais liberdade. Ele apoiaria a equipe."
    },
    {
      "en": "If we had more time, we would study every night. We would review grammar. We would ask questions.",
      "pt": "Se a gente tivesse mais tempo, a gente estudaria toda noite. A gente revisaria a gramatica. A gente faria perguntas."
    },
    {
      "en": "If you could speak French, you would enjoy Paris more. You would order food easily. You would make local friends.",
      "pt": "Se voce pudesse falar frances, voce aproveitaria Paris mais. Voce faria pedidos de comida com facilidade. Voce faria amigos locais."
    },
    {
      "en": "If I were invisible, I would observe people in the office. I would learn their habits. I would not disturb them.",
      "pt": "Se eu fosse invisivel, eu observaria pessoas no escritorio. Eu aprenderia os habitos delas. Eu nao incomodaria elas."
    },
    {
      "en": "If she had a car, she would drive to work. She would save time. She would listen to music.",
      "pt": "Se ela tivesse um carro, ela dirigiria para o trabalho. Ela economizaria tempo. Ela ouviria musicas."
    },
    {
      "en": "If they were free, they would join the class. They would practice speaking. They would meet new people.",
      "pt": "Se eles estivessem livres, eles entrariam na aula. Eles praticariam falar. Eles conheceriam pessoas novas."
    },
    {
      "en": "If he had a better phone, he would send videos. He would record meetings. He would answer messages faster.",
      "pt": "Se ele tivesse um celular melhor, ele enviaria videos. Ele gravaria reunioes. Ele responderia mensagens mais rapido."
    },
    {
      "en": "If we had a bigger house, we would invite friends. We would cook together. We would play games.",
      "pt": "Se a gente tivesse uma casa maior, a gente convidaria amigos. A gente cozinharia junto. A gente jogaria jogos."
    },
    {
      "en": "If I knew how to play guitar, I would write songs. I would sing with friends. I would feel creative.",
      "pt": "Se eu soubesse tocar violao, eu escreveria musicas. Eu cantaria com amigos. Eu me sentiria criativo."
    },
    {
      "en": "If she had a garden, she would grow vegetables. She would plant flowers. She would enjoy fresh food.",
      "pt": "Se ela tivesse um jardim, ela cultivaria legumes. Ela plantaria flores. Ela aproveitaria comida fresca."
    },
    {
      "en": "If they had a good idea, they would start a business. They would hire people. They would solve problems.",
      "pt": "Se eles tivessem uma boa ideia, eles abririam um negocio. Eles contratariam pessoas. Eles resolveriam problemas."
    }
  ],
  "diaadia": [
    {
      "contexto": "You want a better job. You imagine more money and less stress.",
      "en": "If I had a better job, I would ask for more training. I would work with a great team. I would feel proud.",
      "pt": "Se eu tivesse um trabalho melhor, eu pediria mais treinamento. Eu trabalharia com uma equipe boa. Eu me sentiria orgulhoso."
    },
    {
      "contexto": "You plan a trip but have little money. You think about a cheaper place.",
      "en": "If I had enough money, I would travel to Portugal. I would visit small towns. I would try local food.",
      "pt": "Se eu tivesse dinheiro suficiente, eu viajaria para Portugal. Eu visitaria cidades pequenas. Eu experimentaria comida local."
    },
    {
      "contexto": "A friend sends a message late at night. You think about answering now.",
      "en": "If I saw a message at night, I would wait until morning. I would not wake my family. I would answer calmly.",
      "pt": "Se eu visse uma mensagem a noite, eu esperaria ate de manha. Eu nao acordaria minha familia. Eu responderia com calma."
    },
    {
      "contexto": "You are in a meeting and someone speaks too much. You imagine a better meeting.",
      "en": "If I were the leader, I would set clear goals. I would ask everyone for input. I would end the meeting on time.",
      "pt": "Se eu fosse o lider, eu definiria metas claras. Eu pediria opiniao de todos. Eu terminaria a reuniao no horario."
    },
    {
      "contexto": "You see a phone in a store. It is expensive and you do not need it.",
      "en": "If the phone were cheaper, I would buy it. I would save money for months. I would use it for work and study.",
      "pt": "Se o celular fosse mais barato, eu o compraria. Eu economizaria dinheiro por meses. Eu usaria para trabalho e estudo."
    },
    {
      "contexto": "You feel tired after work. You think about resting and drinking water.",
      "en": "If I felt very tired, I would rest early. I would drink more water. I would not skip sleep.",
      "pt": "Se eu me sentisse muito cansado, eu descansaria cedo. Eu beberia mais agua. Eu nao pularia o sono."
    },
    {
      "contexto": "You have an English test tomorrow. You want to prepare better.",
      "en": "If I had more time, I would study every day. I would make flashcards. I would practice speaking with a friend.",
      "pt": "Se eu tivesse mais tempo, eu estudaria todo dia. Eu faria cartoes de memoria. Eu praticaria falar com um amigo."
    }
  ],
  "vocabulario": [
    {
      "en": "if",
      "pt": "se",
      "exemplo": "If I had time, I would rest. If I had money, I would travel."
    },
    {
      "en": "would",
      "pt": "iria",
      "exemplo": "I would help you. You would feel better. It would be easy."
    },
    {
      "en": "could",
      "pt": "poderia",
      "exemplo": "I could speak English. I could work abroad. I could learn more."
    },
    {
      "en": "might",
      "pt": "talvez",
      "exemplo": "It might rain tomorrow. We might stay home. It might be better."
    },
    {
      "en": "imagine",
      "pt": "imaginar",
      "exemplo": "Imagine a different day. You might feel happy. You might choose a new path."
    },
    {
      "en": "unreal",
      "pt": "irreal",
      "exemplo": "The story is unreal. It is not true. It is just a dream."
    },
    {
      "en": "unlikely",
      "pt": "improvavel",
      "exemplo": "It is unlikely that I win. It is unlikely that she calls. It is possible, but not probable."
    },
    {
      "en": "situation",
      "pt": "situacao",
      "exemplo": "This situation is strange. You need a plan. You need calm."
    },
    {
      "en": "hypothetical",
      "pt": "hipotetico",
      "exemplo": "This question is hypothetical. It is not real. It helps you practice."
    },
    {
      "en": "answer",
      "pt": "resposta",
      "exemplo": "Give a short answer. Think about the question. Speak clearly."
    },
    {
      "en": "time",
      "pt": "tempo",
      "exemplo": "I do not have time today. I could use it tomorrow. It is important to plan."
    },
    {
      "en": "money",
      "pt": "dinheiro",
      "exemplo": "If I had money, I would save. If I had less, I would buy less. Money is useful."
    }
  ],
  "erros": [
    {
      "errado": "If I had money, I will travel. Se eu tivesse dinheiro, eu viajaria.",
      "certo": "If I had money, I would travel. Se eu tivesse dinheiro, eu viajaria.",
      "porque": "The second conditional uses would in the result clause. Will is for a real future in the first conditional."
    },
    {
      "errado": "If I have money, I would travel. Se eu tivesse dinheiro, eu viajaria.",
      "certo": "If I had money, I would travel. Se eu tivesse dinheiro, eu viajaria.",
      "porque": "The if clause needs the past simple for unreal present situations. Have is present and makes the sentence mix conditionals."
    },
    {
      "errado": "If I was rich, I would travel. Se eu fosse rico, eu viajaria.",
      "certo": "If I were rich, I would travel. Se eu fosse rico, eu viajaria.",
      "porque": "Were is the usual form for unreal present sentences with I, he, she, or it. Was can appear in informal speech, but were is safer for exams."
    },
    {
      "errado": "If I would have money, I would travel. Se eu tivesse dinheiro, eu viajaria.",
      "certo": "If I had money, I would travel. Se eu tivesse dinheiro, eu viajaria.",
      "porque": "The if clause does not use would in the second conditional. Would belongs only in the result clause."
    },
    {
      "errado": "If I had money, I should travel. Se eu tivesse dinheiro, eu deveria viajar.",
      "certo": "If I had money, I would travel. Se eu tivesse dinheiro, eu viajaria.",
      "porque": "Would expresses a hypothetical result. Should gives advice or obligation and changes the meaning."
    },
    {
      "errado": "If I had money, I would have bought a car. Se eu tivesse dinheiro, eu compraria um carro.",
      "certo": "If I had money, I would buy a car. Se eu tivesse dinheiro, eu compraria um carro.",
      "porque": "Would have plus the past participle belongs to the third conditional. This sentence talks about a present unreal situation, so use would plus the base verb."
    },
    {
      "errado": "If I had time I would help you. Se eu tivesse tempo, eu ajudaria.",
      "certo": "If I had time, I would help you. Se eu tivesse tempo, eu ajudaria.",
      "porque": "When the if clause comes first, use a comma before the result clause. The comma helps the reader hear the natural pause."
    }
  ],
  "contraste": "The second conditional describes an unreal or unlikely present situation, while the first conditional describes a real possible future situation. The sentence If I had a car, I would drive to work means I do not have a car now (Se eu tivesse um carro, eu dirigiria para o trabalho). The sentence If I have a car, I will drive to work means the car is possible in the future (Se eu tiver um carro, eu dirigirei para o trabalho). Use would for the second result clause and use will for the first result clause.",
  "pronuncia": "The word would is often pronounced as wud in natural speech. The past verb had can sound like hed when it is not stressed. The result clause often has a falling tone because it gives a hypothetical answer.",
  "resumo": [
    "Use the past simple in the if clause.",
    "Use would plus the base verb in the result clause.",
    "Use were instead of was in formal sentences.",
    "Use this structure for unreal present or unlikely future ideas."
  ],
  "checklist": [
    "Can I form the if clause with the past simple?",
    "Can I form the result clause with would plus a base verb?",
    "Can I choose were instead of was in formal sentences?",
    "Can I distinguish second conditional from first conditional?",
    "Can I use the second conditional for unreal present advice?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000506';

update public.lessons set teach_content = $aula${
  "objetivo": "This lesson teaches essential phrasal verbs for daily English. You will learn how they are formed and how to use them. You will also practice affirmative, negative, and question forms. The goal is to make these verbs feel natural in conversation.",
  "situacao": "In the morning, Maria wakes up late; de manha, Maria acorda tarde. She turns on the light and looks for her keys; ela acende a luz e procura suas chaves. Her brother turns off the TV to help her; o irmao dela desliga a TV para ajuda-la. Maria does not want to give up on her bus; Maria nao quer desistir do onibus. She calms down and writes a message to her boss; ela se acalma e escreve uma mensagem para o chefe.",
  "regra": "Phrasal verbs combine a verb and a particle. The particle often changes the meaning of the verb. In Portuguese, we often use one verb for the whole idea. In English, the verb and particle work together as one unit. For example, wake up means acordar. Turn on means ligar and turn off means desligar. Look for means procurar and give up means desistir. The particles are not always literal, so learn the whole phrase as a chunk.",
  "formula": "The basic formula is verb + particle + object. In separable phrasal verbs, the object can come between the verb and the particle.",
  "passos": [
    {
      "titulo": "Choose the form",
      "texto": "First, choose a phrasal verb that fits the idea. For example, wake up means acordar and turn on means ligar. Then decide if the verb is separable or inseparable."
    },
    {
      "titulo": "Affirmative",
      "texto": "In affirmative sentences, place the verb and particle before the object. For example, Maria turns on the light; Maria acende a luz. The sentence sounds complete and natural in daily speech."
    },
    {
      "titulo": "Negative",
      "texto": "To make a negative sentence, add do not or does not before the verb. For example, Maria does not turn on the light; Maria nao acende a luz. The particle stays with the verb and the meaning remains clear."
    },
    {
      "titulo": "Question",
      "texto": "To ask a question, use do or does before the subject. For example, Does Maria turn on the light; Maria acende a luz? The particle stays after the verb in the question."
    },
    {
      "titulo": "Short answer",
      "texto": "Short answers use do or does without repeating the whole phrasal verb. For example, Yes, she does; sim, ela acende. No, she does not; nao, ela nao acende."
    }
  ],
  "tabela": {
    "colunas": [
      "Phrasal verb",
      "English example",
      "Portuguese translation",
      "Meaning"
    ],
    "linhas": [
      [
        "wake up",
        "I wake up at seven",
        "Eu acordo as sete",
        "to get out of bed"
      ],
      [
        "turn on",
        "Please turn on the lamp",
        "Por favor, acenda a lampada",
        "to start something"
      ],
      [
        "turn off",
        "He turns off the radio",
        "Ele desliga o radio",
        "to stop something"
      ],
      [
        "look for",
        "She looks for her phone",
        "Ela procura o celular",
        "to search"
      ],
      [
        "give up",
        "Do not give up on the exam",
        "Nao desista da prova",
        "to stop trying"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I wake up at seven in the morning. Then I get up and prepare coffee.",
      "pt": "Eu acordo as sete da manha. Depois eu levanto e preparo cafe."
    },
    {
      "en": "Please turn on the light. Do not turn it off until I find my keys.",
      "pt": "Por favor acenda a luz. Nao a desligue ate eu encontrar minhas chaves."
    },
    {
      "en": "I need to pick up my son from school. After that I will drop him off at the house of his aunt.",
      "pt": "Eu preciso buscar meu filho na escola. Depois eu vou deixar ele na casa da tia dele."
    },
    {
      "en": "We check in at the hotel at two. We check out at noon the next day.",
      "pt": "Nos fazemos check in no hotel as duas. Nos fazemos check out ao meio dia no dia seguinte."
    },
    {
      "en": "I am looking for my passport. I will find out where it is before the trip.",
      "pt": "Eu estou procurando meu passaporte. Eu vou descobrir onde ele esta antes da viagem."
    },
    {
      "en": "Do not give up on English. Keep practicing and you will improve.",
      "pt": "Nao desista do ingles. Continue praticando e voce vai melhorar."
    },
    {
      "en": "Can you set up the projector? I need to show the slides soon.",
      "pt": "Voce pode configurar o projetor? Eu preciso mostrar os slides logo."
    },
    {
      "en": "Please put on your seat belt. The plane will take off in ten minutes.",
      "pt": "Por favor coloque seu cinto de seguranca. O aviao vai decolar em dez minutos."
    },
    {
      "en": "I ran into my old teacher at the mall. We talked for a long time.",
      "pt": "Eu encontrei por acaso meu antigo professor no shopping. Nos conversamos por muito tempo."
    },
    {
      "en": "We need to sort out the schedule. Some meetings have the same time.",
      "pt": "Nos precisamos resolver a agenda. Algumas reunioes tem o mesmo horario."
    },
    {
      "en": "My car broke down on the way. I called a mechanic right away.",
      "pt": "Meu carro quebrou no caminho. Eu chamei um mecanico imediatamente."
    },
    {
      "en": "He did not show up for the meeting. I sent him a message to ask why.",
      "pt": "Ele nao apareceu na reuniao. Eu mandei uma mensagem para perguntar por que."
    },
    {
      "en": "They called off the event because of the rain. We will choose a new date.",
      "pt": "Eles cancelaram o evento por causa da chuva. Nos vamos escolher uma nova data."
    },
    {
      "en": "Please fill out this form. You must hand it in before the class ends.",
      "pt": "Por favor preencha este formulario. Voce deve entregar antes que a aula termine."
    }
  ],
  "diaadia": [
    {
      "contexto": "You are at work. Your computer does not work.",
      "en": "Please check the power cable first. If it still does not work, call the support team.",
      "pt": "Voce esta no trabalho. Seu computador nao funciona. Voce pode verificar o cabo de energia primeiro. Se ainda nao funcionar, chame o suporte."
    },
    {
      "contexto": "You are at the airport. You need to check in for your flight.",
      "en": "Go to the desk and show your passport. Then you can drop off your bags.",
      "pt": "Voce esta no aeroporto. Voce precisa fazer check in para seu voo. Voce pode ir ao balcao e mostrar seu passaporte. Depois voce pode deixar suas malas."
    },
    {
      "contexto": "You are sending a WhatsApp message. You want to meet a friend.",
      "en": "Hi, are you free this evening? Let us meet at the cafe near the park.",
      "pt": "Voce esta mandando uma mensagem no WhatsApp. Voce quer encontrar um amigo. Oi, voce esta livre esta noite? Vamos nos encontrar no cafe perto do parque."
    },
    {
      "contexto": "You are in a meeting. The manager asks for a report.",
      "en": "I am sorry for the delay. I will send the report before noon.",
      "pt": "Voce esta em uma reuniao. O gerente pede um relatorio. Desculpe pelo atraso. Eu vou enviar o relatorio antes do meio dia."
    },
    {
      "contexto": "You are in a store. You want to return a shirt.",
      "en": "I need to return this shirt. It does not fit me well.",
      "pt": "Voce esta em uma loja. Voce quer devolver uma camisa. Eu preciso devolver esta camisa. Ela nao me serve bem."
    },
    {
      "contexto": "You are at the medical office. You feel sick.",
      "en": "I woke up with a fever. I need to take this medicine after lunch.",
      "pt": "Voce esta no consultorio medico. Voce esta se sentindo mal. Eu acordei com febre. Eu preciso tomar este remedio depois do almoco."
    },
    {
      "contexto": "You are studying English. You do not understand a phrasal verb.",
      "en": "I do not understand this phrasal verb. Can you explain it with a simple example?",
      "pt": "Voce esta estudando ingles. Voce nao entende um phrasal verb. Eu nao entendo este phrasal verb. Voce pode explicar com um exemplo simples?"
    }
  ],
  "vocabulario": [
    {
      "en": "Wake up means to stop sleeping and open your eyes. It is a very common action in the morning.",
      "pt": "Wake up significa parar de dormir e abrir os olhos. E uma acao muito comum de manha.",
      "exemplo": "I wake up at six. I wake up before my alarm rings."
    },
    {
      "en": "Get up means to leave your bed. You usually get up after you wake up.",
      "pt": "Get up significa sair da cama. Voce normalmente se levanta depois de acordar.",
      "exemplo": "I get up at seven. I get up quickly because I am late."
    },
    {
      "en": "Turn on means to start a device. You turn on lights, computers, or the radio.",
      "pt": "Turn on significa ligar um aparelho. Voce liga luzes, computadores ou o radio.",
      "exemplo": "Please turn on the fan. The room is very hot."
    },
    {
      "en": "Turn off means to stop a device. You turn off the TV before you sleep.",
      "pt": "Turn off significa desligar um aparelho. Voce desliga a TV antes de dormir.",
      "exemplo": "Do not turn off the computer. I am still saving my file."
    },
    {
      "en": "Pick up can mean to collect a person. It can also mean to lift something from the floor.",
      "pt": "Pick up pode significar buscar uma pessoa. Tambem pode significar levantar algo do chao.",
      "exemplo": "I will pick up my daughter at four. Then we will go to the park."
    },
    {
      "en": "Drop off means to take someone to a place and leave them there. It is common when you drive family members.",
      "pt": "Drop off significa levar alguem a um lugar e deixar a pessoa la. E comum quando voce dirige para membros da familia.",
      "exemplo": "I drop off my son at school. I drop off my friend at the station."
    },
    {
      "en": "Check in means to register at a hotel or airport. You show your name and get a key or ticket.",
      "pt": "Check in significa se registrar em um hotel ou aeroporto. Voce mostra seu nome e recebe uma chave ou passagem.",
      "exemplo": "We check in at the hotel. We check in at the airport two hours early."
    },
    {
      "en": "Check out means to leave a hotel after paying. You give the key back at the desk.",
      "pt": "Check out significa sair de um hotel depois de pagar. Voce devolve a chave no balcao.",
      "exemplo": "They check out at noon. They check out after breakfast."
    },
    {
      "en": "Look for means to search for something or someone. You look for your keys, phone, or friend.",
      "pt": "Look for significa procurar algo ou alguem. Voce procura suas chaves, celular ou amigo.",
      "exemplo": "I am looking for my bag. I am looking for a quiet place to study."
    },
    {
      "en": "Find out means to discover information. You find out a fact after asking or searching.",
      "pt": "Find out significa descobrir uma informacao. Voce descobre um fato depois de perguntar ou procurar.",
      "exemplo": "I found out the meeting time. I found out that the store is closed."
    },
    {
      "en": "Give up means to stop trying. It can be negative, but sometimes you give up a bad habit.",
      "pt": "Give up significa desistir. Pode ser negativo, mas as vezes voce desiste de um mau habito.",
      "exemplo": "Do not give up on English. Give up smoking to feel healthier."
    },
    {
      "en": "Set up means to arrange or prepare something. You set up a computer, a meeting, or a table.",
      "pt": "Set up significa organizar ou preparar algo. Voce configura um computador, uma reuniao ou uma mesa.",
      "exemplo": "I set up the new laptop. I set up the chairs for the event."
    }
  ],
  "erros": [
    {
      "errado": "I turned off it. (Eu desliguei isso.)",
      "certo": "I turned it off. (Eu desliguei isso.)",
      "porque": "Separable phrasal verbs place pronouns between the verb and the particle. This rule helps you sound natural in daily English."
    },
    {
      "errado": "I looked him after. (Eu cuidei dele.)",
      "certo": "I looked after him. (Eu cuidei dele.)",
      "porque": "Inseparable phrasal verbs keep the particle after the verb. The pronoun must follow the whole phrase."
    },
    {
      "errado": "It depends of the weather. (Depende do clima.)",
      "certo": "It depends on the weather. (Depende do clima.)",
      "porque": "Some phrasal verbs take a fixed preposition. You must learn depend on as one unit."
    },
    {
      "errado": "We ran out milk. (Ficamos sem leite.)",
      "certo": "We ran out of milk. (Ficamos sem leite.)",
      "porque": "Run out of is a three word phrasal verb. The preposition of connects the phrase to the object."
    },
    {
      "errado": "I look forward to see you. (Estou ansioso para ver voce.)",
      "certo": "I look forward to seeing you. (Estou ansioso para ver voce.)",
      "porque": "After look forward to, use a gerund. The word to acts as a preposition here, not an infinitive marker."
    },
    {
      "errado": "I put on the light. (Eu liguei a luz.)",
      "certo": "I turn on the light. (Eu liguei a luz.)",
      "porque": "Put on is for clothing or cosmetics. Turn on is for machines and lights."
    },
    {
      "errado": "I get up from bed. (Eu me levanto da cama.)",
      "certo": "I get out of bed. (Eu me levanto da cama.)",
      "porque": "Get up can stand alone without an object. Get out of bed is the common phrase for leaving bed."
    }
  ],
  "contraste": "Phrasal verbs combine a verb with a particle. Prepositional verbs combine a verb with a preposition and an object. In turn it off, off can move because it is a particle. In look after him, after cannot move because it is part of a fixed phrase.",
  "pronuncia": "Many particles are weak and fast, such as up, off, and on. The verb often carries the main stress in a sentence. Listen for a small pause before the object when the particle is separable.",
  "resumo": [
    "Phrasal verbs are common in daily English.",
    "Learn the particle with the verb.",
    "Pronouns can change the word order.",
    "Practice with real examples."
  ],
  "checklist": [
    "Can you identify the particle in a phrasal verb?",
    "Can you place a pronoun between the verb and the particle?",
    "Can you keep an inseparable verb together?",
    "Can you use the correct preposition in depend on?",
    "Can you choose the right phrasal verb for the context?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000508';

update public.lessons set teach_content = $aula${
  "objetivo": "Use relative pronouns to connect two ideas in one sentence. You can add essential information about people, things, and places. This lesson shows who, which, that, where, and whose. The goal is to make your English sound more natural and clear.",
  "situacao": "Imagine you are in a coffee shop and you want to connect ideas about people, things, and places (Imagine que voce esta em uma cafeteria e quer conectar ideias sobre pessoas, coisas e lugares). You see a barista who makes very good coffee (Voce ve um barista que faz cafe muito bom). You also see a table where students study every afternoon (Voce tambem ve uma mesa onde estudantes estudam toda tarde). There is a laptop that belongs to a quiet man (Ha um laptop que pertence a um homem quieto). You ask your friend which book is the novel that everyone talks about (Voce pergunta ao seu amigo qual livro e o romance que todos comentam).",
  "regra": "Relative pronouns join a noun and a clause that gives essential information. Use who for people, which for things, and that for people or things in many cases. Use where for places and whose for possession. In Portuguese you often use que, onde, and cujo or cuja. In English the pronoun must match the role of the noun in the new sentence. For example, who refers to a person and which refers to a thing. This lesson focuses on essential information, so you do not need commas before the pronoun. If you remove the clause, the main idea becomes unclear or incomplete. The pronoun also shows whether the information is about a person, object, place, or owner.",
  "formula": "Use a main sentence and add a relative clause to it. The pattern is NOUN plus WHO/WHICH/THAT/WHERE/WHOSE plus a clause. The clause must have a subject and a verb after the pronoun.",
  "passos": [
    {
      "titulo": "Choose the form",
      "texto": "First look at the noun and decide if it is a person, thing, place, or owner. Then choose who for people, which for things, where for places, and whose for possession. Use that when the pronoun works for people or things in essential clauses."
    },
    {
      "titulo": "Affirmative",
      "texto": "Build a complete sentence with a noun, a relative pronoun, and useful information. Example: The teacher who lives in Rio is from Brazil (O professor que mora no Rio e do Brasil). Another example: The bag which is on the chair is mine (A bolsa que esta na cadeira e minha)."
    },
    {
      "titulo": "Negative",
      "texto": "Make a negative clause when the extra information is missing or false. Example: The student who does not study here is my cousin (O estudante que nao estuda aqui e meu primo). You can also say: The place that I did not visit is famous (O lugar que eu nao visite e famoso)."
    },
    {
      "titulo": "Question",
      "texto": "Ask a question when you need to identify the person, thing, or place. Example: Who is the man that is wearing a blue shirt (Quem e o homem que esta vestindo uma camisa azul)? Example: Where is the cafe which has free wifi (Onde esta a cafeteria que tem wifi gratuito)?"
    },
    {
      "titulo": "Short answer",
      "texto": "Answer with a short response when the question asks for identity or choice. Example: Yes, the woman who works here is my aunt (Sim, a mulher que trabalha aqui e minha tia). Example: No, the bag that is on the table is not mine (Nao, a bolsa que esta na mesa nao e minha)."
    }
  ],
  "tabela": {
    "colunas": [
      "Pronome",
      "Uso",
      "Exemplo em ingles",
      "Traducao",
      "Dica"
    ],
    "linhas": [
      [
        "This pronoun is who. It refers to people.",
        "Use who for a person. It adds essential information.",
        "The man who is here is my uncle. This sentence identifies the man.",
        "O homem que esta aqui e meu tio. Essa frase identifica o homem.",
        "Do not use who for a thing. Use which or that for things."
      ],
      [
        "This pronoun is which. It refers to things.",
        "Use which for a thing. It adds essential information.",
        "The phone which is black is new. This sentence describes the phone.",
        "O telefone que e preto e novo. Essa frase descreve o telefone.",
        "Do not use which for a person. Use who for a person."
      ],
      [
        "This pronoun is that. It can refer to people or things.",
        "Use that in many essential clauses. It is common in spoken English.",
        "The girl that sings well is my sister. This sentence identifies the girl.",
        "A garota que canta bem e minha irma. Essa frase identifica a garota.",
        "Use that when the clause is essential. Do not use commas before it."
      ],
      [
        "This pronoun is where. It refers to places.",
        "Use where for a place. It adds essential information.",
        "The cafe where we meet is quiet. This sentence describes the cafe.",
        "O cafe onde nos encontramos e tranquilo. Essa frase descreve o cafe.",
        "Do not use where for a person. Use who for a person."
      ],
      [
        "This pronoun is whose. It shows possession.",
        "Use whose for possession. It connects an owner to a noun.",
        "The student whose pen is red is tired. This sentence shows the owner of the pen.",
        "O estudante cuja caneta e vermelha esta cansado. Essa frase mostra o dono da caneta.",
        "Do not use whose for a place. Use where for a place."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "This is the teacher who explains grammar with clear examples. She is very patient with students.",
      "pt": "Este e o professor que explica gramatica com exemplos claros. Ela e muito paciente com os alunos."
    },
    {
      "en": "The book that you recommended is very interesting. I am reading it every night.",
      "pt": "O livro que voce recomendou e muito interessante. Eu estou lendo ele toda noite."
    },
    {
      "en": "The phone which is on the table belongs to Maria. It has a cracked screen.",
      "pt": "O celular que esta na mesa pertence a Maria. Ele tem a tela rachada."
    },
    {
      "en": "This is the park where we met last summer. It is quiet and full of trees.",
      "pt": "Este e o parque onde nos encontramos no verao passado. Ele e tranquilo e cheio de arvores."
    },
    {
      "en": "The student whose laptop was stolen is very upset. The police opened a report.",
      "pt": "O aluno cujo notebook foi roubado esta muito chateado. A policia abriu um registro."
    },
    {
      "en": "The doctor who works in my city is famous. She helps people with allergies.",
      "pt": "O medico que trabalha na minha cidade e famoso. Ela ajuda pessoas com alergias."
    },
    {
      "en": "The restaurant that serves pasta is close to my house. The pizza is also good.",
      "pt": "O restaurante que serve massa e perto da minha casa. A pizza tambem e boa."
    },
    {
      "en": "The app which helps me learn English is free. I use it for ten minutes every day.",
      "pt": "O aplicativo que me ajuda a aprender ingles e gratuito. Eu uso por dez minutos todos os dias."
    },
    {
      "en": "This is the hotel where our team stays during conferences. The rooms are clean and cheap.",
      "pt": "Este e o hotel onde nossa equipe fica durante conferencias. Os quartos sao limpos e baratos."
    },
    {
      "en": "The woman whose bag was left in the taxi called the company. It had her passport inside.",
      "pt": "A mulher cuja bolsa foi deixada no taxi ligou para a empresa. Ela tinha o passaporte dela dentro."
    },
    {
      "en": "The man who fixed my computer asked for payment. He said the work was done well.",
      "pt": "O homem que consertou meu computador pediu pagamento. Ele disse que o trabalho foi feito bem."
    },
    {
      "en": "The document that explains the rules is on the website. Please read it before the meeting.",
      "pt": "O documento que explica as regras esta no site. Leia antes da reuniao."
    },
    {
      "en": "The street where I grew up has a new bakery. The smell of bread is wonderful.",
      "pt": "A rua onde eu cresci tem uma padaria nova. O cheiro de pao e maravilhoso."
    },
    {
      "en": "The child whose drawing won the prize is happy. The teacher showed it to the parents.",
      "pt": "A crianca cujo desenho ganhou o premio esta feliz. A professora mostrou para os pais."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "The colleague who sent the email is on vacation. I am waiting for her answer.",
      "pt": "O colega que enviou o email esta de ferias. Eu estou esperando a resposta dela."
    },
    {
      "contexto": "viagem",
      "en": "The airport where I landed was crowded. The taxi that took me to the hotel was friendly.",
      "pt": "O aeroporto onde eu pousei estava cheio. O taxi que me levou ao hotel era simpatico."
    },
    {
      "contexto": "WhatsApp",
      "en": "The group that shares study tips is active. My friend who created it is very helpful.",
      "pt": "O grupo que compartilha dicas de estudo e ativo. Meu amigo que criou ele e muito prestativo."
    },
    {
      "contexto": "reuniao",
      "en": "The manager whose presentation was long asked many questions. The employee who answered well got praise.",
      "pt": "O gerente cuja apresentacao foi longa fez muitas perguntas. O funcionario que respondeu bem recebeu elogios."
    },
    {
      "contexto": "compras",
      "en": "The store where I bought shoes has a sale. The customer who returned the item was polite.",
      "pt": "A loja onde eu comprei sapatos tem uma promocao. O cliente que devolveu o item foi educado."
    },
    {
      "contexto": "saude",
      "en": "The clinic where I get vaccines is near my home. The nurse who helped me was calm.",
      "pt": "A clinica onde eu tomo vacinas e perto da minha casa. A enfermeira que me ajudou foi calma."
    },
    {
      "contexto": "estudo",
      "en": "The course that teaches grammar has clear exercises. The student who completes them gains confidence.",
      "pt": "O curso que ensina gramatica tem exercicios claros. O aluno que completa eles ganha confianca."
    }
  ],
  "vocabulario": [
    {
      "en": "who",
      "pt": "que",
      "exemplo": "The woman who called is my aunt. She needs help with the forms."
    },
    {
      "en": "which",
      "pt": "que",
      "exemplo": "The phone which rang loudly was mine. I did not answer it."
    },
    {
      "en": "that",
      "pt": "que",
      "exemplo": "The rule that applies to everyone is simple. Please follow it now."
    },
    {
      "en": "where",
      "pt": "onde",
      "exemplo": "This is the cafe where we study. It is quiet and has good coffee."
    },
    {
      "en": "whose",
      "pt": "cujo",
      "exemplo": "That is the woman whose car was damaged. She reported it to the insurance."
    },
    {
      "en": "person",
      "pt": "pessoa",
      "exemplo": "The person who signed the paper is absent. We will contact her later."
    },
    {
      "en": "thing",
      "pt": "coisa",
      "exemplo": "The thing that broke is small. It does not stop the machine."
    },
    {
      "en": "place",
      "pt": "lugar",
      "exemplo": "The place where we met has a new sign. I did not recognize it."
    },
    {
      "en": "owner",
      "pt": "dono",
      "exemplo": "The owner whose dog barks all night is away. The neighbors are upset."
    },
    {
      "en": "sentence",
      "pt": "frase",
      "exemplo": "The sentence that uses who identifies a person. It is easy to understand."
    },
    {
      "en": "information",
      "pt": "informacao",
      "exemplo": "The information that you sent is useful. It explains the rule."
    },
    {
      "en": "essential",
      "pt": "essencial",
      "exemplo": "The essential rule that identifies the subject is clear. It is not optional."
    }
  ],
  "erros": [
    {
      "errado": "The girl which sings well is my friend (A garota que canta bem e minha amiga).",
      "certo": "The girl who sings well is my friend (A garota que canta bem e minha amiga).",
      "porque": "English uses who for people. Brazilians often translate que too directly."
    },
    {
      "errado": "The phone who is on the table is mine (O celular que esta na mesa e meu).",
      "certo": "The phone that is on the table is mine (O celular que esta na mesa e meu).",
      "porque": "Things usually take that or which. Who only refers to people."
    },
    {
      "errado": "The teacher gave us homework is kind (O professor que deu tarefa e gentil).",
      "certo": "The teacher who gave us homework is kind (O professor que deu tarefa e gentil).",
      "porque": "When the pronoun is the subject, you must include it. Do not drop it in English."
    },
    {
      "errado": "This is the park where I met you in (Este e o parque onde eu te conheci).",
      "certo": "This is the park where I met you (Este e o parque onde eu te conheci).",
      "porque": "Where already means in or at. Do not add another preposition after it."
    },
    {
      "errado": "The boy who bag is blue is late (O garoto cuja mochila e azul esta atrasado).",
      "certo": "The boy whose bag is blue is late (O garoto cuja mochila e azul esta atrasado).",
      "porque": "Whose shows possession. It means of whom or of which."
    },
    {
      "errado": "My aunt, that lives in Paris, is a nurse (Minha tia mora em Paris, ela trabalha como enfermeira).",
      "certo": "My aunt, who lives in Paris, is a nurse (Minha tia mora em Paris, ela trabalha como enfermeira).",
      "porque": "Use who after commas for people. That is not used in non defining clauses."
    },
    {
      "errado": "He passed the exam, that made his parents happy (Ele passou na prova, o que deixou os pais felizes).",
      "certo": "He passed the exam, which made his parents happy (Ele passou na prova, o que deixou os pais felizes).",
      "porque": "Use which after a comma to refer to the whole idea. That cannot replace which here."
    }
  ],
  "contraste": "Where refers to a place, while which refers to a thing (Onde indica lugar, e que indica coisa). The city where I live is big (A cidade onde eu moro e grande). That and which can replace the object, but where cannot be the object (Que e qual podem substituir objeto, mas onde nao pode). This is the school that I like (Esta e a escola de que eu gosto).",
  "pronuncia": "who has a long u sound (quem). whose has a longer diphthong and ends with a z sound (cujo). which has a short i and a soft ch sound (que).",
  "resumo": [
    "Use who for people and that or which for things.",
    "Use where for places without adding a preposition.",
    "Use whose to show possession.",
    "Omit the pronoun only when it is the object."
  ],
  "checklist": [
    "Do I use who for people?",
    "Do I use that or which for things?",
    "Do I avoid adding in after where?",
    "Do I use whose for possession?",
    "Do I keep the pronoun when it is the subject?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000509';

update public.lessons set teach_content = $aula${
  "objetivo": "The lesson teaches how to say that an activity started in the past and continues now. It emphasizes the length of the activity. The student will learn to use have been and has been with a verb ending in ing. The student will also learn to ask about duration.",
  "situacao": "Lucas is in his office. He starts work at eight in the morning. At ten he feels tired. He says that he has been working for two hours. His manager hears this and understands the duration. The activity is still relevant to the present moment.",
  "regra": "Present Perfect Continuous connects past activity with now. It answers how long an activity has been in progress. In English we use have been or has been plus a verb ending in ing. In Portuguese we often use por or desde to show duration. Portuguese may use the present tense to express this idea. English keeps the perfect form to link past and present. Use for with a period of time. Use since with a starting point. The focus is duration, not completion. If the activity stopped recently, the result can still matter now.",
  "formula": "Subject + have/has + been + verb-ing",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "Decide the subject first. Use have with I, you, we, and they. Use has with he, she, and it."
    },
    {
      "titulo": "Afirmativa",
      "texto": "I have been studying for three hours. Eu estudo por tres horas. The action started before now and may continue."
    },
    {
      "titulo": "Negativa",
      "texto": "She has not been sleeping well lately. Ela nao esta dormindo bem ultimamente. This shows a negative ongoing state."
    },
    {
      "titulo": "Pergunta",
      "texto": "Have they been waiting long? Eles estao esperando por muito tempo? The question asks about duration."
    },
    {
      "titulo": "Resposta curta",
      "texto": "Yes, I have. No, she has not. Short answers repeat the auxiliary and avoid full repetition."
    }
  ],
  "tabela": {
    "colunas": [
      "Forma",
      "Exemplo em ingles",
      "Traducao em portugues",
      "Foco"
    ],
    "linhas": [
      [
        "Afirmativa",
        "I have been working for two hours",
        "Eu estou trabalhando por duas horas",
        "Duracao"
      ],
      [
        "Afirmativa",
        "She has been studying since Monday",
        "Ela estuda desde segunda",
        "Inicio"
      ],
      [
        "Negativa",
        "We have not been sleeping well",
        "Nos nao estamos dormindo bem",
        "Negacao"
      ],
      [
        "Pergunta",
        "Have you been waiting here long",
        "Voce esta esperando aqui por muito tempo",
        "Duracao"
      ],
      [
        "Resposta curta",
        "Yes, I have",
        "Sim, eu tenho",
        "Confirmacao"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I have been learning English for three years. I am still learning it now.",
      "pt": "Eu tenho aprendido ingles por tres anos. Eu ainda aprendo agora."
    },
    {
      "en": "She has been working at this company since January. She is still working there.",
      "pt": "Ela tem trabalhado nesta empresa desde janeiro. Ela ainda trabalha la."
    },
    {
      "en": "The family has been traveling for two weeks. The family is still traveling today.",
      "pt": "A familia tem viajado por duas semanas. A familia ainda viaja hoje."
    },
    {
      "en": "He has been waiting for the bus for forty minutes. The bus is still not here.",
      "pt": "Ele tem esperado pelo onibus por quarenta minutos. O onibus ainda nao esta aqui."
    },
    {
      "en": "The class has been studying for the exam since Monday. The class is still studying now.",
      "pt": "A turma tem estudado para a prova desde segunda. A turma ainda estuda agora."
    },
    {
      "en": "My brother has been playing guitar for two hours. He is still playing music.",
      "pt": "Meu irmao tem tocado violao por duas horas. Ele ainda toca musica."
    },
    {
      "en": "The baby has been sleeping since noon. The baby is still sleeping quietly.",
      "pt": "O bebe tem dormido desde o meio dia. O bebe ainda dorme quieto."
    },
    {
      "en": "It has been raining all morning. The streets are still wet.",
      "pt": "Tem chovido a manha inteira. As ruas ainda estao molhadas."
    },
    {
      "en": "You have been talking on WhatsApp for an hour. You are still sending messages.",
      "pt": "Voce tem conversado pelo WhatsApp por uma hora. Voce ainda envia mensagens."
    },
    {
      "en": "The team has been preparing for the meeting since Tuesday. The team is still reviewing the slides.",
      "pt": "A equipe tem preparado para a reuniao desde terca. A equipe ainda revisa os slides."
    },
    {
      "en": "The customer has been complaining about the price for a long time. The customer is still looking for a better option.",
      "pt": "O cliente tem reclamado sobre o preco por muito tempo. O cliente ainda procura uma opcao melhor."
    },
    {
      "en": "I have been feeling sick since last night. I am still resting at home.",
      "pt": "Eu tenho me sentido mal desde ontem a noite. Eu ainda descanso em casa."
    },
    {
      "en": "He has been driving for six hours. He is still on the road.",
      "pt": "Ele tem dirigido por seis horas. Ele ainda esta na estrada."
    },
    {
      "en": "My friend has been shopping online since lunch. My friend is still comparing products.",
      "pt": "Meu amigo tem comprado online desde o almoco. Meu amigo ainda compara produtos."
    }
  ],
  "diaadia": [
    {
      "contexto": "No trabalho, voce fala sobre tarefas em andamento. Voce mostra quanto tempo a tarefa continua.",
      "en": "I have been working on this report for three days. I am still finishing it now.",
      "pt": "Eu tenho trabalhado neste relatorio por tres dias. Eu ainda estou terminando agora."
    },
    {
      "contexto": "Na viagem, voce fala sobre tempo de transporte. Voce mostra quanto tempo o deslocamento continua.",
      "en": "We have been driving since early morning. We are still on the highway.",
      "pt": "Nos temos dirigido desde cedo. Nos ainda estamos na estrada."
    },
    {
      "contexto": "No WhatsApp, voce explica por que esta atrasado. Voce mostra quanto tempo a conversa continua.",
      "en": "I have been checking messages for twenty minutes. I am still reading them now.",
      "pt": "Eu tenho checado mensagens por vinte minutos. Eu ainda estou lendo elas agora."
    },
    {
      "contexto": "Na reuniao, voce fala sobre discussao em andamento. Voce mostra quanto tempo a reuniao continua.",
      "en": "My boss has been discussing the budget for one hour. He is still talking about the numbers.",
      "pt": "Meu chefe tem discutido o orcamento por uma hora. Ele ainda esta falando sobre os numeros."
    },
    {
      "contexto": "Nas compras, voce fala sobre espera na loja. Voce mostra quanto tempo a espera continua.",
      "en": "She has been waiting for a fitting room for ten minutes. She is still holding her clothes.",
      "pt": "Ela tem esperado por um provador por dez minutos. Ela ainda esta segurando as roupas dela."
    },
    {
      "contexto": "Na saude, voce fala sobre sintomas. Voce mostra quanto tempo o problema continua.",
      "en": "He has been coughing for a week. He is still resting at home.",
      "pt": "Ele tem tossido por uma semana. Ele ainda esta descansando em casa."
    },
    {
      "contexto": "No estudo, voce fala sobre revisao. Voce mostra quanto tempo o estudo continua.",
      "en": "I have been reviewing my notes since afternoon. I am still preparing for the test.",
      "pt": "Eu tenho revisado minhas anotacoes desde a tarde. Eu ainda estou me preparando para a prova."
    }
  ],
  "vocabulario": [
    {
      "en": "for",
      "pt": "por / durante",
      "exemplo": "I have been reading this book for two days. I am still reading it."
    },
    {
      "en": "since",
      "pt": "desde",
      "exemplo": "She has been living here since 2020. She is still living here."
    },
    {
      "en": "still",
      "pt": "ainda",
      "exemplo": "They have been waiting for the train for thirty minutes. The train is still late."
    },
    {
      "en": "lately",
      "pt": "ultimamente",
      "exemplo": "He has been sleeping badly lately. He is still tired every morning."
    },
    {
      "en": "recently",
      "pt": "recentemente",
      "exemplo": "We have been working on a new project recently. We are still learning the details."
    },
    {
      "en": "all day",
      "pt": "o dia inteiro",
      "exemplo": "It has been raining all day. The streets are still wet."
    },
    {
      "en": "hours",
      "pt": "horas",
      "exemplo": "I have been studying for hours. My eyes are still tired."
    },
    {
      "en": "waiting",
      "pt": "esperando",
      "exemplo": "She has been waiting outside the clinic. She is still waiting for her turn."
    },
    {
      "en": "working",
      "pt": "trabalhando",
      "exemplo": "He has been working in the garden. He is still planting flowers."
    },
    {
      "en": "traveling",
      "pt": "viajando",
      "exemplo": "They have been traveling across Brazil. They are still looking for new places."
    },
    {
      "en": "learning",
      "pt": "aprendendo",
      "exemplo": "I have been learning English with this lesson. I am still practicing every day."
    },
    {
      "en": "talking",
      "pt": "conversando",
      "exemplo": "We have been talking on the phone. We are still discussing the trip."
    }
  ],
  "erros": [
    {
      "errado": "I am studying since two hours. (Eu estou estudando desde duas horas.)",
      "certo": "I have been studying for two hours. (Eu tenho estudado por duas horas.)",
      "porque": "The Brazilian learner often uses Present Continuous for duration. Present Perfect Continuous shows an activity that started in the past and continues now."
    },
    {
      "errado": "I have been waiting since two hours. (Eu tenho esperado desde duas horas.)",
      "certo": "I have been waiting for two hours. (Eu tenho esperado por duas horas.)",
      "porque": "Since marks a starting point in time. For marks a length of time."
    },
    {
      "errado": "She been working all day. (Ela tem trabalhado o dia inteiro.)",
      "certo": "She has been working all day. (Ela tem trabalhado o dia inteiro.)",
      "porque": "The auxiliary have or has is required before been. Without it the form is incomplete."
    },
    {
      "errado": "They have been study for one hour. (Eles tem estudado por uma hora.)",
      "certo": "They have been studying for one hour. (Eles tem estudado por uma hora.)",
      "porque": "After been the main verb needs the ing form. The base form study is not correct here."
    },
    {
      "errado": "I have been living in Rio last year. (Eu tenho morado no Rio no ano passado.)",
      "certo": "I lived in Rio last year. (Eu morei no Rio no ano passado.)",
      "porque": "Present Perfect Continuous does not fit a finished time period. Last year is past and closed."
    },
    {
      "errado": "I have been knowing him for years. (Eu tenho conhecido ele por anos.)",
      "certo": "I have known him for years. (Eu conheco ele por anos.)",
      "porque": "Know is a state verb, not an action verb. State verbs usually do not use the continuous form."
    },
    {
      "errado": "How long you have been waiting? (Quanto tempo voce tem esperado?)",
      "certo": "How long have you been waiting? (Quanto tempo voce tem esperado?)",
      "porque": "In questions the auxiliary have or has comes before the subject. The Brazilian word order often places the subject first."
    }
  ],
  "contraste": "The continuous form shows duration: I have been waiting for two hours, and the Portuguese translation is Eu tenho esperado por duas horas. The simple form shows result: I have waited for two hours, and the Portuguese translation is Eu esperei por duas horas. Use the continuous form when the activity is still relevant now. Use the simple form when the activity is finished and the result matters.",
  "pronuncia": "The words has been can sound like haz bin, and the Portuguese translation is tem sido. In fast speech the vowel in has can become a weak schwa, so it sounds like hiz bin. Place the main stress on the verb with ing, and the Portuguese translation keeps the duration clear.",
  "resumo": [
    "Use have been plus a verb with ing for duration.",
    "Add for or since to show the time.",
    "The activity usually continues up to now.",
    "Do not use this form for finished results."
  ],
  "checklist": [
    "Can you state how long an activity has been in progress?",
    "Did you choose have been or has been correctly?",
    "Did you use for for a length of time?",
    "Does the main verb end with ing?",
    "Is the activity still relevant now?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000601';

commit;
