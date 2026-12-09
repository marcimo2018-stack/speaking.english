begin;

update public.lessons set teach_content = $aula${
  "objetivo": "O aluno pratica saudacoes e apresentacoes em ingles. Ele aprende a dizer o nome e a cumprimentar pessoas. Ele usa frases simples para iniciar uma conversa. Ele entende respostas basicas em situacoes reais.",
  "situacao": "Maria chega a um encontro de amigos novos. Ela diz Hello, my name is Maria, que significa Oi, meu nome e Maria. Um amigo responde Hi, I am Joao, que significa Oi, eu sou Joao. Eles perguntam como esta o outro. Depois dizem Nice to meet you, que significa Prazer em conhecer voce. Todos usam frases curtas e educadas.",
  "regra": "Saudacoes abrem conversas em ingles. Hello e uma saudacao formal. Hi e uma saudacao casual. Em portugues usamos Oi, Bom dia, Tudo bem. Em ingles usamos Hello, Hi, Good morning. I am Maria significa Eu sou Maria. My name is Maria significa Meu nome e Maria. A pergunta What is your name significa Qual e o seu nome? A pergunta How are you significa Como esta? A resposta I am fine significa Eu estou bem.",
  "formula": "Use Hello, Hi ou Good morning. Use I am Ana ou My name is Ana. Use How are you para perguntar.",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "Escolha uma saudacao simples. Hello e formal e Hi e casual. Good morning serve pela manha."
    },
    {
      "titulo": "Frase afirmativa",
      "texto": "Diga seu nome com uma frase simples. I am Maria significa Eu sou Maria. My name is Maria significa Meu nome e Maria."
    },
    {
      "titulo": "Frase negativa",
      "texto": "Nega uma apresentacao com not. I am not Maria significa Eu nao sou Maria. My name is not Maria significa Meu nome nao e Maria."
    },
    {
      "titulo": "Frase pergunta",
      "texto": "Pergunte o nome do outro. A frase What is your name significa Qual e o seu nome? A frase How are you significa Como esta?"
    },
    {
      "titulo": "Resposta curta",
      "texto": "Responda com uma frase curta. I am fine significa Eu estou bem. Nice to meet you significa Prazer em conhecer voce."
    }
  ],
  "tabela": {
    "colunas": [
      "Forma",
      "Ingles",
      "Traducao",
      "Uso"
    ],
    "linhas": [
      [
        "Escolha a saudacao. Hello e formal.",
        "Hello, I am Ana. Hi, I am Ana.",
        "Oi, eu sou Ana. Oi, eu sou Ana.",
        "Use com pessoas novas. Use com amigos."
      ],
      [
        "Diga seu nome. I am e direto.",
        "I am Maria. My name is Maria.",
        "Eu sou Maria. Meu nome e Maria.",
        "Use para se apresentar. Use em conversa curta."
      ],
      [
        "Nega com not. Use depois de I am.",
        "I am not Maria. My name is not Maria.",
        "Eu nao sou Maria. Meu nome nao e Maria.",
        "Use para corrigir nome. Use para negar identidade."
      ],
      [
        "Pergunte o nome. Use What is your name.",
        "What is your name? How are you?",
        "Qual e o seu nome? Como esta?",
        "Use para conhecer pessoas. Use para iniciar conversa."
      ],
      [
        "Responda curto. Use I am fine.",
        "I am fine. Nice to meet you.",
        "Eu estou bem. Prazer em conhecer voce.",
        "Use para responder perguntas. Use para encerrar apresentacao."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "Hello, I am Maria.",
      "pt": "Ola, eu sou Maria."
    },
    {
      "en": "Hi, my name is Pedro.",
      "pt": "Oi, meu nome e Pedro."
    },
    {
      "en": "Good morning, how are you?",
      "pt": "Bom dia, como voce esta?"
    },
    {
      "en": "Good afternoon, nice to meet you.",
      "pt": "Boa tarde, prazer em conhecer voce."
    },
    {
      "en": "Good evening, are you from Brazil?",
      "pt": "Boa noite, voce e do Brasil?"
    },
    {
      "en": "What is your name?",
      "pt": "Qual e o seu nome?"
    },
    {
      "en": "Where are you from?",
      "pt": "De onde voce e?"
    },
    {
      "en": "I am from Sao Paulo.",
      "pt": "Eu sou de Sao Paulo."
    },
    {
      "en": "He is my teacher.",
      "pt": "Ele e meu professor."
    },
    {
      "en": "She is my colleague.",
      "pt": "Ela e minha colega."
    },
    {
      "en": "We are students.",
      "pt": "Nos somos estudantes."
    },
    {
      "en": "They are friends.",
      "pt": "Eles sao amigos."
    },
    {
      "en": "Please, call me Ana.",
      "pt": "Por favor, me chame de Ana."
    },
    {
      "en": "Thank you, see you later.",
      "pt": "Obrigado, ate logo."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "Good morning, I am the new manager.",
      "pt": "Bom dia, eu sou o novo gerente."
    },
    {
      "contexto": "viagem",
      "en": "Hello, I am here for vacation.",
      "pt": "Ola, eu estou aqui para ferias."
    },
    {
      "contexto": "whatsapp",
      "en": "Hi, how are you doing?",
      "pt": "Oi, como voce esta?"
    },
    {
      "contexto": "reuniao",
      "en": "Good afternoon, let us begin the meeting.",
      "pt": "Boa tarde, vamos comecar a reuniao."
    },
    {
      "contexto": "compras",
      "en": "Excuse me, where is the checkout?",
      "pt": "Com licenca, onde fica o caixa?"
    },
    {
      "contexto": "saude",
      "en": "Good morning, I have a headache.",
      "pt": "Bom dia, eu tenho dor de cabeca."
    },
    {
      "contexto": "estudo",
      "en": "Hello, I am your English teacher.",
      "pt": "Ola, eu sou seu professor de ingles."
    }
  ],
  "vocabulario": [
    {
      "en": "hello",
      "pt": "ola",
      "exemplo": "Hello, I am here."
    },
    {
      "en": "hi",
      "pt": "oi",
      "exemplo": "Hi, my name is Leo."
    },
    {
      "en": "good morning",
      "pt": "bom dia",
      "exemplo": "Good morning, teacher."
    },
    {
      "en": "good afternoon",
      "pt": "boa tarde",
      "exemplo": "Good afternoon, customer."
    },
    {
      "en": "good evening",
      "pt": "boa noite",
      "exemplo": "Good evening, friend."
    },
    {
      "en": "name",
      "pt": "nome",
      "exemplo": "What is your name?"
    },
    {
      "en": "meet",
      "pt": "conhecer",
      "exemplo": "Nice to meet you."
    },
    {
      "en": "from",
      "pt": "de",
      "exemplo": "I am from Rio."
    },
    {
      "en": "please",
      "pt": "por favor",
      "exemplo": "Please, sit down."
    },
    {
      "en": "thank you",
      "pt": "obrigado",
      "exemplo": "Thank you for help."
    },
    {
      "en": "see you",
      "pt": "ate logo",
      "exemplo": "See you tomorrow."
    },
    {
      "en": "how",
      "pt": "como",
      "exemplo": "How are you?"
    }
  ],
  "erros": [
    {
      "errado": "I am name Ana. (Eu sou nome Ana.)",
      "certo": "My name is Ana. (Meu nome e Ana.)",
      "porque": "Em ingles, o nome pertence a pessoa, por isso usamos posse com My. A traducao literal do portugues gera uma frase sem sentido."
    },
    {
      "errado": "How you are? (Como voce esta?)",
      "certo": "How are you? (Como voce esta?)",
      "porque": "A pergunta correta inverte o verbo e o sujeito depois de How. Em ingles, usamos are antes de you."
    },
    {
      "errado": "Nice to see you. (Prazer em ver voce.)",
      "certo": "Nice to meet you. (Prazer em conhecer voce.)",
      "porque": "See indica ver alguem que ja conhece. Meet indica conhecer alguem pela primeira vez."
    },
    {
      "errado": "Good morning at 8 pm. (Bom dia as 20 horas.)",
      "certo": "Good evening at 8 pm. (Boa noite as 20 horas.)",
      "porque": "Morning e para manha, enquanto evening e para fim de tarde ou inicio da noite. Good night e despedida, nao cumprimento."
    },
    {
      "errado": "I have twenty years. (Eu tenho vinte anos.)",
      "certo": "I am twenty years old. (Eu tenho vinte anos.)",
      "porque": "Em ingles, idade usa o verbo to be, nao o verbo to have. A frase com have soa como traducao literal."
    },
    {
      "errado": "Hi Ana how are you? (Oi Ana como voce esta?)",
      "certo": "Hi Ana, how are you? (Oi Ana, como voce esta?)",
      "porque": "A virgula separa o nome chamado na frase. Sem ela, o texto parece apressado e confuso."
    },
    {
      "errado": "Hey, what is up? (E ai, tudo bem?)",
      "certo": "Good morning, teacher. (Bom dia, professor.)",
      "porque": "Hey e informal demais, por isso use com amigos. Em sala de aula, prefira Hello ou Good morning."
    }
  ],
  "contraste": "A frase How are you (Como voce esta) serve para perguntar como a pessoa esta. A frase What is your name (Qual e o seu nome) serve para pedir o nome. Use a frase How are you depois de Hello ou Hi. Use a frase What is your name quando ainda nao conhece a pessoa.",
  "pronuncia": "Hello (Ola) tem duas silabas e comeca com som de H suave. Hi (Oi) e curto e pode soar como Hai em portugues. A frase My name is (Meu nome e) tem ritmo lento e faz uma pequena pausa depois de is.",
  "resumo": [
    "Hello e Hi (Oi e Ola) servem para cumprimentar.",
    "My name is (Meu nome e) serve para dizer seu nome.",
    "How are you (Como voce esta) serve para perguntar como a pessoa esta.",
    "Nice to meet you (Prazer em conhecer) serve para dizer prazer em conhecer."
  ],
  "checklist": [
    "Voce consegue usar Hello (Ola), Hi (Oi) e Good morning (Bom dia) em situacoes diferentes? Voce deve lembrar que Good morning e para manha.",
    "Voce consegue dizer My name is (Meu nome e) sem traduzir como I am name (Eu sou nome)? Voce deve lembrar que o nome e uma posse.",
    "Voce consegue fazer a pergunta How are you (Como voce esta) com a ordem correta? Voce deve lembrar que are vem antes de you.",
    "Voce consegue usar Nice to meet you (Prazer em conhecer) no primeiro encontro? Voce deve lembrar que meet indica conhecer pela primeira vez.",
    "Voce consegue escolher Good evening (Boa noite) ou Good night (Boa noite) sem confundir cumprimento e despedida? Voce deve lembrar que Good night e despedida."
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000201';

update public.lessons set teach_content = $aula${
  "objetivo": "Nesta licao o aluno vai aprender frases simples para pedir comida e bebida. O foco e usar formas educadas e diretas em restaurantes. O aluno tambem vai praticar afirmacoes, negacoes, perguntas e respostas curtas.",
  "situacao": "Imagine que o aluno chega em uma lanchonete na Inglaterra. Ele esta com fome e quer pedir um cafe e um sanduiche. O atendente pergunta se ele deseja mais alguma coisa. O aluno precisa dizer o que quer e o que nao quer. Ele tambem pode perguntar o preco antes de escolher.",
  "regra": "Em ingles, pedidos simples usam sujeito, verbo e objeto. O verbo want significa querer e soa mais direto. A expressao would like significa gostaria de e soa mais educada. Em portugues tambem existe diferenca entre quero e gostaria de. Em restaurantes a forma educada soa mais natural. O aluno pode usar I would like para pedir algo. O aluno pode usar I do not want para recusar algo. Em perguntas simples usamos Do you want para perguntar se a pessoa quer. Em perguntas educadas usamos Would you like para oferecer algo. As respostas curtas usam Yes, I do ou No, I do not.",
  "formula": "A formula principal e I would like + item para pedir educadamente. As outras formas usam I do not want + item, Do you want + item e Would you like + item.",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "Primeiro o aluno escolhe se quer ser educado ou direto. A forma educada usa I would like a coffee, que significa eu gostaria de um cafe. A forma direta usa I want a coffee, que significa eu quero um cafe."
    },
    {
      "titulo": "afirmativa",
      "texto": "Na afirmativa o aluno coloca o verbo antes do item desejado. Exemplo educado: I would like a sandwich, que significa eu gostaria de um sanduiche. Exemplo direto: I want a juice, que significa eu quero um suco."
    },
    {
      "titulo": "negativa",
      "texto": "Na negativa o aluno usa do not antes do verbo want. Exemplo: I do not want tea, que significa eu nao quero cha. Exemplo educado: I would not like fish, que significa eu nao gostaria de peixe."
    },
    {
      "titulo": "pergunta",
      "texto": "Na pergunta simples o aluno coloca Do you want a coffee, que significa voce quer um cafe. Na pergunta educada o aluno coloca Would you like a juice, que significa voce gostaria de um suco. O aluno tambem pode usar Yes, I do ou No, I do not para responder depois."
    },
    {
      "titulo": "resposta curta",
      "texto": "A resposta curta confirma ou recusa sem repetir todo o pedido. Para sim o aluno diz Yes, I do, que significa sim, eu quero. Para nao o aluno diz No, I do not, que significa nao, eu nao quero."
    }
  ],
  "tabela": {
    "colunas": [
      "frase em ingles",
      "traducao em portugues",
      "uso"
    ],
    "linhas": [
      [
        "I would like a coffee. I would like a juice.",
        "Eu gostaria de um cafe. Eu gostaria de um suco.",
        "Use esta forma para pedir bebidas de modo educado. Esta forma e mais formal do que I want."
      ],
      [
        "I want a sandwich. I want a salad.",
        "Eu quero um sanduiche. Eu quero uma salada.",
        "Use esta forma para pedir comida de modo direto. Esta forma e comum em conversas informais."
      ],
      [
        "I do not want tea. I do not want fish.",
        "Eu nao quero cha. Eu nao quero peixe.",
        "Use esta forma para recusar algo com clareza. Esta forma e direta e evita mal entendidos."
      ],
      [
        "Would you like a coffee? Would you like a juice?",
        "Voce gostaria de um cafe? Voce gostaria de um suco?",
        "Use esta forma para oferecer algo educadamente. Esta forma e comum em restaurantes e cafeterias."
      ],
      [
        "Yes, I do. No, I do not.",
        "Sim, eu quero. Nao, eu nao quero.",
        "Use estas respostas para confirmar ou recusar rapidamente. Estas respostas evitam repetir todo o pedido."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I am hungry. I need food.",
      "pt": "Eu estou com fome. Eu preciso de comida. Esta frase mostra necessidade."
    },
    {
      "en": "I am thirsty. I need water.",
      "pt": "Eu estou com sede. Eu preciso de agua. Esta frase mostra necessidade de bebida."
    },
    {
      "en": "Can I have water, please? I am thirsty.",
      "pt": "Posso ter agua, por favor? Eu estou com sede. Use para pedir bebida."
    },
    {
      "en": "I would like coffee. It is hot.",
      "pt": "Eu gostaria de cafe. Ele e quente. Use para pedir uma bebida quente."
    },
    {
      "en": "Can I see the menu? I want to choose.",
      "pt": "Posso ver o cardapio? Eu quero escolher. Use para pedir a lista de comidas."
    },
    {
      "en": "Can I have the bill, please? I am ready.",
      "pt": "Posso ter a conta, por favor? Eu estou pronto. Use para pedir o valor."
    },
    {
      "en": "For here or to go? Please choose.",
      "pt": "Para comer aqui ou para levar? Escolha por favor. Use quando a pessoa faz a pergunta."
    },
    {
      "en": "Can I get it to go? I will eat at home.",
      "pt": "Posso levar para casa? Eu vou comer em casa. Use quando nao quer comer no local."
    },
    {
      "en": "I do not eat meat. I eat vegetables.",
      "pt": "Eu nao como carne. Eu como vegetais. Use para dizer sua preferencia."
    },
    {
      "en": "I have a nut allergy. Please be careful.",
      "pt": "Eu tenho alergia a nozes. Tenha cuidado por favor. Use para proteger sua saude."
    },
    {
      "en": "Can I have more napkins? I need them.",
      "pt": "Posso ter mais guardanapos? Eu preciso deles. Use quando precisa de itens."
    },
    {
      "en": "The food is hot. It is good.",
      "pt": "A comida esta quente. Ela e boa. Use para descrever o prato."
    },
    {
      "en": "I am full. I do not want more.",
      "pt": "Eu estou satisfeito. Eu nao quero mais. Use quando nao quer comida."
    },
    {
      "en": "Can I pay with card? I do not have cash.",
      "pt": "Posso pagar com cartao? Eu nao tenho dinheiro. Use para perguntar o metodo."
    }
  ],
  "diaadia": [
    {
      "contexto": "No trabalho, voce pode pedir comida no escritorio. Voce precisa ser educado e claro. Esta frase ajuda a pedir um lanche.",
      "en": "I would like a sandwich and water, please. I am hungry.",
      "pt": "Eu gostaria de um sanduiche e agua, por favor. Eu estou com fome. Use esta frase para pedir no trabalho."
    },
    {
      "contexto": "Na viagem, voce pede comida em outro pais. Voce pode estar com fome ou sede. Use frases simples no restaurante.",
      "en": "Can I have a plate of rice and chicken, please? I am hungry.",
      "pt": "Posso ter um prato de arroz e frango, por favor? Eu estou com fome. Esta frase e util no restaurante."
    },
    {
      "contexto": "No WhatsApp, voce avisa um amigo que vai chegar tarde. Voce tambem pode pedir ajuda para escolher comida. Use mensagens curtas e educadas.",
      "en": "I am late. Can I have a quick snack?",
      "pt": "Eu estou atrasado. Posso ter um lanche rapido? Use esta frase no aplicativo."
    },
    {
      "contexto": "Na reuniao, voce pode pedir agua ou cafe. Voce deve falar baixo e ser educado. Esta frase ajuda durante a conversa.",
      "en": "Can I have a cup of water, please? I am thirsty.",
      "pt": "Posso ter uma xicara de agua, por favor? Eu estou com sede. Use esta frase na reuniao."
    },
    {
      "contexto": "Nas compras, voce escolhe alimentos no mercado. Voce pode perguntar o preco de um item. Use frases diretas.",
      "en": "How much is the cheese? I want to pay.",
      "pt": "Quanto custa o queijo? Eu quero pagar. Esta frase serve no mercado."
    },
    {
      "contexto": "Na saude, voce fala sobre alimentos que fazem mal. Voce pode dizer que tem alergia. Use frases claras no restaurante.",
      "en": "I have a peanut allergy. Please do not bring peanuts.",
      "pt": "Eu tenho alergia a amendoim. Por favor nao traga amendoim. Esta frase protege sua saude."
    },
    {
      "contexto": "No estudo, voce pode pedir comida no cafe da escola. Voce precisa de energia para aprender. Use frases educadas.",
      "en": "Can I have a fruit and some tea? I need energy.",
      "pt": "Posso ter uma fruta e um pouco de cha? Eu preciso de energia. Esta frase ajuda no intervalo."
    }
  ],
  "vocabulario": [
    {
      "en": "food",
      "pt": "comida. Esta palavra fala de alimentos. Use no restaurante.",
      "exemplo": "The food is good. A comida e boa. Use food for meals."
    },
    {
      "en": "drink",
      "pt": "bebida. Esta palavra fala de agua, cafe ou suco. Use para pedir algo para beber.",
      "exemplo": "I want a drink. Eu quero uma bebida. Drink can be water or juice."
    },
    {
      "en": "menu",
      "pt": "cardapio. Esta palavra mostra as comidas. Use para escolher o prato.",
      "exemplo": "Can I see the menu? Posso ver o cardapio? The menu has prices."
    },
    {
      "en": "bill",
      "pt": "conta. Esta palavra fala do valor a pagar. Use no final da refeicao.",
      "exemplo": "Can I have the bill? Posso ter a conta? The bill is on the table."
    },
    {
      "en": "waiter",
      "pt": "garcom. Esta palavra fala da pessoa que traz a comida. Use para chamar atencao.",
      "exemplo": "The waiter is nice. O garcom e simpatico. Waiter helps in the restaurant."
    },
    {
      "en": "hungry",
      "pt": "com fome. Esta palavra fala da sensacao de querer comer. Use antes do pedido.",
      "exemplo": "I am hungry. Eu estou com fome. Hungry people need food."
    },
    {
      "en": "thirsty",
      "pt": "com sede. Esta palavra fala da sensacao de querer beber. Use para pedir agua.",
      "exemplo": "I am thirsty. Eu estou com sede. Thirsty people need water."
    },
    {
      "en": "order",
      "pt": "pedido. Esta palavra fala do que voce quer. Use ao falar com o garcom.",
      "exemplo": "My order is ready. Meu pedido esta pronto. Order can be food or drink."
    },
    {
      "en": "pay",
      "pt": "pagar. Esta palavra fala de dar dinheiro. Use no caixa.",
      "exemplo": "I pay with cash. Eu pago com dinheiro. Pay can be card or cash."
    },
    {
      "en": "takeout",
      "pt": "para levar. Esta palavra fala de comida fora do local. Use no balcao.",
      "exemplo": "This is takeout. Isto e para levar. Takeout food goes home."
    },
    {
      "en": "for here",
      "pt": "para comer aqui. Esta frase fala de consumir no local. Use no restaurante.",
      "exemplo": "It is for here. Isto e para comer aqui. For here means in the place."
    },
    {
      "en": "allergy",
      "pt": "alergia. Esta palavra fala de problemas com alimentos. Use antes de pedir.",
      "exemplo": "I have an allergy. Eu tenho uma alergia. Allergy is important to say."
    }
  ],
  "erros": [
    {
      "errado": "I want a water.",
      "certo": "I would like a glass of water. Eu gostaria de um copo de agua.",
      "porque": "A frase soa muito direta e usa agua como se fosse um objeto solto. Use would like e um copo para pedir de forma educada e natural."
    },
    {
      "errado": "Can have I a pizza?",
      "certo": "Can I have a pizza? Posso pedir uma pizza?",
      "porque": "A ordem da pergunta esta errada. Em ingles o sujeito vai depois do verbo can."
    },
    {
      "errado": "Give me coffee.",
      "certo": "Could I have a coffee, please? Posso pedir um cafe, por favor?",
      "porque": "Pedir com give me soe como ordem. Acrescente could I have e please para ficar educado."
    },
    {
      "errado": "I want apple.",
      "certo": "I would like an apple. Eu gostaria de uma maca.",
      "porque": "Apple e um substantivo contavel no singular. Ele precisa de artigo ou de um plural natural."
    },
    {
      "errado": "I make a sandwich.",
      "certo": "I would like a sandwich. Eu gostaria de um sanduiche.",
      "porque": "Make significa produzir ou preparar comida. Para pedir algo no restaurante use would like ou order."
    },
    {
      "errado": "Do you have some milk?",
      "certo": "Do you have any milk? Voce tem leite?",
      "porque": "Em perguntas comuns use any. Some aparece mais em pedidos ou ofertas, como Can I have some milk."
    },
    {
      "errado": "I am hungry, I want food now.",
      "certo": "I am hungry. Can I order now? Eu estou com fome. Posso pedir agora?",
      "porque": "A frase original pode parecer impaciente. Um pedido simples com can I order soa mais educado e claro."
    }
  ],
  "contraste": "Compare I want com I would like. I want e direto e pode soar rude. I would like e educado e ideal para pedidos. Use I would like para pedir comida e bebida com cortesia.",
  "pronuncia": "Diga would como wud, com som de u curto. I would like soa como ai wud laik. Em pedidos simples, use ritmo calmo e termine com please.",
  "resumo": [
    "Use I would like para pedir.",
    "Use a glass of para agua.",
    "Use please no final.",
    "Use any em perguntas."
  ],
  "checklist": [
    "Eu sei dizer I would like em vez de I want?",
    "Eu sei pedir um copo de agua?",
    "Eu sei usar please em pedidos?",
    "Eu sei fazer perguntas com Can I have?",
    "Eu sei usar any em perguntas?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000202';

commit;
