begin;

update public.lessons set teach_content = $aula${
  "objetivo": "Aprender a cumprimentar em ingles. Aprender a dizer o nome e perguntar o nome de outra pessoa. Aprender a responder de forma educada em uma conversa inicial.",
  "situacao": "Dois estudantes se encontram na escola. Um diz Hello (Oi) e pergunta o nome do outro. O outro diz I am Ana (Eu sou Ana) e pergunta How are you (Como esta voce). O primeiro diz I am fine (Estou bem) e diz Nice to meet you (Prazer em conhecer voce). Eles terminam com Goodbye (Adeus) e se sentam juntos.",
  "regra": "Em ingles, saudacoes simples funcionam como em portugues. Hello serve para Oi e Hi serve para Oi mais informal. I am Ana significa Eu sou Ana, sem usar meu nome em ingles. Nice to meet you significa Prazer em conhecer voce. How are you significa Como esta voce e pede um estado, nao a localizacao. Good morning significa Bom dia e Good evening significa Boa noite. Goodbye significa Adeus e Bye significa Tchau. Em conversas formais use Hello e Good morning. Em conversas informais use Hi e Bye. A ordem das palavras em perguntas de nome pode mudar, mas a educacao segue a mesma intencao do portugues.",
  "formula": "Comece com Hello ou Hi. Diga I am seu nome. Pergunte How are you e encerre com Goodbye.",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "Escolha o nivel da conversa antes de falar. Use Hello para situacoes formais e Hi para situacoes informais. Use Good morning de manha e Good evening para a noite."
    },
    {
      "titulo": "Afirmativa",
      "texto": "Na forma afirmativa diga Hello, I am Paulo. Isso significa Oi, eu sou Paulo. Se quiser ser educado, diga Nice to meet you, que significa Prazer em conhecer voce."
    },
    {
      "titulo": "Negativa",
      "texto": "Para negar uma apresentacao, use I am not Maria. Isso significa Eu nao sou Maria. Em respostas negativas, use No, I am not."
    },
    {
      "titulo": "Pergunta",
      "texto": "Para perguntar o nome, use What is your name. Isso significa Qual e o seu nome. Para perguntar como esta, use How are you."
    },
    {
      "titulo": "Resposta curta",
      "texto": "Responda perguntas com frases curtas e educadas. Use Yes, I am quando for sim e No, I am not quando for nao. Use I am fine, thank you para dizer Estou bem, obrigado."
    }
  ],
  "tabela": {
    "colunas": [
      "Ingles",
      "Portugues",
      "Uso"
    ],
    "linhas": [
      [
        "Hello",
        "Oi",
        "Formal ou neutro"
      ],
      [
        "Hi",
        "Oi",
        "Informal"
      ],
      [
        "I am Ana",
        "Eu sou Ana",
        "Afirmativa"
      ],
      [
        "What is your name",
        "Qual e o seu nome",
        "Pergunta"
      ],
      [
        "Goodbye",
        "Adeus",
        "Despedida"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "Hello. My name is Ana. Nice to meet you.",
      "pt": "Ola. Meu nome e Ana. Prazer em conhecer voce."
    },
    {
      "en": "Hi. I am Pedro. What is your name?",
      "pt": "Oi. Eu sou Pedro. Qual e o seu nome?"
    },
    {
      "en": "Good morning. How are you today?",
      "pt": "Bom dia. Como voce esta hoje?"
    },
    {
      "en": "Good afternoon. It is nice to see you.",
      "pt": "Boa tarde. E bom ver voce."
    },
    {
      "en": "Good evening. My name is Julia. This is my friend Tom.",
      "pt": "Boa noite. Meu nome e Julia. Esta e meu amigo Tom."
    },
    {
      "en": "Nice to meet you too. Where are you from?",
      "pt": "Prazer em conhecer voce tambem. De onde voce e?"
    },
    {
      "en": "I am from Brazil. I live in Sao Paulo.",
      "pt": "Eu sou do Brasil. Eu moro em Sao Paulo."
    },
    {
      "en": "How is it going? I am very well.",
      "pt": "Como vai? Eu estou muito bem."
    },
    {
      "en": "What do you do? I am a teacher.",
      "pt": "O que voce faz? Eu sou professor."
    },
    {
      "en": "See you later. Have a good day.",
      "pt": "Ate logo. Tenha um bom dia."
    },
    {
      "en": "Excuse me. Can I ask your name?",
      "pt": "Com licenca. Posso perguntar seu nome?"
    },
    {
      "en": "This is my colleague. Her name is Maria.",
      "pt": "Esta e minha colega. O nome dela e Maria."
    },
    {
      "en": "Are you okay? Yes, I am fine.",
      "pt": "Voce esta bem? Sim, eu estou bem."
    },
    {
      "en": "Thank you. It was nice talking to you.",
      "pt": "Obrigado. Foi bom falar com voce."
    }
  ],
  "diaadia": [
    {
      "contexto": "Trabalho. Voce encontra um colega novo no escritorio. Fale com ele de forma educada.",
      "en": "Good morning. My name is Lucas. Nice to meet you.",
      "pt": "Bom dia. Meu nome e Lucas. Prazer em conhecer voce."
    },
    {
      "contexto": "Viagem. Voce esta em um hotel. Precisa falar com a recepcao.",
      "en": "Hello. I am here for a room. Can you help me?",
      "pt": "Ola. Eu estou aqui para um quarto. Voce pode me ajudar?"
    },
    {
      "contexto": "WhatsApp. Voce escreve para um amigo novo no aplicativo. Envie uma saudacao.",
      "en": "Hi. This is Bruno. How are you today?",
      "pt": "Oi. Aqui e o Bruno. Como voce esta hoje?"
    },
    {
      "contexto": "Reuniao. Voce entra em uma reuniao online. Se apresente para o grupo.",
      "en": "Hello. My name is Carla. I am happy to join the meeting.",
      "pt": "Ola. Meu nome e Carla. Eu fico feliz em entrar na reuniao."
    },
    {
      "contexto": "Compras. Voce esta em uma loja. Fale com o vendedor para pedir ajuda.",
      "en": "Excuse me. Good afternoon. Can you help me find a shirt?",
      "pt": "Com licenca. Boa tarde. Voce pode me ajudar a achar uma camisa?"
    },
    {
      "contexto": "Saude. Voce esta em uma clinica. Precisa falar com a enfermeira.",
      "en": "Good morning. My name is Diego. I am here for an appointment.",
      "pt": "Bom dia. Meu nome e Diego. Eu estou aqui para uma consulta."
    },
    {
      "contexto": "Estudo. Voce esta em uma sala de aula. Fale com um novo professor.",
      "en": "Hello. My name is Nina. Nice to meet you, teacher.",
      "pt": "Ola. Meu nome e Nina. Prazer em conhecer voce, professor."
    }
  ],
  "vocabulario": [
    {
      "en": "Hello",
      "pt": "Ola. E um cumprimento comum. Use em qualquer horario.",
      "exemplo": "Hello. My name is Ana. Nice to meet you."
    },
    {
      "en": "Hi",
      "pt": "Oi. E mais informal. Use com amigos ou colegas.",
      "exemplo": "Hi. How are you today?"
    },
    {
      "en": "Good morning",
      "pt": "Bom dia. Use antes do meio dia. E educado e claro.",
      "exemplo": "Good morning. How are you?"
    },
    {
      "en": "Good afternoon",
      "pt": "Boa tarde. Use depois do meio dia. E comum em lojas.",
      "exemplo": "Good afternoon. Can you help me?"
    },
    {
      "en": "Good evening",
      "pt": "Boa noite. Use a noite ao chegar. Pode ser saudacao.",
      "exemplo": "Good evening. Nice to meet you."
    },
    {
      "en": "Nice to meet you",
      "pt": "Prazer em conhecer voce. Use na primeira conversa. E educado.",
      "exemplo": "Nice to meet you. My name is Pedro."
    },
    {
      "en": "My name is",
      "pt": "Meu nome e. Use para se apresentar. E simples e claro.",
      "exemplo": "My name is Julia. I am from Brazil."
    },
    {
      "en": "What is your name",
      "pt": "Qual e o seu nome. Use para perguntar o nome. E educado.",
      "exemplo": "What is your name? My name is Lucas."
    },
    {
      "en": "How are you",
      "pt": "Como voce esta. Use para perguntar pelo bem estar. E comum.",
      "exemplo": "How are you? I am fine."
    },
    {
      "en": "Where are you from",
      "pt": "De onde voce e. Use para perguntar a origem. E simples.",
      "exemplo": "Where are you from? I am from Brazil."
    },
    {
      "en": "See you later",
      "pt": "Ate logo. Use para despedida informal. E curto e comum.",
      "exemplo": "See you later. Have a good day."
    },
    {
      "en": "Thank you",
      "pt": "Obrigado ou obrigada. Use para agradecer. E educado.",
      "exemplo": "Thank you. It was nice talking to you."
    }
  ],
  "erros": [
    {
      "errado": "How you are? (Como voce esta?)",
      "certo": "How are you? (Como voce esta?)",
      "porque": "A pergunta correta inverte are e you. Essa ordem e obrigatoria em ingles."
    },
    {
      "errado": "I have 25 years. (Eu tenho 25 anos.)",
      "certo": "I am 25 years old. (Eu tenho 25 anos.)",
      "porque": "Em ingles a idade usa o verbo to be. Use years old para dizer a idade."
    },
    {
      "errado": "Nice to see you. (Prazer em ver voce.)",
      "certo": "Nice to meet you. (Prazer em conhecer voce.)",
      "porque": "Use meet na primeira conversa com a pessoa. Use see para quem voce ja viu antes."
    },
    {
      "errado": "I am called Ana. (Eu sou chamada Ana.)",
      "certo": "My name is Ana. (Meu nome e Ana.)",
      "porque": "A forma natural para se apresentar usa My name is. I am called pode soar estranho na conversa."
    },
    {
      "errado": "I am Brazil. (Eu sou Brasil.)",
      "certo": "I am from Brazil. (Eu sou do Brasil.)",
      "porque": "Use from para dizer o pais de origem. Sem from a frase soa errada."
    },
    {
      "errado": "Good night. (Boa noite.)",
      "certo": "Good evening. (Boa noite.)",
      "porque": "Use Good evening ao chegar a noite. Use Good night para despedida ou ir dormir."
    },
    {
      "errado": "What your name? (Qual e o seu nome?)",
      "certo": "What is your name? (Qual e o seu nome?)",
      "porque": "A frase precisa do verbo is. Sem is a pergunta fica incompleta."
    }
  ],
  "contraste": "A estrutura mais confundida e Nice to meet you para primeira vez e Nice to see you para reencontro. Nice to meet you significa Prazer em conhecer voce. Nice to see you significa Prazer em ver voce de novo. Use a primeira quando a pessoa for nova.",
  "pronuncia": "Good morning tem ritmo com forca na palavra Good, que significa Bom dia. How are you sobe no final, pois significa Como voce esta. Hi soa curto e Hello soa mais longo, ambos significam Ola.",
  "resumo": [
    "Hello e um cumprimento formal.",
    "Hi e um cumprimento informal.",
    "My name is e para falar o nome.",
    "How are you e para iniciar a conversa."
  ],
  "checklist": [
    "Voce consegue dizer Hello para uma pessoa nova?",
    "Voce consegue dizer Hi para um amigo?",
    "Voce usa My name is para falar o nome?",
    "Voce pergunta How are you com a ordem correta?",
    "Voce usa from para dizer a origem?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000201';

update public.lessons set teach_content = $aula${
  "objetivo": "O aluno aprende palavras de familia, comida e objetos. O aluno usa have e has para falar do que tem. O aluno faz perguntas simples sobre coisas comuns. O aluno responde com sim ou nao.",
  "situacao": "Ana esta na cozinha com a familia dela. Ela olha um prato, uma caneca e uma mesa. O pai dela come arroz e feijao. A mae dela pergunta se Ana tem suco. Ana diz que tem um copo de suco. O irmao dela mostra um telefone novo.",
  "regra": "Em ingles, familia, comida e objetos usam palavras simples como mother, father, rice, table. O verbo have significa ter ou haver, como ter em portugues. Use I have, you have, we have, they have. Use he has, she has, it has. Em perguntas, coloque Do antes de I, you, we, they. Em perguntas, coloque Does antes de he, she, it. Em negativo, use do not ou does not antes do verbo have. Respostas curtas usam do ou does, nao repita o verbo have. Portugues muda o verbo com cada pessoa, mas ingles muda apenas has na terceira pessoa.",
  "formula": "Sujeito + have/has + objeto. Sujeito + do/does not + have + objeto. Do/Does + sujeito + have + objeto? Yes/No + sujeito + do/does.",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "Escolha a forma desejada: falar, negar, perguntar ou responder. Use familia, comida e objetos como palavras principais. Pense em quem fala e no que voce quer dizer."
    },
    {
      "titulo": "afirmativa",
      "texto": "Use have ou has para dizer que tem algo. Exemplo: I have a sister. Eu tenho uma irma."
    },
    {
      "titulo": "negativa",
      "texto": "Use do not have ou does not have para negar. Exemplo: I do not have a phone. Eu nao tenho um telefone."
    },
    {
      "titulo": "pergunta",
      "texto": "Use Do ou Does no inicio da pergunta. Exemplo: Do you have milk? Voce tem leite?"
    },
    {
      "titulo": "resposta curta",
      "texto": "Responda com yes ou no e use do ou does. Exemplo: Yes, I do. Sim, eu tenho."
    }
  ],
  "tabela": {
    "colunas": [
      "frase em ingles",
      "significado",
      "tipo"
    ],
    "linhas": [
      [
        "I have a mother.",
        "Eu tenho uma mae.",
        "afirmativa"
      ],
      [
        "She has rice and beans.",
        "Ela tem arroz e feijao.",
        "afirmativa"
      ],
      [
        "I do not have a phone.",
        "Eu nao tenho um telefone.",
        "negativa"
      ],
      [
        "Do you have milk?",
        "Voce tem leite?",
        "pergunta"
      ],
      [
        "Yes, I do.",
        "Sim, eu tenho.",
        "resposta curta"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "This is my family. My mother is kind. My father is tall.",
      "pt": "Esta e a minha familia. Minha mae e gentil. Meu pai e alto."
    },
    {
      "en": "I have one sister. She likes bread. We eat bread at home.",
      "pt": "Eu tenho uma irma. Ela gosta de pao. Nos comemos pao em casa."
    },
    {
      "en": "My brother has a phone. The phone is new. He uses the phone every day.",
      "pt": "Meu irmao tem um celular. O celular e novo. Ele usa o celular todo dia."
    },
    {
      "en": "There is water on the table. The table is brown. I drink water at school.",
      "pt": "Ha agua na mesa. A mesa e marrom. Eu bebo agua na escola."
    },
    {
      "en": "My grandmother makes soup. The soup is hot. I eat soup with bread.",
      "pt": "Minha avo faz sopa. A sopa e quente. Eu como sopa com pao."
    },
    {
      "en": "My grandfather reads the book. The book is old. He puts the book on the shelf.",
      "pt": "Meu avo le o livro. O livro e velho. Ele coloca o livro na prateleira."
    },
    {
      "en": "I eat an apple every day. The apple is red. It is sweet.",
      "pt": "Eu como uma ma cada dia. A ma e vermelha. Ela e doce."
    },
    {
      "en": "This is my chair. The chair is blue. I sit on the chair at work.",
      "pt": "Esta e a minha cadeira. A cadeira e azul. Eu sento na cadeira no trabalho."
    },
    {
      "en": "My mother and father cook rice. The rice is in the pot. We eat rice with meat.",
      "pt": "Minha mae e meu pai cozinham arroz. O arroz esta na panela. Nos comemos arroz com carne."
    },
    {
      "en": "The phone is in my bag. My bag is black. I call my sister with the phone.",
      "pt": "O celular esta na minha bolsa. Minha bolsa e preta. Eu ligo para minha irma com o celular."
    },
    {
      "en": "My sister drinks coffee. Coffee is hot. She drinks coffee in the morning.",
      "pt": "Minha irma bebe cafe. O cafe e quente. Ela bebe cafe de manha."
    },
    {
      "en": "There is a plate on the table. The plate is white. I put food on the plate.",
      "pt": "Ha um prato na mesa. O prato e branco. Eu coloco comida no prato."
    },
    {
      "en": "My brother plays with the ball. The ball is big. We play in the street.",
      "pt": "Meu irmao brinca com a bola. A bola e grande. Nos brincamos na rua."
    },
    {
      "en": "I see my family at home. We eat food together. The house is clean.",
      "pt": "Eu vejo minha familia em casa. Nos comemos comida juntos. A casa e limpa."
    }
  ],
  "diaadia": [
    {
      "contexto": "Voce esta no trabalho. Precisa falar de um objeto. Fale com um colega.",
      "en": "The computer is on the desk. My chair is comfortable. I work with my team.",
      "pt": "O computador esta na mesa. Minha cadeira e confortavel. Eu trabalho com minha equipe."
    },
    {
      "contexto": "Voce esta em viagem. Precisa pedir comida. Use frases simples.",
      "en": "I want water, please. The bread is good. My bag is under the table.",
      "pt": "Eu quero agua, por favor. O pao e bom. Minha bolsa esta embaixo da mesa."
    },
    {
      "contexto": "Voce escreve no WhatsApp. Precisa falar da familia. Use mensagens curtas.",
      "en": "My mother is at home. My brother has a phone. We send photos every day.",
      "pt": "Minha mae esta em casa. Meu irmao tem um celular. Nos mandamos fotos todo dia."
    },
    {
      "contexto": "Voce esta em reuniao. Precisa falar de comida. Seja educado.",
      "en": "We need time for lunch. The food is ready. Please take a plate.",
      "pt": "Nos precisamos de tempo para o almoco. A comida esta pronta. Por favor, pegue um prato."
    },
    {
      "contexto": "Voce esta nas compras. Precisa falar de objetos. Fale com o vendedor.",
      "en": "I want a new phone. The table is too big. Do you have a smaller chair?",
      "pt": "Eu quero um celular novo. A mesa e grande demais. Voce tem uma cadeira menor?"
    },
    {
      "contexto": "Voce esta no medico. Precisa falar de comida. Diga o que sente.",
      "en": "I eat fruit every day. The water is important. My stomach is not good.",
      "pt": "Eu como fruta todo dia. A agua e importante. Meu estomago nao esta bom."
    },
    {
      "contexto": "Voce esta estudando. Precisa falar de objetos. Use frases simples.",
      "en": "My book is on the table. The pen is blue. I study with my sister.",
      "pt": "Meu livro esta na mesa. A caneta e azul. Eu estudo com minha irma."
    }
  ],
  "vocabulario": [
    {
      "en": "mother",
      "pt": "mae",
      "exemplo": "My mother cooks food. She is very kind. Minha mae cozinha comida. Ela e muito gentil."
    },
    {
      "en": "father",
      "pt": "pai",
      "exemplo": "My father works at home. He drinks water. Meu pai trabalha em casa. Ele bebe agua."
    },
    {
      "en": "sister",
      "pt": "irma",
      "exemplo": "My sister has a book. The book is new. Minha irma tem um livro. O livro e novo."
    },
    {
      "en": "brother",
      "pt": "irmao",
      "exemplo": "My brother eats bread. He is tall. Meu irmao come pao. Ele e alto."
    },
    {
      "en": "apple",
      "pt": "ma",
      "exemplo": "This apple is red. I eat an apple every day. Esta ma e vermelha. Eu como uma ma todo dia."
    },
    {
      "en": "bread",
      "pt": "pao",
      "exemplo": "The bread is warm. We eat bread with soup. O pao e quente. Nos comemos pao com sopa."
    },
    {
      "en": "water",
      "pt": "agua",
      "exemplo": "The water is cold. I drink water at school. A agua e fria. Eu bebo agua na escola."
    },
    {
      "en": "phone",
      "pt": "celular",
      "exemplo": "The phone is black. My mother calls me with the phone. O celular e preto. Minha mae me liga com o celular."
    },
    {
      "en": "table",
      "pt": "mesa",
      "exemplo": "The table is brown. The plate is on the table. A mesa e marrom. O prato esta na mesa."
    },
    {
      "en": "chair",
      "pt": "cadeira",
      "exemplo": "This chair is blue. I sit on the chair. Esta cadeira e azul. Eu sento na cadeira."
    },
    {
      "en": "plate",
      "pt": "prato",
      "exemplo": "The plate is white. I put food on the plate. O prato e branco. Eu coloco comida no prato."
    },
    {
      "en": "book",
      "pt": "livro",
      "exemplo": "The book is old. My brother reads the book. O livro e velho. Meu irmao le o livro."
    }
  ],
  "erros": [
    {
      "errado": "This is the my mother esta errado. Use This is my mother para falar da familia.",
      "certo": "This is my mother esta correto. Esta frase significa minha mae.",
      "porque": "We do not use the before my mother. The word my already shows possession."
    },
    {
      "errado": "I like apple esta errado. Use I like apples para falar de gostos.",
      "certo": "I like apples esta correto. Esta frase significa Eu gosto de macas.",
      "porque": "Apple is countable. Use apples for general likes."
    },
    {
      "errado": "There is two books esta errado. Use There are two books para objetos no plural.",
      "certo": "There are two books esta correto. Esta frase significa Ha dois livros na mesa.",
      "porque": "Use are with plural nouns. Use is only with singular nouns."
    },
    {
      "errado": "My mother have a car esta errado. Use My mother has a car para falar de familia.",
      "certo": "My mother has a car esta correto. Esta frase significa Minha mae tem um carro.",
      "porque": "Use has with he, she, it. Use have with I, you, we, they."
    },
    {
      "errado": "This are my keys esta errado. Use These are my keys para objetos no plural.",
      "certo": "These are my keys esta correto. Esta frase significa Estas sao minhas chaves.",
      "porque": "Use this with one thing. Use these with many things near you."
    },
    {
      "errado": "I eat rice in breakfast esta errado. Use I eat rice for breakfast para comida e refeicao.",
      "certo": "I eat rice for breakfast esta correto. Esta frase significa Eu como arroz no cafe da manha.",
      "porque": "We use for before breakfast, lunch, dinner. In is not used for this meal time."
    },
    {
      "errado": "I want a orange esta errado. Use I want an orange para comida no singular.",
      "certo": "I want an orange esta correto. Esta frase significa Eu quero uma laranja.",
      "porque": "Use an before vowel sounds. Use a before consonant sounds."
    }
  ],
  "contraste": "It is a table significa uma mesa especifica. There is a table significa uma mesa em um lugar. Use it is quando voce aponta para um objeto. Use there is quando voce diz que algo existe.",
  "pronuncia": "The word mother tem som curto de a aberto. The word food tem som longo de u. The phrase I am a student tem ritmo com destaque em I am.",
  "resumo": [
    "Familia usa my e your.",
    "Comida usa plural para gostos.",
    "Objetos usam this e these.",
    "There is fala de existencia."
  ],
  "checklist": [
    "Voce usa my mother sem the?",
    "Voce diz I like apples com plural?",
    "Voce diz There are two books com are?",
    "Voce diz My mother has a car com has?",
    "Voce diz There is a table para um objeto?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000110';

update public.lessons set teach_content = $aula${
  "objetivo": "Voce pratica pedir comida e bebida em ingles. Voce aprende frases simples para usar em um restaurante ou cafeteria. Voce tambem aprende a dizer o que deseja e o que nao deseja. No final, voce entende perguntas comuns e responde de forma clara.",
  "situacao": "Voce entra em uma cafeteria e olha o cardapio. O atendente fala com voce em ingles e espera um pedido. Voce pode dizer I would like a coffee and a sandwich. Depois, o atendente pergunta Do you want anything else? Voce responde Yes, please ou No, thank you.",
  "regra": "Em ingles, o pedido simples costuma usar o verbo like para dizer que voce quer algo. Em portugues, voce diz Eu gostaria ou Eu quero, mas em ingles use a forma I would like. A afirmativa coloca I would like antes do alimento ou bebida. A negativa usa do not antes de like para dizer que voce nao quer algo. A pergunta coloca Do antes de you want para saber se a pessoa quer algo. A resposta curta pode usar Yes, please ou No, thank you. O artigo a ou an aparece antes de nomes de itens no singular. Os plurais simples usam s no final, como sandwiches. Em portugues, voce usa um ou uma antes de itens no singular.",
  "formula": "A afirmativa usa I would like antes do item. A negativa usa I do not want antes do item. A pergunta usa Do you want antes do item. A resposta curta usa Yes, please ou No, thank you.",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "Pense no que voce quer dizer antes de montar a frase. Escolha se a frase vai ser afirmativa, negativa ou pergunta. Depois, coloque o item de comida ou bebida no final."
    },
    {
      "titulo": "afirmativa",
      "texto": "Na afirmativa, use I would like antes do item. Voce pode dizer I would like a coffee. Voce tambem pode dizer I would like a sandwich."
    },
    {
      "titulo": "negativa",
      "texto": "Na negativa, use I do not want antes do item. Voce pode dizer I do not want milk. Voce tambem pode dizer I do not want sugar."
    },
    {
      "titulo": "pergunta",
      "texto": "Na pergunta, use Do you want antes do item. Voce pode dizer Do you want a coffee? Voce tambem pode dizer Do you want a sandwich?"
    },
    {
      "titulo": "resposta curta",
      "texto": "Para responder, use Yes, please se quiser o item. Use No, thank you se nao quiser o item. A resposta curta funciona bem em pedidos simples."
    }
  ],
  "tabela": {
    "colunas": [
      "frase em ingles",
      "traducao",
      "tipo"
    ],
    "linhas": [
      [
        "I would like a coffee",
        "Eu gostaria de um cafe",
        "afirmativa"
      ],
      [
        "I would like a sandwich",
        "Eu gostaria de um sanduiche",
        "afirmativa"
      ],
      [
        "I do not want sugar",
        "Eu nao quero acucar",
        "negativa"
      ],
      [
        "Do you want milk",
        "Voce quer leite",
        "pergunta"
      ],
      [
        "Yes, please",
        "Sim, por favor",
        "resposta curta"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I would like a sandwich, please. Is it with cheese?",
      "pt": "Eu gostaria de um sanduiche, por favor. Ele vem com queijo?"
    },
    {
      "en": "Can I have a glass of water? I do not want soda.",
      "pt": "Posso ter um copo de agua? Eu nao quero refrigerante."
    },
    {
      "en": "I am allergic to peanuts. Please do not put peanuts in the salad.",
      "pt": "Eu tenho alergia a amendoim. Por favor nao coloque amendoim na salada."
    },
    {
      "en": "For breakfast, I want coffee and bread. Do you have butter?",
      "pt": "Para o cafe da manha, eu quero cafe e pao. Voce tem manteiga?"
    },
    {
      "en": "I would like the rice with chicken, please. Is it spicy?",
      "pt": "Eu gostaria do arroz com frango, por favor. Ele e apimentado?"
    },
    {
      "en": "Could I pay with a card? I do not have cash.",
      "pt": "Eu poderia pagar com cartao? Eu nao tenho dinheiro vivo."
    },
    {
      "en": "I want a small pizza and a juice. Is there a combo?",
      "pt": "Eu quero uma pizza pequena e um suco. Existe um combo?"
    },
    {
      "en": "Please give me the menu. I am hungry.",
      "pt": "Por favor me de o menu. Eu estou com fome."
    },
    {
      "en": "I do not eat meat. Do you have beans and salad?",
      "pt": "Eu nao como carne. Voce tem feijao e salada?"
    },
    {
      "en": "Can I take this to go? I will eat at home.",
      "pt": "Posso levar isso para viagem? Eu vou comer em casa."
    },
    {
      "en": "I would like two coffees and one cake. Please put it on the table.",
      "pt": "Eu gostaria de dois cafes e um bolo. Por favor coloque na mesa."
    },
    {
      "en": "The fish looks good. Is it fresh?",
      "pt": "O peixe parece bom. Ele esta fresco?"
    },
    {
      "en": "I am on a diet. Can I have grilled chicken and vegetables?",
      "pt": "Eu estou de dieta. Posso ter frango grelhado e legumes?"
    },
    {
      "en": "Please make it without salt. I need a light meal.",
      "pt": "Por favor faca sem sal. Eu preciso de uma refeicao leve."
    }
  ],
  "diaadia": [
    {
      "contexto": "No trabalho, voce pede almoco na copa. O colega pergunta o que voce vai comer.",
      "en": "I would like a sandwich and coffee. Do you want to share the delivery?",
      "pt": "Eu gostaria de um sanduiche e cafe. Voce quer dividir a entrega?"
    },
    {
      "contexto": "Na viagem, voce come em um restaurante simples. O garcom pergunta o pedido.",
      "en": "I want grilled fish and rice. Is there a small salad?",
      "pt": "Eu quero peixe grelhado e arroz. Tem uma salada pequena?"
    },
    {
      "contexto": "No WhatsApp, voce organiza o pedido com amigos. Voce manda o que cada pessoa quer.",
      "en": "I need a pizza without cheese. Maria wants juice and cake.",
      "pt": "Eu preciso de uma pizza sem queijo. Maria quer suco e bolo."
    },
    {
      "contexto": "Na reuniao, a empresa pede cafe para os clientes. Voce confirma o pedido.",
      "en": "Please bring four coffees and some water. Do not bring sugar.",
      "pt": "Por favor traga quatro cafes e um pouco de agua. Nao traga acucar."
    },
    {
      "contexto": "Nas compras, voce faz o mercado para a semana. Voce lembra o que precisa na cozinha.",
      "en": "I need bread, eggs, milk, and fruit. Do not forget the coffee.",
      "pt": "Eu preciso de pao, ovos, leite e fruta. Nao esqueca o cafe."
    },
    {
      "contexto": "Na saude, o medico recomenda uma comida leve. Voce fala com o nutricionista.",
      "en": "I cannot eat fried food. I prefer salad, chicken, and water.",
      "pt": "Eu nao posso comer comida frita. Eu prefiro salada, frango e agua."
    },
    {
      "contexto": "No estudo, voce estuda ate tarde e pede um lanche. O amigo pergunta se voce quer ajuda.",
      "en": "I would like tea and a banana. Please do not put sugar.",
      "pt": "Eu gostaria de cha e uma banana. Por favor nao coloque acucar."
    }
  ],
  "vocabulario": [
    {
      "en": "sandwich",
      "pt": "sanduiche",
      "exemplo": "I would like a sandwich. It is with cheese and ham. Eu gostaria de um sanduiche. Ele e com queijo e presunto."
    },
    {
      "en": "coffee",
      "pt": "cafe",
      "exemplo": "I drink coffee every morning. Do you want coffee too? Eu bebo cafe toda manha. Voce quer cafe tambem?"
    },
    {
      "en": "water",
      "pt": "agua",
      "exemplo": "Can I have water? I do not want juice. Posso ter agua? Eu nao quero suco."
    },
    {
      "en": "menu",
      "pt": "cardapio",
      "exemplo": "Please give me the menu. I want to choose quickly. Por favor me de o cardapio. Eu quero escolher rapido."
    },
    {
      "en": "bill",
      "pt": "conta",
      "exemplo": "Could I get the bill? I need to leave. Eu poderia ter a conta? Eu preciso sair."
    },
    {
      "en": "order",
      "pt": "pedido",
      "exemplo": "I want to place an order. The food looks good. Eu quero fazer um pedido. A comida parece boa."
    },
    {
      "en": "breakfast",
      "pt": "cafe da manha",
      "exemplo": "I eat bread and fruit for breakfast. I also drink coffee. Eu como pao e fruta para o cafe da manha. Eu tambem bebo cafe."
    },
    {
      "en": "lunch",
      "pt": "almoco",
      "exemplo": "I have rice and beans for lunch. It is simple and good. Eu como arroz e feijao para o almoco. E simples e bom."
    },
    {
      "en": "dinner",
      "pt": "jantar",
      "exemplo": "We have soup and fish for dinner. I am not very hungry. Nos comemos sopa e peixe para o jantar. Eu nao estou com muita fome."
    },
    {
      "en": "fruit",
      "pt": "fruta",
      "exemplo": "I want an apple and a banana. Fruit is healthy. Eu quero uma maca e uma banana. Fruta e saudavel."
    },
    {
      "en": "vegetable",
      "pt": "legume",
      "exemplo": "I need one vegetable with my meal. Please add carrots. Eu preciso de um legume com minha refeicao. Por favor adicione cenouras."
    },
    {
      "en": "sugar",
      "pt": "acucar",
      "exemplo": "Do not put sugar in my tea. I like it without sugar. Nao coloque acucar no meu cha. Eu gosto dele sem acucar."
    }
  ],
  "erros": [
    {
      "errado": "I want coffee. (Eu quero cafe.)",
      "certo": "I would like coffee. (Eu gostaria de cafe.)",
      "porque": "I want is direct. I would like is more polite."
    },
    {
      "errado": "I want a water. (Eu quero uma agua.)",
      "certo": "I would like some water. (Eu gostaria de um pouco de agua.)",
      "porque": "Water is uncountable in this context. Some is better than a."
    },
    {
      "errado": "I would like two sandwich. (Eu gostaria de dois sandwich.)",
      "certo": "I would like two sandwiches. (Eu gostaria de dois sanduiches.)",
      "porque": "Two needs the plural sandwiches. The final sound is a soft s."
    },
    {
      "errado": "You have any bread? (Voce tem algum pao?)",
      "certo": "Do you have any bread? (Voce tem algum pao?)",
      "porque": "English needs the auxiliary do in yes no questions. Without do, the sentence sounds incomplete."
    },
    {
      "errado": "I want eat a pizza. (Eu quero comer uma pizza.)",
      "certo": "I want to eat a pizza. (Eu quero comer uma pizza.)",
      "porque": "After want, English uses to before the verb. Without to, the sentence is not grammatical."
    },
    {
      "errado": "Give me the bill. (Me da a conta.)",
      "certo": "Could I have the check, please? (Poderia me dar a conta, por favor?)",
      "porque": "Give me can sound rude. Could I have is polite and common."
    },
    {
      "errado": "I want egg. (Eu quero ovo.)",
      "certo": "I would like an egg. (Eu gostaria de um ovo.)",
      "porque": "Egg is countable singular. It needs an article or a number."
    }
  ],
  "contraste": "I want is direct (Eu quero e direto). I would like is more polite (Eu gostaria e mais educado). Use would like in cafes and restaurants (Use would like em cafes e restaurantes). Want can sound rude with strangers (Want pode soar rude com estranhos).",
  "pronuncia": "In water, the t can sound like a quick d in American English (Em water, o t pode soar como um d rapido no ingles americano). In coffee, the f is light and the ee is long (Em coffee, o f e leve e o ee e longo). In menu, stress the first part ME (Em menu, estresse a primeira parte ME).",
  "resumo": [
    "I would like a sandwich (Eu gostaria de um sandwich).",
    "Could I have some water (Posso ter um pouco de agua).",
    "Do you have the menu (Voce tem o menu).",
    "Could I have the check please (Poderia me dar a conta por favor)."
  ],
  "checklist": [
    "Did I use I would like instead of I want (Eu usei I would like em vez de I want)?",
    "Did I add to after want (Eu adicionei to depois de want)?",
    "Did I use some for water (Eu usei some para agua)?",
    "Did I make the plural with s (Eu fiz o plural com s)?",
    "Did I ask for the check politely (Eu pedi a conta educadamente)?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000202';

update public.lessons set teach_content = $aula${
  "objetivo": "O aluno vai usar frases simples no ambiente de trabalho. Ele vai dizer o que faz, o que nao faz e perguntar sobre reuniao. O foco e comunicar-se com respeito e clareza.",
  "situacao": "Ana chega ao escritorio e encontra o colega. Ela diz que esta pronta para a reuniao. O colega pergunta se ela tem o relatorio. Ana responde que nao tem o arquivo ainda. Eles falam com o gerente depois.",
  "regra": "No trabalho usamos frases com sujeito, verbo e complemento. O verbo to be indica estado e identidade. I am, you are, he is, she is e it is sao formas comuns. Para acoes usamos verbos como have, work, need e ask. Na forma negativa colocamos do not antes do verbo principal. Na pergunta comecamos com Do e depois o sujeito. Em portugues a ordem e parecida, mas o ingles exige o auxiliar do. Com o verbo to be nao usamos do na negativa e na pergunta. Use I am not, nao use I do not be. Respostas curtas evitam repetir a frase inteira.",
  "formula": "Use I am, you are, he is, she is, it is para estado. Use sujeito mais do not mais verbo para negar uma acao. Use Do mais sujeito mais verbo para perguntar. Responda curto com Yes, I am ou No, I am not.",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "Primeiro decida se a frase e afirmativa, negativa ou pergunta. Escolha o verbo certo para a situacao do trabalho. Use work, have, need e ask com frequencia."
    },
    {
      "titulo": "Afirmativa",
      "texto": "Use I am para estado e identidade. Use I work, I have, I need para acoes. Diga I have a meeting e traduza como eu tenho uma reuniao."
    },
    {
      "titulo": "Negativa",
      "texto": "Use I do not antes do verbo de acao. Diga I do not have time. Isso significa eu nao tenho tempo."
    },
    {
      "titulo": "Pergunta",
      "texto": "Comece a pergunta com Do antes do sujeito. Diga Do you have a report e traduza como voce tem um relatorio. Use ponto de interrogacao no fim."
    },
    {
      "titulo": "Resposta curta",
      "texto": "Responda com Yes, I do ou No, I do not. Nao repita a frase inteira. Use I am not para negar o verbo to be."
    }
  ],
  "tabela": {
    "colunas": [
      "Frase em ingles",
      "Traducao em portugues"
    ],
    "linhas": [
      [
        "I am at work",
        "Eu estou no trabalho"
      ],
      [
        "I do not have time",
        "Eu nao tenho tempo"
      ],
      [
        "Do you have a meeting?",
        "Voce tem uma reuniao?"
      ],
      [
        "Yes, I do",
        "Sim, eu tenho"
      ],
      [
        "No, I am not",
        "Nao, eu nao estou"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I am at the office. I am ready to work.",
      "pt": "Estou no escritorio. Estou pronto para trabalhar."
    },
    {
      "en": "The meeting starts at ten. Please arrive early.",
      "pt": "A reuniao comeca as dez. Chegue cedo, por favor."
    },
    {
      "en": "Please send me the report. I need it today.",
      "pt": "Envie o relatorio para mim, por favor. Preciso dele hoje."
    },
    {
      "en": "I do not understand this task. Can you explain it?",
      "pt": "Eu nao entendo esta tarefa. Voce pode explicar?"
    },
    {
      "en": "Can you help me with this project? I have a question.",
      "pt": "Voce pode me ajudar com este projeto? Tenho uma pergunta."
    },
    {
      "en": "I will finish the task today. I will send it by email.",
      "pt": "Vou terminar a tarefa hoje. Vou enviar por email."
    },
    {
      "en": "My computer is slow. I need support from IT.",
      "pt": "Meu computador esta lento. Preciso de apoio da TI."
    },
    {
      "en": "I need to speak with my manager. Is he available now?",
      "pt": "Preciso falar com meu gerente. Ele esta disponivel agora?"
    },
    {
      "en": "The deadline is next Monday. We must finish before Friday.",
      "pt": "O prazo e na proxima segunda-feira. Precisamos terminar antes de sexta."
    },
    {
      "en": "I am working from home. I am online in the meeting.",
      "pt": "Estou trabalhando de casa. Estou online na reuniao."
    },
    {
      "en": "Please call me back. I need to discuss the schedule.",
      "pt": "Ligue para mim de volta, por favor. Preciso discutir a agenda."
    },
    {
      "en": "I have a question about this presentation. Can you help me?",
      "pt": "Tenho uma pergunta sobre esta apresentacao. Voce pode me ajudar?"
    },
    {
      "en": "We are ready for the meeting. The slides are simple.",
      "pt": "Estamos prontos para a reuniao. Os slides sao simples."
    },
    {
      "en": "I will be late for work. I am sorry for the problem.",
      "pt": "Vou me atrasar para o trabalho. Sinto muito pelo problema."
    }
  ],
  "diaadia": [
    {
      "contexto": "No trabalho: pedir ajuda",
      "en": "Can you help me with this task? I do not understand it.",
      "pt": "Voce pode me ajudar com esta tarefa? Eu nao entendo."
    },
    {
      "contexto": "Na viagem: avisar sobre reuniao",
      "en": "I need to travel for work. I will join the meeting by phone.",
      "pt": "Preciso viajar a trabalho. Vou entrar na reuniao por telefone."
    },
    {
      "contexto": "No WhatsApp: enviar arquivo",
      "en": "I will send you the file now. Please check it when you can.",
      "pt": "Vou enviar o arquivo para voce agora. Por favor, verifique quando puder."
    },
    {
      "contexto": "Na reuniao: confirmar horario",
      "en": "Please tell me when the meeting starts. I will be there on time.",
      "pt": "Por favor, me diga quando a reuniao comeca. Estarei la no horario."
    },
    {
      "contexto": "Nas compras: comprar material",
      "en": "I need to buy materials for the office. Do you have a list?",
      "pt": "Preciso comprar materiais para o escritorio. Voce tem uma lista?"
    },
    {
      "contexto": "Na saude: avisar indisposicao",
      "en": "I am not feeling well today. I will rest at home.",
      "pt": "Nao estou me sentindo bem hoje. Vou descansar em casa."
    },
    {
      "contexto": "No estudo: falar de curso",
      "en": "I am taking a course to improve my English. I study after work.",
      "pt": "Estou fazendo um curso para melhorar meu ingles. Estudo depois do trabalho."
    }
  ],
  "vocabulario": [
    {
      "en": "manager",
      "pt": "gerente",
      "exemplo": "My manager is kind. He is very helpful."
    },
    {
      "en": "deadline",
      "pt": "prazo",
      "exemplo": "The deadline is tomorrow. We need to finish it."
    },
    {
      "en": "meeting",
      "pt": "reuniao",
      "exemplo": "The meeting starts at ten. Please be on time."
    },
    {
      "en": "email",
      "pt": "email",
      "exemplo": "Please send me an email. I will reply later."
    },
    {
      "en": "task",
      "pt": "tarefa",
      "exemplo": "This task is simple. I can do it today."
    },
    {
      "en": "project",
      "pt": "projeto",
      "exemplo": "I am working on this project. It is important."
    },
    {
      "en": "office",
      "pt": "escritorio",
      "exemplo": "I am at the office. My desk is clean."
    },
    {
      "en": "colleague",
      "pt": "colega",
      "exemplo": "My colleague is very helpful. We work together."
    },
    {
      "en": "schedule",
      "pt": "agenda",
      "exemplo": "My schedule is busy today. I have three meetings."
    },
    {
      "en": "report",
      "pt": "relatorio",
      "exemplo": "I finished the report. I sent it by email."
    },
    {
      "en": "break",
      "pt": "pausa",
      "exemplo": "I need a short break. I will return soon."
    },
    {
      "en": "support",
      "pt": "apoio",
      "exemplo": "I need support from the team. They are ready to help."
    }
  ],
  "erros": [
    {
      "errado": "I do a meeting at 10. Eu faco uma reuniao as 10 horas.",
      "certo": "I have a meeting at 10. Eu tenho uma reuniao as 10 horas.",
      "porque": "Have combina com reunioes e compromissos. Do combina com tarefas e coisas gerais."
    },
    {
      "errado": "I do a phone call. Eu faco uma ligacao.",
      "certo": "I make a phone call. Eu faco uma ligacao.",
      "porque": "Make aparece em chamadas e decisoes. Do aparece em exercicios e tarefas."
    },
    {
      "errado": "I work in home. Eu trabalho em casa.",
      "certo": "I work from home. Eu trabalho de casa.",
      "porque": "From home mostra que a casa e o ponto de partida. In home somente indica dentro da casa."
    },
    {
      "errado": "I have a many work. Eu tenho muito trabalho.",
      "certo": "I have a lot of work. Eu tenho muito trabalho.",
      "porque": "O substantivo work e incontavel, entao nao usa a many. A expressao a lot of funciona com trabalho e tarefas."
    },
    {
      "errado": "Give me the file. Me da o arquivo.",
      "certo": "Please send me the file. Por favor me envie o arquivo.",
      "porque": "Pedidos no trabalho precisam de can ou could. A ordem direta soa brusca com colegas."
    },
    {
      "errado": "Where you are? Onde voce esta?",
      "certo": "Where are you? Onde voce esta?",
      "porque": "Perguntas em ingles invertem sujeito e verbo. Where are you segue essa ordem correta."
    },
    {
      "errado": "I actually work in sales. Eu atualmente trabalho em vendas.",
      "certo": "I currently work in sales. Eu atualmente trabalho em vendas.",
      "porque": "Actually significa na verdade, nao agora. Currently indica o periodo atual no trabalho."
    }
  ],
  "contraste": "A estrutura mais confundida envolve have, do e make. Use have para reunioes, folgas e compromissos. Use do para tarefas, exercicios e atividades. Use make para chamadas, decisoes e relatorios.",
  "pronuncia": "A palavra work tem som curto de ur. A palavra think tem som de th. Fale frases simples com uma pausa curta depois de cada ideia.",
  "resumo": [
    "Tenha frases simples para o trabalho.",
    "Use have para reunioes e folgas.",
    "Use make para chamadas e decisoes.",
    "Pratique pedidos educados todos os dias."
  ],
  "checklist": [
    "Eu sei usar have para compromissos?",
    "Eu sei usar make para chamadas?",
    "Eu sei usar from home e at the office?",
    "Eu sei fazer perguntas com are e is?",
    "Eu sei pedir ajuda com can ou could?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000401';

update public.lessons set teach_content = $aula${
  "objetivo": "Nesta aula voce aprende a falar do que esta acontecendo agora. Voce usa o Present Continuous para descrever acoes em andamento. Tambem aprende a fazer frases negativas e perguntas. Ao final, voce consegue dizer o que esta fazendo neste momento.",
  "situacao": "Agora e a hora do cafe na escola. Maria is sitting at the table, que significa Maria esta sentada na mesa. She is drinking coffee and is eating bread, que significa Ela esta bebendo cafe e comendo pao. The teacher is talking to the students, que significa O professor esta falando com os estudantes. Some people are playing football outside, que significa Algumas pessoas estao jogando futebol do lado de fora. The dog is sleeping near the door, que significa O cachorro esta dormindo perto da porta.",
  "regra": "No ingles, o Present Continuous fala de acoes que estao acontecendo agora. Em portugues, usamos estar mais o gerundio, como esta fazendo. No ingles, a estrutura e o verbo be mais o verbo com ing. Usamos am com I (eu), is com he (ele), she (ela) ou it (isso), e are com you (voce), we (nos) ou they (eles). Por isso, I am reading significa Eu estou lendo agora. A forma negativa coloca not depois do verbo be, como she is not working, que significa Ela nao esta trabalhando. A pergunta coloca o verbo be no inicio da frase, como Are you listening now, que significa Voce esta ouvindo agora? Nao usamos essa forma para habitos, mas para o momento atual. Tambem nao usamos para desejos, como I want coffee, que significa Eu quero cafe. Pense no Present Continuous como uma camera que mostra a cena agora.",
  "formula": "Sujeito + am/is/are + verbo com ing + complemento (agora). Exemplo: I am studying English now, que significa Eu estou estudando ingles agora.",
  "passos": [
    {
      "titulo": "Escolher a forma",
      "texto": "Primeiro pense se a acao esta acontecendo agora. Se sim, voce usa o Present Continuous. Se for um habito, use o Present Simple."
    },
    {
      "titulo": "Afirmativa",
      "texto": "Monte a frase com sujeito, verbo be e verbo com ing. Exemplo: I am studying English now. Traducao: Eu estou estudando ingles agora."
    },
    {
      "titulo": "Negativa",
      "texto": "Para negar, coloque not depois do verbo be. Exemplo: She is not working at home now. Traducao: Ela nao esta trabalhando em casa agora."
    },
    {
      "titulo": "Pergunta",
      "texto": "Para perguntar, comece com am, is ou are. Exemplo: Are you listening to the music now? Traducao: Voce esta ouvindo a musica agora?"
    },
    {
      "titulo": "Resposta curta",
      "texto": "A resposta curta usa yes ou no com o verbo be. Voce pode dizer Yes, I am ou No, I am not. Isso deixa a conversa rapida e clara."
    }
  ],
  "tabela": {
    "colunas": [
      "Forma",
      "Ingles",
      "Traducao",
      "Dica"
    ],
    "linhas": [
      [
        "Afirmativa",
        "I am eating bread now.",
        "Eu estou comendo pao agora.",
        "Use am com I."
      ],
      [
        "Afirmativa",
        "She is working at home now.",
        "Ela esta trabalhando em casa agora.",
        "Use is com she."
      ],
      [
        "Negativa",
        "They are not playing football now.",
        "Eles nao estao jogando futebol agora.",
        "Coloque not depois de are."
      ],
      [
        "Pergunta",
        "Are you listening now?",
        "Voce esta ouvindo agora?",
        "Comece com are."
      ],
      [
        "Resposta curta",
        "Yes, I am.",
        "Sim, eu estou.",
        "Use yes com am."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I am writing a lesson now. My student is learning English today.",
      "pt": "Eu estou escrevendo uma licao agora. Meu aluno esta aprendendo ingles hoje."
    },
    {
      "en": "He is talking on the phone at the moment. She is listening to music in the kitchen.",
      "pt": "Ele esta falando ao telefone neste momento. Ela esta ouvindo musica na cozinha."
    },
    {
      "en": "They are working on a project right now. We are checking the email at the office.",
      "pt": "Eles estao trabalhando em um projeto agora mesmo. A gente esta conferindo o e-mail no escritorio."
    },
    {
      "en": "The cat is sleeping on the sofa now. The dog is playing in the garden.",
      "pt": "O gato esta dormindo no sofa agora. O cachorro esta brincando no jardim."
    },
    {
      "en": "My father is cooking dinner tonight. My mother is setting the table in the dining room.",
      "pt": "Meu pai esta cozinhando o jantar hoje a noite. Minha mae esta pondo a mesa na sala de jantar."
    },
    {
      "en": "The teacher is explaining the grammar at the moment. The students are taking notes in the classroom.",
      "pt": "O professor esta explicando a gramatica neste momento. Os alunos estao tomando notas na sala de aula."
    },
    {
      "en": "I am drinking coffee and reading the news. My friend is sending a message on WhatsApp.",
      "pt": "Eu estou bebendo cafe e lendo as noticias. Meu amigo esta mandando uma mensagem no WhatsApp."
    },
    {
      "en": "The bus is coming in five minutes. I am waiting at the bus stop now.",
      "pt": "O onibus esta chegando em cinco minutos. Eu estou esperando no ponto de onibus agora."
    },
    {
      "en": "She is buying bread at the bakery. He is choosing vegetables in the market.",
      "pt": "Ela esta comprando pao na padaria. Ele esta escolhendo verduras no mercado."
    },
    {
      "en": "The doctor is talking to the patient now. She is feeling better in the waiting room.",
      "pt": "O medico esta falando com o paciente agora. Ela esta se sentindo melhor na sala de espera."
    },
    {
      "en": "We are studying for the exam this week. They are practicing English with an app at the moment.",
      "pt": "A gente esta estudando para a prova esta semana. Eles estao praticando ingles com um aplicativo neste momento."
    },
    {
      "en": "The sun is shining in the sky now. People are walking in the park.",
      "pt": "O sol esta brilhando no ceu agora. As pessoas estao andando no parque."
    },
    {
      "en": "My brother is fixing his computer today. My sister is watching a movie in her room.",
      "pt": "Meu irmao esta consertando o computador dele hoje. Minha irma esta assistindo a um filme no quarto dela."
    },
    {
      "en": "The company is hiring new people this month. I am updating my resume at the moment.",
      "pt": "A empresa esta contratando novas pessoas este mes. Eu estou atualizando meu curriculo neste momento."
    }
  ],
  "diaadia": [
    {
      "contexto": "No trabalho. Estou usando o computador agora.",
      "en": "I am sending an email to my boss now. My coworker is preparing a report for the meeting.",
      "pt": "Eu estou mandando um e-mail para meu chefe agora. Meu colega esta preparando um relatorio para a reuniao."
    },
    {
      "contexto": "Na viagem. Estou no aeroporto agora.",
      "en": "I am waiting for my flight at the airport now. My friend is buying a ticket for the next trip.",
      "pt": "Eu estou esperando meu voo no aeroporto agora. Meu amigo esta comprando uma passagem para a proxima viagem."
    },
    {
      "contexto": "No WhatsApp. Estou falando com um amigo.",
      "en": "I am typing a message on WhatsApp now. She is sending a photo to the group.",
      "pt": "Eu estou digitando uma mensagem no WhatsApp agora. Ela esta mandando uma foto para o grupo."
    },
    {
      "contexto": "Na reuniao. Estou ouvindo o gerente agora.",
      "en": "The manager is presenting the new plan at the moment. We are taking notes during the meeting.",
      "pt": "O gerente esta apresentando o novo plano neste momento. A gente esta tomando notas durante a reuniao."
    },
    {
      "contexto": "Nas compras. Estou no supermercado agora.",
      "en": "I am comparing prices in the store now. My wife is putting items in the cart.",
      "pt": "Eu estou comparando os precos na loja agora. Minha esposa esta colocando itens no carrinho."
    },
    {
      "contexto": "Na saude. Estou no consultorio agora.",
      "en": "The doctor is checking my blood pressure now. I am resting at home this week.",
      "pt": "O medico esta conferindo minha pressao arterial agora. Eu estou descansando em casa esta semana."
    },
    {
      "contexto": "No estudo. Estou na biblioteca agora.",
      "en": "I am reading a book for my class now. My classmates are studying for the test in the library.",
      "pt": "Eu estou lendo um livro para minha aula agora. Meus colegas estao estudando para a prova na biblioteca."
    }
  ],
  "vocabulario": [
    {
      "en": "now",
      "pt": "Significa agora. Esta palavra indica o momento atual.",
      "exemplo": "I am working now. Estou trabalhando agora."
    },
    {
      "en": "today",
      "pt": "Significa hoje. Esta palavra indica o dia atual.",
      "exemplo": "She is working today. Ela esta trabalhando hoje."
    },
    {
      "en": "moment",
      "pt": "Significa momento. A expressao at the moment indica agora.",
      "exemplo": "They are talking at the moment. Eles estao falando neste momento."
    },
    {
      "en": "currently",
      "pt": "Significa atualmente. Esta palavra indica algo em andamento.",
      "exemplo": "He is working currently. Ele esta trabalhando atualmente."
    },
    {
      "en": "working",
      "pt": "Significa trabalhando. Esta palavra vem de work com ing.",
      "exemplo": "I am working now. Eu estou trabalhando agora."
    },
    {
      "en": "studying",
      "pt": "Significa estudando. Esta palavra vem de study com ing.",
      "exemplo": "My sister is studying today. Minha irma esta estudando hoje."
    },
    {
      "en": "waiting",
      "pt": "Significa esperando. Esta palavra vem de wait com ing.",
      "exemplo": "I am waiting for the bus. Eu estou esperando o onibus."
    },
    {
      "en": "talking",
      "pt": "Significa falando. Esta palavra vem de talk com ing.",
      "exemplo": "They are talking on the phone. Eles estao falando ao telefone."
    },
    {
      "en": "cooking",
      "pt": "Significa cozinhando. Esta palavra vem de cook com ing.",
      "exemplo": "He is cooking dinner now. Ele esta cozinhando o jantar agora."
    },
    {
      "en": "shopping",
      "pt": "Significa compras. Esta palavra vem de shop com ing.",
      "exemplo": "We are shopping now. A gente esta comprando agora."
    },
    {
      "en": "meeting",
      "pt": "Significa reuniao. Esta palavra vem de meet com ing.",
      "exemplo": "I am meeting my boss now. Eu estou me reunindo com meu chefe agora."
    },
    {
      "en": "sending",
      "pt": "Significa mandando. Esta palavra vem de send com ing.",
      "exemplo": "I am sending a message now. Eu estou mandando uma mensagem agora."
    }
  ],
  "erros": [
    {
      "errado": "I playing football now.",
      "certo": "I am playing football now. Eu estou jogando futebol agora.",
      "porque": "O verbo to be e obrigatorio antes do verbo com ing. Sem ele a frase fica incompleta."
    },
    {
      "errado": "She is read a book now.",
      "certo": "She is reading a book now. Ela esta lendo um livro agora.",
      "porque": "Depois do verbo to be o verbo principal deve receber ing. A forma simples do verbo quebra a estrutura do presente continuo."
    },
    {
      "errado": "I am study now.",
      "certo": "I am studying now. Eu estou estudando agora.",
      "porque": "O verbo principal precisa da terminacao ing no presente continuo. A forma base study nao funciona depois de am is are."
    },
    {
      "errado": "I do am playing now.",
      "certo": "I am playing now. Eu estou jogando agora.",
      "porque": "O presente continuo nao usa do ou does na frase afirmativa. O verbo to be ja marca o tempo verbal."
    },
    {
      "errado": "I go to school now.",
      "certo": "I am going to school now. Eu estou indo para a escola agora.",
      "porque": "A frase fala de agora entao usa am is are mais ing. O presente simples go indica rotina e nao acao atual."
    },
    {
      "errado": "He is runing now.",
      "certo": "He is running now. Ele esta correndo agora.",
      "porque": "O verbo run dobra o n antes de ing. A forma runing esta errada porque falta a letra extra."
    },
    {
      "errado": "I am wanting water now.",
      "certo": "I want water now. Eu quero agua agora.",
      "porque": "Verbos como want e know indicam estado e nao acao em progresso. Para desejos e conhecimentos use o presente simples."
    }
  ],
  "contraste": "O presente continuo usa am is are mais verbo ing e fala de agora. O presente simples usa o verbo base e fala de rotina ou fatos. Diga I am eating now para mostrar acao em progresso. Diga I eat lunch at noon para mostrar habito.",
  "pronuncia": "O final ing soa como um n nasal no fim da palavra em muitas falas. O ritmo costuma cair no verbo principal e nao no verbo to be. Fale am is are curtos e deixe o verbo com ing mais forte.",
  "resumo": [
    "Use am is are com verbo ing para agora.",
    "Fale de acao em progresso neste momento.",
    "Nao use do ou does na frase afirmativa.",
    "Cuidado com verbos de estado e rotinas."
  ],
  "checklist": [
    "A frase fala de algo acontecendo agora?",
    "Existe am is are antes do verbo principal?",
    "O verbo principal esta com terminacao ing?",
    "A frase afirmativa evita do ou does?",
    "O verbo nao e um verbo de estado?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000303';

commit;
