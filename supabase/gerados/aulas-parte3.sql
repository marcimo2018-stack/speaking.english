begin;

update public.lessons set teach_content = $aula${
  "objetivo": "O aluno aprende a usar much, many, some, any e a lot of. Ele entende a diferenca entre coisas contaveis e incontaveis. Ele pratica frases reais para falar sobre comida e objetos. Ele consegue responder perguntas simples sobre quantidade.",
  "situacao": "Na cozinha, Maria quer fazer um bolo e olha para a geladeira. Ela diz: I have some milk, but I do not have any eggs, traducao: eu tenho um pouco de leite, mas nao tenho ovos. Pedro responde: There are many bananas on the table, traducao: tem muitas bananas na mesa. Maria pergunta: Do you have much butter, traducao: voce tem muita manteiga? Pedro diz: I do not have much butter, but I have a lot of cheese, traducao: nao tenho muita manteiga, mas tenho muito queijo.",
  "regra": "Coisas contaveis podem ser contadas um por um, como an apple, a book e a chair. Para elas usamos many, some, any e a lot of no plural. Coisas incontaveis sao substancias, ideias ou grupos, como water, money e bread. Para elas usamos much, some, any e a lot of no singular. Em portugues, muito pode mudar, mas em ingles a palavra muda conforme o tipo. Some aparece em frases afirmativas e pedidos, como I have some rice, traducao: eu tenho um pouco de arroz. Any aparece em negativas e perguntas, como Do you have any milk, traducao: voce tem leite? Much e many mostram quantidade grande em negativas e perguntas, como There is not much sugar, traducao: nao tem muito acucar. A lot of funciona com os dois tipos, como There are a lot of cups, traducao: tem muitos copos. Use plural com many e a lot of em contaveis, e use singular com much e a lot of em incontaveis.",
  "formula": "Contaveis usam many, some, any e a lot of com plural. Incontaveis usam much, some, any e a lot of com singular.",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "Pergunte se a coisa pode ser contada um por um, como an apple, traducao: maca, ou se e uma substancia, como water, traducao: agua. Contaveis usam plural, como apples, e incontaveis usam singular, como water. Escolha o quantificador antes de montar a frase."
    },
    {
      "titulo": "afirmativa",
      "texto": "Use some com contaveis no plural e com incontaveis no singular. Exemplo: I have some apples, traducao: eu tenho algumas macas. Exemplo: I have some water, traducao: eu tenho um pouco de agua."
    },
    {
      "titulo": "negativa",
      "texto": "Use any em frases negativas com contaveis e incontaveis. Exemplo: I do not have any eggs, traducao: eu nao tenho ovos. Exemplo: There is not any milk, traducao: nao tem leite."
    },
    {
      "titulo": "pergunta",
      "texto": "Use any em perguntas com contaveis e incontaveis. Exemplo: Do you have any books, traducao: voce tem livros? Exemplo: Is there any sugar, traducao: tem acucar?"
    },
    {
      "titulo": "resposta curta",
      "texto": "Responda com yes ou no, depois repita o verbo auxiliar e o quantificador. Exemplo: Yes, I have some, traducao: sim, eu tenho alguns. Exemplo: No, there is not any, traducao: nao, nao tem nenhum."
    }
  ],
  "tabela": {
    "colunas": [
      "Tipo",
      "Forma",
      "Exemplo",
      "Traducao",
      "Observacao"
    ],
    "linhas": [
      [
        "Contaveis",
        "some + plural",
        "I have some books",
        "Eu tenho alguns livros",
        "Use plural"
      ],
      [
        "Contaveis",
        "any + plural",
        "Do you have any books?",
        "Voce tem livros?",
        "Use em pergunta e negativa"
      ],
      [
        "Incontaveis",
        "some + singular",
        "I have some water",
        "Eu tenho um pouco de agua",
        "Use singular"
      ],
      [
        "Incontaveis",
        "any + singular",
        "There is not any water",
        "Nao tem agua",
        "Use em negativa"
      ],
      [
        "Os dois",
        "a lot of + plural ou singular",
        "There are a lot of cups",
        "Tem muitos copos",
        "Funciona com os dois tipos"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I have a lot of friends. We talk every day.",
      "pt": "Eu tenho muitos amigos. A gente conversa todos os dias."
    },
    {
      "en": "There is not much time. We need to hurry.",
      "pt": "Nao ha muito tempo. Precisamos nos apressar."
    },
    {
      "en": "How many books are on the table? There are five books.",
      "pt": "Quantos livros estao na mesa? Ha cinco livros."
    },
    {
      "en": "How much water do you drink every day? I drink two glasses.",
      "pt": "Quanta agua voce bebe todos os dias? Eu bebo dois copos."
    },
    {
      "en": "There are many students in the class. They study English together.",
      "pt": "Ha muitos alunos na aula. Eles estudam ingles juntos."
    },
    {
      "en": "There is a lot of traffic today. I am late for work.",
      "pt": "Tem muito transito hoje. Estou atrasado para o trabalho."
    },
    {
      "en": "Do you have any questions? Please ask me now.",
      "pt": "Voce tem alguma pergunta? Por favor pergunte agora."
    },
    {
      "en": "I do not have any money. I need to go to the bank.",
      "pt": "Eu nao tenho nenhum dinheiro. Preciso ir ao banco."
    },
    {
      "en": "We need some bread for breakfast. Do you want cheese too?",
      "pt": "Precisamos de algum pao para o cafe da manha. Voce quer queijo tambem?"
    },
    {
      "en": "Is there any sugar in the coffee? I do not want sugar.",
      "pt": "Tem algum acucar no cafe? Eu nao quero acucar."
    },
    {
      "en": "She does not drink much milk. She drinks water instead.",
      "pt": "Ela nao bebe muito leite. Ela bebe agua em vez disso."
    },
    {
      "en": "There are not many cars in the garage. There is a lot of space.",
      "pt": "Nao ha muitos carros na garagem. Tem muito espaco."
    },
    {
      "en": "I have some good news for you. You passed the exam.",
      "pt": "Eu tenho algumas boas noticias para voce. Voce passou na prova."
    },
    {
      "en": "How many times do you exercise? I exercise three times a week.",
      "pt": "Quantas vezes voce faz exercicio? Eu faco exercicio tres vezes por semana."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "I do not have many emails today. I have a lot of meetings.",
      "pt": "Eu nao tenho muitos e-mails hoje. Tenho muitas reunioes."
    },
    {
      "contexto": "viagem",
      "en": "There is not much luggage for the trip. We have some small bags.",
      "pt": "Nao ha muita bagagem para a viagem. Temos algumas malas pequenas."
    },
    {
      "contexto": "WhatsApp",
      "en": "Do you have any photos from the party? I have a lot of pictures.",
      "pt": "Voce tem alguma foto da festa? Tenho muitas fotos."
    },
    {
      "contexto": "reuniao",
      "en": "We need some time to prepare the meeting. There are not many slides.",
      "pt": "Precisamos de algum tempo para preparar a reuniao. Nao ha muitos slides."
    },
    {
      "contexto": "compras",
      "en": "How many bags do you want to buy? I have some money in my wallet.",
      "pt": "Quantas bolsas voce quer comprar? Tenho algum dinheiro na carteira."
    },
    {
      "contexto": "saude",
      "en": "I do not drink much coffee. I drink a lot of water.",
      "pt": "Eu nao bebo muito cafe. Bebo muita agua."
    },
    {
      "contexto": "estudo",
      "en": "There are not many exercises in this lesson. I have some questions for my teacher.",
      "pt": "Nao ha muitos exercicios nesta aula. Tenho algumas perguntas para o meu professor."
    }
  ],
  "vocabulario": [
    {
      "en": "much",
      "pt": "muito",
      "exemplo": "There is not much milk in the fridge. Do you want some milk? Nao ha muito leite na geladeira. Voce quer algum leite?"
    },
    {
      "en": "many",
      "pt": "muitos",
      "exemplo": "There are not many cars in the street. There are many people. Nao ha muitos carros na rua. Ha muitas pessoas."
    },
    {
      "en": "some",
      "pt": "alguns ou algum",
      "exemplo": "I have some books on the table. Some books are old. Eu tenho alguns livros na mesa. Alguns livros sao antigos."
    },
    {
      "en": "any",
      "pt": "algum ou nenhum",
      "exemplo": "Is there any bread in the kitchen? I do not have any bread. Tem algum pao na cozinha? Eu nao tenho nenhum pao."
    },
    {
      "en": "a lot of",
      "pt": "muito ou muitos",
      "exemplo": "I have a lot of work today. I am very tired. Eu tenho muito trabalho hoje. Estou muito cansado."
    },
    {
      "en": "book",
      "pt": "livro",
      "exemplo": "How many books do you have? I have three books. Quantos livros voce tem? Eu tenho tres livros."
    },
    {
      "en": "water",
      "pt": "agua",
      "exemplo": "How much water is in the bottle? There is a lot of water. Quanta agua tem na garrafa? Tem muita agua."
    },
    {
      "en": "time",
      "pt": "tempo",
      "exemplo": "How much time do you have? I do not have much time. Quanto tempo voce tem? Eu nao tenho muito tempo."
    },
    {
      "en": "money",
      "pt": "dinheiro",
      "exemplo": "Do you have any money? I do not have much money. Voce tem algum dinheiro? Eu nao tenho muito dinheiro."
    },
    {
      "en": "friend",
      "pt": "amigo",
      "exemplo": "I have many friends. We have a lot of fun. Eu tenho muitos amigos. Temos muita diversao."
    },
    {
      "en": "apple",
      "pt": "maca",
      "exemplo": "How many apples do you want? I want some apples. Quantas macas voce quer? Quero algumas macas."
    },
    {
      "en": "coffee",
      "pt": "cafe",
      "exemplo": "I do not drink much coffee. I drink a lot of water. Eu nao bebo muito cafe. Bebo muita agua."
    }
  ],
  "erros": [
    {
      "errado": "I have much books. (Eu tenho muitos livros.)",
      "certo": "I have many books. (Eu tenho muitos livros.)",
      "porque": "Books sao contaveis no plural. Use many com substantivos contaveis no plural."
    },
    {
      "errado": "I have many money. (Eu tenho muito dinheiro.)",
      "certo": "I have much money. (Eu tenho muito dinheiro.)",
      "porque": "Money e um substantivo incontavel. Use much com substantivos incontaveis."
    },
    {
      "errado": "I do not have some friends. (Eu nao tenho alguns amigos.)",
      "certo": "I do not have any friends. (Eu nao tenho amigos.)",
      "porque": "Some aparece em frases afirmativas. Use any em frases negativas."
    },
    {
      "errado": "I need informations. (Eu preciso de informacoes.)",
      "certo": "I need information. (Eu preciso de informacao.)",
      "porque": "Information e um substantivo incontavel. Nao adicione s a essa palavra."
    },
    {
      "errado": "She has much time in the office. (Ela tem muito tempo no escritorio.)",
      "certo": "She has a lot of time in the office. (Ela tem muito tempo no escritorio.)",
      "porque": "Much e comum em negativas e perguntas. Use a lot of em frases afirmativas."
    },
    {
      "errado": "I have any friends. (Eu tenho alguns amigos.)",
      "certo": "I have some friends. (Eu tenho alguns amigos.)",
      "porque": "Any aparece em negativas e perguntas. Use some em frases afirmativas."
    },
    {
      "errado": "I need an advice. (Eu preciso de um conselho.)",
      "certo": "I need a lot of advice. (Eu preciso de muitos conselhos.)",
      "porque": "Advice e um substantivo incontavel. Nao use an antes de advice."
    }
  ],
  "contraste": "Use many com substantivos contaveis no plural. Use much com substantivos incontaveis. Use a lot of nos dois tipos em frases afirmativas. Use some em afirmacoes e any em negativas ou perguntas.",
  "pronuncia": "Pronuncie o s final como z em frases afirmativas. Use entonacao crescente em perguntas com any. Mantenha ritmo constante entre much, many e a lot of.",
  "resumo": [
    "Substantivos contaveis aceitam plural.",
    "Substantivos incontaveis como water nao usam plural.",
    "Use many e much em negativas e perguntas.",
    "Use a lot of em frases afirmativas."
  ],
  "checklist": [
    "O substantivo e contavel ou incontavel?",
    "Usei many para plural contavel?",
    "Usei much para substantivo incontavel?",
    "Usei any em negativa ou pergunta?",
    "Usei a lot of em frase afirmativa?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000306';

update public.lessons set teach_content = $aula${
  "objetivo": "Nesta licao, o aluno vai comparar pessoas, lugares e coisas. Ele vai usar comparativos para dizer que algo e maior, menor, melhor ou pior. Ele tambem vai praticar frases curtas e perguntas simples.",
  "situacao": "No cafe, Maria e Joao olham o cardapio. Maria quer o cafe grande. Joao quer o cafe pequeno. O cafe grande e mais caro. O cafe pequeno e mais barato. Eles comparam os dois cafezinhos.",
  "regra": "Em portugues, usamos mais e menos para comparar. Em ingles, usamos more e less para adjetivos longos. Para adjetivos curtos, geralmente adicionamos er no final. Por exemplo, fast fica faster. Slow fica slower. Big fica bigger, porque dobramos o b. O verbo to be fica antes do adjetivo. A palavra than significa do que. Um exemplo e: The large cafe is bigger than the small cafe. A traducao e: O cafe grande e maior que o cafe pequeno.",
  "formula": "Afirmativa: sujeito + to be + adjetivo curto com er ou more + adjetivo longo + than + outro termo. Negativa: sujeito + to be + not + comparativo + than + outro termo. Pergunta: to be + sujeito + comparativo + than + outro termo?",
  "passos": [
    {
      "titulo": "Escolher a forma",
      "texto": "Pense se o adjetivo e curto ou longo. Fast fica faster, e expensive fica more expensive. Em portugues: rapido fica mais rapido, caro fica mais caro."
    },
    {
      "titulo": "Montar a frase afirmativa",
      "texto": "Comece com o sujeito e o verbo to be. Exemplo: The large cafe is bigger than the small cafe. Traducao: O cafe grande e maior que o cafe pequeno."
    },
    {
      "titulo": "Fazer a frase negativa",
      "texto": "Adicione not depois do verbo to be. Exemplo: The large cafe is not cheaper than the small cafe. Traducao: O cafe grande nao e mais barato que o cafe pequeno."
    },
    {
      "titulo": "Fazer a pergunta",
      "texto": "Puxe o verbo to be para o inicio da frase. Exemplo: Is the large cafe bigger than the small cafe? Traducao: O cafe grande e maior que o cafe pequeno?"
    },
    {
      "titulo": "Dar a resposta curta",
      "texto": "Responda com yes ou no, usando o verbo to be. Exemplo: Yes, it is or No, it is not. Traducao: Sim, e ou Nao, nao e."
    }
  ],
  "tabela": {
    "colunas": [
      "Adjetivo",
      "Comparativo",
      "Frase em ingles",
      "Traducao"
    ],
    "linhas": [
      [
        "big",
        "bigger",
        "The large cafe is bigger than the small cafe.",
        "O cafe grande e maior que o cafe pequeno."
      ],
      [
        "expensive",
        "more expensive",
        "The large cafe is more expensive than the small cafe.",
        "O cafe grande e mais caro que o cafe pequeno."
      ],
      [
        "cheap",
        "cheaper",
        "The small cafe is cheaper than the large cafe.",
        "O cafe pequeno e mais barato que o cafe grande."
      ],
      [
        "fast",
        "faster",
        "The train is faster than the bus.",
        "O trem e mais rapido que o onibus."
      ],
      [
        "good",
        "better",
        "This coffee is better than that coffee.",
        "Este cafe e melhor que aquele cafe."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "My brother is taller than me. He plays basketball.",
      "pt": "Meu irmao e mais alto que eu. Ele joga basquete."
    },
    {
      "en": "This phone is more expensive than that one. I want the old model.",
      "pt": "Este celular e mais caro que aquele. Eu quero o modelo antigo."
    },
    {
      "en": "Brazil is bigger than Portugal. It has many states.",
      "pt": "O Brasil e maior que Portugal. Ele tem muitos estados."
    },
    {
      "en": "She is happier than her friend. She has a new job.",
      "pt": "Ela esta mais feliz que a amiga dela. Ela tem um novo emprego."
    },
    {
      "en": "The city is noisier than the village. People drive more cars.",
      "pt": "A cidade e mais barulhenta que a vila. As pessoas dirigem mais carros."
    },
    {
      "en": "My car is faster than your car. It has a new engine.",
      "pt": "Meu carro e mais rapido que seu carro. Ele tem um motor novo."
    },
    {
      "en": "This book is more interesting than that movie. The story is better.",
      "pt": "Este livro e mais interessante que aquele filme. A historia e melhor."
    },
    {
      "en": "He is younger than his sister. He is still a student.",
      "pt": "Ele e mais novo que a irma dele. Ele ainda e estudante."
    },
    {
      "en": "Today is colder than yesterday. Please wear a coat.",
      "pt": "Hoje esta mais frio que ontem. Por favor use um casaco."
    },
    {
      "en": "A train is safer than a motorcycle. It has more space.",
      "pt": "Um trem e mais seguro que uma moto. Ele tem mais espaco."
    },
    {
      "en": "This hotel is better than the old one. The rooms are cleaner.",
      "pt": "Este hotel e melhor que o antigo. Os quartos estao mais limpos."
    },
    {
      "en": "My coffee is worse than yours. The water is too hot.",
      "pt": "Meu cafe e pior que o seu. A agua esta muito quente."
    },
    {
      "en": "She is as smart as her teacher. She solves hard problems.",
      "pt": "Ela e tao inteligente quanto o professor dela. Ela resolve problemas dificeis."
    },
    {
      "en": "This task is easier than the last one. I can finish it today.",
      "pt": "Esta tarefa e mais facil que a ultima. Eu posso terminar hoje."
    }
  ],
  "diaadia": [
    {
      "contexto": "No trabalho usamos comparativos para falar de tarefas e pessoas. Um adjetivo curto ganha er e a palavra than. Um adjetivo longo usa more antes e than depois. Assim voce compara carga, prazo e resultado.",
      "en": "This report is more detailed than the first one. The manager liked it.",
      "pt": "Este relatorio e mais detalhado que o primeiro. O gerente gostou dele."
    },
    {
      "contexto": "Em viagem comparamos lugares, precos e distancias. Usamos bigger, farther, more expensive e than. Isso ajuda a escolher onde ficar e o que visitar. A frase fica clara e pratica.",
      "en": "The beach is farther than the museum. We can take a bus.",
      "pt": "A praia e mais longe que o museu. Podemos pegar um onibus."
    },
    {
      "contexto": "No WhatsApp comparamos planos e preferencias rapidas. Usamos as para igualdade e than para diferenca. Exemplo: as busy as means tao ocupado quanto. Isso serve para mensagens curtas e naturais.",
      "en": "I am as busy as you today. We can talk later.",
      "pt": "Eu estou tao ocupado quanto voce hoje. Podemos conversar depois."
    },
    {
      "contexto": "Em reuniao comparamos ideias, prazos e esforcos. Usamos better, worse e more efficient. Isso mostra qual opcao resolve melhor o problema. Fale com educacao e dados simples.",
      "en": "This plan is better than the old plan. It saves time.",
      "pt": "Este plano e melhor que o plano antigo. Ele economiza tempo."
    },
    {
      "contexto": "Nas compras comparamos tamanho, preco e qualidade. Usamos cheaper, more expensive, smaller e bigger. Isso ajuda a escolher o item com melhor custo. O than sempre aparece na diferenca.",
      "en": "This shirt is cheaper than that jacket. I prefer the shirt.",
      "pt": "Esta camisa e mais barata que aquele casaco. Eu prefiro a camisa."
    },
    {
      "contexto": "Na saude comparamos sintomas, descanso e cuidados. Usamos more rest, less sugar e better sleep. Isso ajuda a explicar mudancas simples no dia a dia. O comparativo deixa a orientacao mais clara.",
      "en": "You need more sleep than usual. Please rest more.",
      "pt": "Voce precisa de mais sono que o normal. Por favor descanse mais."
    },
    {
      "contexto": "No estudo comparamos dificuldade, tempo e notas. Usamos easier, harder, more important e than. Isso ajuda a organizar revisoes e metas. A explicacao fica objetiva para o aluno.",
      "en": "English is easier than math for me. I study every day.",
      "pt": "Ingles e mais facil que matematica para mim. Eu estudo todo dia."
    }
  ],
  "vocabulario": [
    {
      "en": "than",
      "pt": "que",
      "exemplo": "My dog is smaller than your dog. Meu cachorro e menor que seu cachorro."
    },
    {
      "en": "more",
      "pt": "mais",
      "exemplo": "This lesson is more useful than that video. Esta aula e mais util que aquele video."
    },
    {
      "en": "less",
      "pt": "menos",
      "exemplo": "I have less time than you. Eu tenho menos tempo que voce."
    },
    {
      "en": "taller",
      "pt": "mais alto",
      "exemplo": "The tree is taller than the house. A arvore e mais alta que a casa."
    },
    {
      "en": "faster",
      "pt": "mais rapido",
      "exemplo": "My bike is faster than his bike. Minha bicicleta e mais rapida que a bicicleta dele."
    },
    {
      "en": "bigger",
      "pt": "maior",
      "exemplo": "This room is bigger than the office. Esta sala e maior que o escritorio."
    },
    {
      "en": "cheaper",
      "pt": "mais barato",
      "exemplo": "This phone is cheaper than that tablet. Este celular e mais barato que aquele tablet."
    },
    {
      "en": "better",
      "pt": "melhor",
      "exemplo": "This hotel is better than the hostel. Este hotel e melhor que o albergue."
    },
    {
      "en": "worse",
      "pt": "pior",
      "exemplo": "The traffic is worse today than yesterday. O transito esta pior hoje que ontem."
    },
    {
      "en": "easier",
      "pt": "mais facil",
      "exemplo": "This exercise is easier than the test. Este exercicio e mais facil que a prova."
    },
    {
      "en": "as ... as",
      "pt": "tao ... quanto",
      "exemplo": "She is as kind as her mother. Ela e tao gentil quanto a mae dela."
    },
    {
      "en": "more expensive",
      "pt": "mais caro",
      "exemplo": "The car is more expensive than the motorcycle. O carro e mais caro que a moto."
    }
  ],
  "erros": [
    {
      "errado": "She is more tall than her sister (Ela é mais alta que a irmã dela).",
      "certo": "She is taller than her sister (Ela é mais alta que a irmã dela).",
      "porque": "Adjetivos curtos recebem o sufixo -er. A forma more não acompanha esse tipo de adjetivo."
    },
    {
      "errado": "This book is more interesting then that one (Este livro é mais interessante que aquele).",
      "certo": "This book is more interesting than that one (Este livro é mais interessante que aquele).",
      "porque": "Than é a palavra usada para comparação. Then indica tempo ou sequência."
    },
    {
      "errado": "This coffee is gooder than that one (Este café é mais bom que aquele).",
      "certo": "This coffee is better than that one (Este café é melhor que aquele).",
      "porque": "Good e bad possuem comparativos irregulares. Não se adiciona -er a essas palavras."
    },
    {
      "errado": "She is more better than her friend (Ela é mais melhor que a amiga dela).",
      "certo": "She is better than her friend (Ela é melhor que a amiga dela).",
      "porque": "A palavra more já indica comparação. Usar more com better cria um duplo comparativo."
    },
    {
      "errado": "He is as tall than his brother (Ele é tão alto que o irmão dele).",
      "certo": "He is as tall as his brother (Ele é tão alto quanto o irmão dele).",
      "porque": "A estrutura de igualdade usa as no primeiro e no segundo lugar. A palavra than só aparece em comparações diferentes."
    },
    {
      "errado": "This test is easyer than that test (Este teste é mais fácil que aquele).",
      "certo": "This test is easier than that test (Este teste é mais fácil que aquele).",
      "porque": "Adjetivos terminados em y trocam o y por i antes de er. A forma easyer não existe em inglês."
    },
    {
      "errado": "Of the two cities, Paris is the most beautiful (Das duas cidades, Paris é a mais bonita).",
      "certo": "Of the two cities, Paris is more beautiful (Das duas cidades, Paris é mais bonita).",
      "porque": "O superlativo the most é usado para três ou mais itens. Para comparar dois itens, use a forma comparativa."
    }
  ],
  "contraste": "Para comparar dois itens, use taller than (mais alto que). Para dizer que algo é o máximo em três ou mais itens, use the tallest (o mais alto). A estrutura as tall as (tão alto quanto) serve para igualdade. Não use more taller nem the most para comparar duas coisas.",
  "pronuncia": "O sufixo -er costuma soar curto, como em taller (mais alto). A palavra than costuma ser fraca, enquanto as tem som mais aberto. Na frase comparativa, o ritmo sobe antes de than e desce no final.",
  "resumo": [
    "Use taller than (mais alto que).",
    "Use more interesting than (mais interessante que).",
    "Use as tall as (tão alto quanto).",
    "Use better than (melhor que)."
  ],
  "checklist": [
    "Usei -er com adjetivos curtos?",
    "Usei more com adjetivos longos?",
    "Escrevi than e não then?",
    "Evitei duplo comparativo?",
    "Usei as ... as para igualdade?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000307';

update public.lessons set teach_content = $aula${
  "objetivo": "O aluno aprende a falar sobre o maior, o melhor ou o pior de um grupo. Ele usa superlativos para destacar um item entre varios. A aula mostra a forma curta e a forma com most. O objetivo e praticar frases claras no nivel A2.",
  "situacao": "Numa loja de eletronicos, dois amigos querem comprar o celular mais barato. Um deles aponta o modelo menor e diz que ele e o mais leve. O outro diz que o outro celular e o melhor para fotos. Eles tambem falam do pior, que e o mais caro e lento. A conversa ajuda a comparar varios produtos ao mesmo tempo.",
  "regra": "Em ingles, o superlativo destaca o maior, o melhor ou o pior de um grupo. Em portugues, usamos o mais ou o menos antes do adjetivo. Em ingles, adjetivos curtos ganham est no final. Adjetivos longos usam the most antes do adjetivo. Os irregulares mudam a forma, como good para best. O artigo the quase sempre aparece antes do superlativo. Depois podemos usar of ou in para indicar o grupo. A logica e sempre comparar mais de duas coisas. Para duas coisas, o comparativo e mais comum. O superlativo e para tres ou mais itens.",
  "formula": "A estrutura basica e sujeito + verbo + the + superlativo + of ou in + grupo. Para adjetivos curtos use the + adjetivo + est. Para adjetivos longos use the most + adjetivo. Para irregulares use a forma especial.",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "Primeiro veja se o adjetivo e curto ou longo. Use est no final para curto. Use most antes para longo."
    },
    {
      "titulo": "afirmativa",
      "texto": "Monte a frase com o verbo be ou outro verbo. Coloque the antes do superlativo. Termine com in ou of para o grupo."
    },
    {
      "titulo": "negativa",
      "texto": "Use do not ou does not antes do verbo. Mantenha the superlativo depois do verbo. A frase diz que algo nao e o mais."
    },
    {
      "titulo": "pergunta",
      "texto": "Comece com is, are ou do. Depois coloque o sujeito e o superlativo. Finalize com in ou of do grupo."
    },
    {
      "titulo": "resposta curta",
      "texto": "Responda com yes ou no e o auxiliar. Use it is ou they are para manter a frase curta. Se for no, use is not ou are not."
    }
  ],
  "tabela": {
    "colunas": [
      "Adjetivo",
      "Forma",
      "Exemplo em ingles",
      "Traducao"
    ],
    "linhas": [
      [
        "tall",
        "the tallest",
        "He is the tallest student in class.",
        "Ele e o aluno mais alto na turma."
      ],
      [
        "expensive",
        "the most expensive",
        "This phone is the most expensive one here.",
        "Este celular e o mais caro aqui."
      ],
      [
        "good",
        "the best",
        "That is the best coffee in town.",
        "Aquele e o melhor cafe na cidade."
      ],
      [
        "bad",
        "the worst",
        "It is the worst film of the year.",
        "Ele e o pior filme do ano."
      ],
      [
        "short",
        "the shortest",
        "She is the shortest girl in school.",
        "Ela e a menina mais baixa na escola."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "This city is the biggest in the country. It has many people.",
      "pt": "Esta cidade e a maior do Brasil. Ela tem muitas pessoas."
    },
    {
      "en": "This building is the tallest in our town. It has fifty floors.",
      "pt": "Este edificio e o mais alto da nossa cidade. Ele tem cinquenta andares."
    },
    {
      "en": "The blue book is the cheapest in the store. The red book is more expensive.",
      "pt": "O livro azul e o mais barato da loja. O livro vermelho e mais caro."
    },
    {
      "en": "My mother is the best cook in the family. Her cake is very good.",
      "pt": "Minha mae e a melhor cozinheira da familia. O bolo dela e muito bom."
    },
    {
      "en": "This phone is the worst in my office. It is slow and it is old.",
      "pt": "Este celular e o pior do meu escritorio. Ele e lento e ele e velho."
    },
    {
      "en": "The Amazon is the longest river in the world. The Nile is also very long.",
      "pt": "O rio Amazonas e o mais longo do mundo. O rio Nilo tambem e muito longo."
    },
    {
      "en": "This test is the most difficult in the course. I need to study more.",
      "pt": "Esta prova e a mais dificil do curso. Eu preciso estudar mais."
    },
    {
      "en": "My little dog is the fastest in the park. He runs after the ball.",
      "pt": "Meu cachorro pequeno e o mais rapido do parque. Ele corre atras da bola."
    },
    {
      "en": "This hotel is the most beautiful on our trip. We take many photos.",
      "pt": "Este hotel e o mais bonito da nossa viagem. Nos tiramos muitas fotos."
    },
    {
      "en": "The old bridge is the shortest in the city. The new bridge is longer.",
      "pt": "A ponte velha e a mais curta da cidade. A ponte nova e mais longa."
    },
    {
      "en": "This is the best coffee in the shop. The other coffee is worse.",
      "pt": "Este e o melhor cafe da loja. Outro cafe e pior."
    },
    {
      "en": "That mountain is the highest in the region. Snow is on top.",
      "pt": "Aquela montanha e a mais alta da regiao. Neve esta no topo."
    },
    {
      "en": "These shoes are the most comfortable in the store. My feet feel good.",
      "pt": "Estes sapatos sao os mais confortaveis da loja. Meus pes ficam bem."
    },
    {
      "en": "The last movie is the worst in the series. The first movie is better.",
      "pt": "O ultimo filme e o pior da serie. O primeiro filme e melhor."
    }
  ],
  "diaadia": [
    {
      "contexto": "No trabalho, voce fala sobre metas. Voce compara resultados.",
      "en": "This is our best quarter. We have the most sales this month.",
      "pt": "Este e nosso melhor trimestre. Nos temos mais vendas este mes."
    },
    {
      "contexto": "Na viagem, voce fala sobre lugares. Voce escolhe o melhor ponto.",
      "en": "This is the most interesting museum. It is the oldest in the city.",
      "pt": "Este e o museu mais interessante. Ele e o mais antigo da cidade."
    },
    {
      "contexto": "No WhatsApp, voce manda fotos. Voce elogia algo.",
      "en": "This is the funniest photo. My cat is the cutest.",
      "pt": "Esta e a foto mais divertida. Meu gato e o mais fofo."
    },
    {
      "contexto": "Na reuniao, voce escolhe uma ideia. Voce fala sobre a melhor opcao.",
      "en": "Your plan is the best. It is the simplest for the team.",
      "pt": "Seu plano e o melhor. Ele e o mais simples para a equipe."
    },
    {
      "contexto": "Nas compras, voce compara precos. Voce fala sobre o mais barato.",
      "en": "This shirt is the cheapest. That jacket is the most expensive.",
      "pt": "Esta camisa e a mais barata. Aquela jaqueta e a mais cara."
    },
    {
      "contexto": "Na saude, voce fala sobre sintomas. Voce procura o melhor cuidado.",
      "en": "This is the worst pain. I need the best doctor.",
      "pt": "Esta e a pior dor. Eu preciso do melhor medico."
    },
    {
      "contexto": "No estudo, voce fala sobre provas. Voce precisa de mais tempo.",
      "en": "This exam is the hardest. I need the most time.",
      "pt": "Esta prova e a mais dificil. Eu preciso de mais tempo."
    }
  ],
  "vocabulario": [
    {
      "en": "biggest",
      "pt": "maior",
      "exemplo": "This city is the biggest. It has many people."
    },
    {
      "en": "best",
      "pt": "melhor",
      "exemplo": "My mother is the best cook. Her cake is very good."
    },
    {
      "en": "worst",
      "pt": "pior",
      "exemplo": "This phone is the worst. It is slow and it is old."
    },
    {
      "en": "tallest",
      "pt": "mais alto",
      "exemplo": "This building is the tallest. It has fifty floors."
    },
    {
      "en": "cheapest",
      "pt": "mais barato",
      "exemplo": "This phone is the cheapest. That phone is more expensive."
    },
    {
      "en": "most expensive",
      "pt": "mais caro",
      "exemplo": "This car is the most expensive. That car is cheaper."
    },
    {
      "en": "fastest",
      "pt": "mais rapido",
      "exemplo": "My dog is the fastest. He runs after the ball."
    },
    {
      "en": "most difficult",
      "pt": "mais dificil",
      "exemplo": "This test is the most difficult. I need to study more."
    },
    {
      "en": "most beautiful",
      "pt": "mais bonito",
      "exemplo": "This hotel is the most beautiful. We take many photos."
    },
    {
      "en": "longest",
      "pt": "mais longo",
      "exemplo": "The Amazon is the longest river. The Nile is also long."
    },
    {
      "en": "shortest",
      "pt": "mais curto",
      "exemplo": "This bridge is the shortest. That bridge is longer."
    },
    {
      "en": "most comfortable",
      "pt": "mais confortavel",
      "exemplo": "These shoes are the most comfortable. My feet feel good."
    }
  ],
  "erros": [
    {
      "errado": "He is the big in the class. Ele e o grande na turma.",
      "certo": "He is the biggest in the class. Ele e o maior na turma.",
      "porque": "O adjetivo curto precisa do sufixo est para formar o superlativo. A frase sem est soa como um adjetivo normal e nao destaca o grupo."
    },
    {
      "errado": "She is more tall in the group. Ela e mais alta no grupo.",
      "certo": "She is the tallest in the group. Ela e a mais alta no grupo.",
      "porque": "More nao combina com adjetivos curtos. O correto e usar o sufixo est para adjetivos curtos."
    },
    {
      "errado": "This is most popular book. Este e mais popular livro.",
      "certo": "This is the most popular book. Este e o livro mais popular.",
      "porque": "O superlativo com most precisa do artigo the. Sem the, a frase fica incompleta e perde o sentido de destaque."
    },
    {
      "errado": "That is the most best movie. Aquele e o mais melhor filme.",
      "certo": "That is the best movie. Aquele e o melhor filme.",
      "porque": "Best ja e o superlativo irregular de good. Adicionar most cria um superlativo duplo e fica errado."
    },
    {
      "errado": "He is the goodest student. Ele e o melhor aluno.",
      "certo": "He is the best student. Ele e o melhor aluno.",
      "porque": "Good tem superlativo irregular e nao aceita est. O aluno precisa memorizar as formas boas e ruins separadamente."
    },
    {
      "errado": "It is the bigest dog. Ele e o cachorro grande.",
      "certo": "It is the biggest dog. Ele e o cachorro maior.",
      "porque": "Adjetivos curtos com uma vogal e uma consoante final dobram a consoante antes de est. Big precisa de dois g para ficar biggest."
    },
    {
      "errado": "This city is the most expensive than that one. Esta cidade e a mais cara do que aquela.",
      "certo": "This city is more expensive than that one. Esta cidade e mais cara do que aquela.",
      "porque": "Than marca comparacao entre dois itens e pede comparativo. Para superlativo, use the e um grupo maior, sem than."
    }
  ],
  "contraste": "O comparativo compara dois itens e usa than. O superlativo destaca um item em um grupo de tres ou mais. Use the antes do superlativo para mostrar o topo do grupo. Assim, taller than is correct, but the tallest in the class is correct too.",
  "pronuncia": "O final est soa como um ist curto e leve. O the antes do superlativo tem som fraco e rapido. Palavras longas com most costumam ter ritmo mais aberto.",
  "resumo": [
    "Superlativo destaca o maior, o melhor ou o pior de um grupo.",
    "Adjetivos curtos usam est e artigo the.",
    "Adjetivos longos usam most e artigo the.",
    "Formas como best e worst sao irregulares."
  ],
  "checklist": [
    "Voce sabe quando usar est em adjetivos curtos?",
    "Voce lembra de colocar the antes do superlativo?",
    "Voce evita more em adjetivos curtos?",
    "Voce conhece as formas irregulares como best e worst?",
    "Voce distingue superlativo de comparativo com than?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000308';

update public.lessons set teach_content = $aula${
  "objetivo": "Nesta aula voce aprende a falar sobre habilidade, conselho e obrigacao. Voce usa can para dizer que pode fazer algo. Voce usa should para dar conselho. Voce usa must e have to para falar de obrigacao.",
  "situacao": "Voce esta em uma escola de idiomas e precisa falar com um colega. Ele quer saber se voce pode ajudar na atividade. Voce diz que pode ajudar porque ja sabe a materia. Depois voce lembra que deve estudar mais hoje. Ele diz que precisa entregar a tarefa agora. Voce concorda e diz que tambem tem que ir embora.",
  "regra": "Modais em ingles sao palavras pequenas que mudam a ideia do verbo. Can mostra habilidade, como saber fazer algo. Should mostra conselho, como dizer que algo e bom ou certo. Must mostra obrigacao forte, muitas vezes uma regra. Have to tambem mostra obrigacao, mas pode vir de uma situacao externa. Em portugues, usamos poder, dever e ter que, mas em ingles o verbo principal fica no infinitivo sem to depois de can, should e must. Have to usa to, porque have to funciona como expressao, nao como modal puro. Na negativa, can vira cannot e should vira should not. Must not diz que algo e proibido. Do not have to diz que algo nao e obrigatorio.",
  "formula": "Sujeito + can / should / must + verbo base. Sujeito + have to + verbo base. Na pergunta, coloque o modal antes do sujeito.",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "Escolha a ideia da frase antes de usar o modal. Can fala de habilidade, should fala de conselho e must ou have to fala de obrigacao. Para habilidade, use can em I can swim, que significa Eu sei nadar."
    },
    {
      "titulo": "afirmativa",
      "texto": "Na forma afirmativa, use can, should ou must antes do verbo base. You should study significa Voce deve estudar. She has to work significa Ela tem que trabalhar."
    },
    {
      "titulo": "negativa",
      "texto": "Na forma negativa, use cannot, should not, must not ou do not have to. I cannot swim significa Eu nao sei nadar. You must not run significa Voce nao pode correr."
    },
    {
      "titulo": "pergunta",
      "texto": "Para perguntar, coloque can, should ou must antes do sujeito. Can you help me significa Voce pode me ajudar? Do I have to pay significa Eu preciso pagar?"
    },
    {
      "titulo": "resposta curta",
      "texto": "Na resposta curta, use o mesmo modal da pergunta. Yes, I can significa Sim, eu posso. No, I should not significa Nao, eu nao deveria."
    }
  ],
  "tabela": {
    "colunas": [
      "forma",
      "uso",
      "exemplo em ingles",
      "traducao"
    ],
    "linhas": [
      [
        "can",
        "habilidade",
        "I can swim",
        "Eu sei nadar"
      ],
      [
        "should",
        "conselho",
        "You should study",
        "Voce deve estudar"
      ],
      [
        "must",
        "obrigacao forte",
        "He must go",
        "Ele precisa ir"
      ],
      [
        "have to",
        "obrigacao externa",
        "She has to work",
        "Ela tem que trabalhar"
      ],
      [
        "do not have to",
        "falta de obrigacao",
        "I do not have to go",
        "Eu nao preciso ir"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I can speak English.",
      "pt": "Eu sei falar ingles. Use can para mostrar habilidade. Can significa poder ou saber fazer algo."
    },
    {
      "en": "She can drive a car.",
      "pt": "Ela sabe dirigir um carro. Can mostra uma habilidade real. A frase afirma capacidade de fazer algo."
    },
    {
      "en": "We can help you.",
      "pt": "Podemos ajudar voce. Use can para mostrar habilidade de grupo. Can tambem serve para oferecer ajuda."
    },
    {
      "en": "You should rest now.",
      "pt": "Voce deve descansar agora. Use should para dar conselho. Should indica algo bom ou recomendado."
    },
    {
      "en": "He should drink water.",
      "pt": "Ele deve beber agua. Should mostra um conselho simples. A frase orienta cuidado com a saude."
    },
    {
      "en": "They should study more.",
      "pt": "Eles devem estudar mais. Use should para sugerir uma acao. A frase indica uma recomendacao amigavel."
    },
    {
      "en": "You must wear a mask.",
      "pt": "Voce deve usar uma mascara. Must mostra obrigacao forte. A frase indica regra ou necessidade."
    },
    {
      "en": "I must finish my work.",
      "pt": "Eu preciso terminar meu trabalho. Must mostra uma obrigacao pessoal. A frase diz que a tarefa parece necessaria."
    },
    {
      "en": "She has to call her mother.",
      "pt": "Ela precisa ligar para a mae dela. Have to mostra obrigacao externa. A frase indica algo que precisa ser feito."
    },
    {
      "en": "We have to pay the bill.",
      "pt": "Precisamos pagar a conta. Have to mostra uma obrigacao pratica. A frase diz que o pagamento parece necessario."
    },
    {
      "en": "He cannot come today.",
      "pt": "Ele nao pode vir hoje. Cannot mostra falta de possibilidade. A frase nega a capacidade ou a presenca."
    },
    {
      "en": "You should not eat candy.",
      "pt": "Voce nao deve comer doce. Should not da um conselho negativo. A frase recomenda evitar algo."
    },
    {
      "en": "Do you have to leave now?",
      "pt": "Voce precisa sair agora? Have to pode fazer perguntas. A frase pergunta sobre obrigacao imediata."
    },
    {
      "en": "Can I open the window?",
      "pt": "Posso abrir a janela? Can faz pedidos simples. A frase pede permissao com educacao."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "You must send the report today.",
      "pt": "Voce deve enviar o relatorio hoje. Must mostra uma regra no trabalho. A frase comunica uma obrigacao clara."
    },
    {
      "contexto": "viagem",
      "en": "I have to buy my ticket.",
      "pt": "Eu preciso comprar meu bilhete. Have to mostra uma obrigacao na viagem. A frase diz que algo precisa ser feito antes."
    },
    {
      "contexto": "WhatsApp",
      "en": "Can you call me later?",
      "pt": "Voce pode me ligar depois? Can faz pedidos no WhatsApp. A frase pede algo simples e educado."
    },
    {
      "contexto": "reuniao",
      "en": "We should start the meeting now.",
      "pt": "Devemos comecar a reuniao agora. Should da um conselho ou sugestao. A frase orienta o grupo a iniciar."
    },
    {
      "contexto": "compras",
      "en": "You should compare the prices.",
      "pt": "Voce deve comparar os precos. Should da um conselho na compra. A frase ajuda a evitar gastar demais."
    },
    {
      "contexto": "saude",
      "en": "He must take the medicine.",
      "pt": "Ele deve tomar o remedio. Must mostra obrigacao forte na saude. A frase indica cuidado necessario."
    },
    {
      "contexto": "estudo",
      "en": "Students have to read the text.",
      "pt": "Os estudantes precisam ler o texto. Have to mostra obrigacao no estudo. A frase diz que a leitura parece necessaria."
    }
  ],
  "vocabulario": [
    {
      "en": "can",
      "pt": "poder ou saber. Can mostra habilidade. Use can para dizer o que voce consegue fazer.",
      "exemplo": "I can swim. Eu sei nadar. Can mostra uma habilidade clara."
    },
    {
      "en": "should",
      "pt": "dever para conselho. Should indica algo bom. Use should para orientar com calma.",
      "exemplo": "You should sleep. Voce deve dormir. Should da um conselho simples."
    },
    {
      "en": "must",
      "pt": "dever forte. Must mostra regra ou necessidade. Use must para obrigacoes importantes.",
      "exemplo": "I must go. Eu preciso ir. Must mostra uma obrigacao forte."
    },
    {
      "en": "have to",
      "pt": "precisar fazer. Have to mostra obrigacao externa. Use have to para tarefas necessarias.",
      "exemplo": "We have to work. Precisamos trabalhar. Have to indica uma obrigacao pratica."
    },
    {
      "en": "ability",
      "pt": "habilidade. A palavra descreve capacidade. Use ability para falar do que alguem sabe fazer.",
      "exemplo": "Her ability is good. A habilidade dela parece boa. Ability mostra competencia."
    },
    {
      "en": "advice",
      "pt": "conselho. A palavra indica orientacao. Use advice para falar de algo recomendado.",
      "exemplo": "The advice is simple. O conselho parece simples. Advice ajuda a escolher um caminho."
    },
    {
      "en": "obligation",
      "pt": "obrigacao. A palavra mostra uma tarefa necessaria. Use obligation para falar de regras.",
      "exemplo": "The obligation is clear. A obrigacao parece clara. Obligation indica algo que deve ser feito."
    },
    {
      "en": "skill",
      "pt": "habilidade pratica. A palavra descreve algo aprendido. Use skill para falar de trabalho ou estudo.",
      "exemplo": "Coding is a skill. Programar conta como habilidade pratica. Skill mostra capacidade treinada."
    },
    {
      "en": "need",
      "pt": "necessidade. A palavra mostra algo importante. Use need para falar de coisas urgentes.",
      "exemplo": "The need is urgent. A necessidade parece urgente. Need indica algo essencial."
    },
    {
      "en": "permission",
      "pt": "permissao. A palavra mostra autorizacao. Use permission para falar de algo permitido.",
      "exemplo": "The permission is easy. A permissao parece facil. Permission mostra autorizacao simples."
    },
    {
      "en": "rule",
      "pt": "regra. A palavra indica algo obrigatorio. Use rule para falar de normas.",
      "exemplo": "The rule is strict. A regra parece rigorosa. Rule mostra uma norma forte."
    },
    {
      "en": "task",
      "pt": "tarefa. A palavra mostra um trabalho simples. Use task para falar de algo a fazer.",
      "exemplo": "The task is short. A tarefa parece curta. Task indica uma atividade curta."
    }
  ],
  "erros": [
    {
      "errado": "You should to rest. (Voce deve descansar.)",
      "certo": "You should rest. (Voce deve descansar.)",
      "porque": "Depois de should nao use to antes do verbo. Use should para dar conselho."
    },
    {
      "errado": "I am can swim. (Eu sei nadar.)",
      "certo": "I can swim. (Eu sei nadar.)",
      "porque": "O modal can ja mostra habilidade. Nao use am com can."
    },
    {
      "errado": "He musts study. (Ele deve estudar.)",
      "certo": "He must study. (Ele deve estudar.)",
      "porque": "Must nao recebe s com he, she e it. Use must para dever forte."
    },
    {
      "errado": "I have go now. (Eu tenho que ir agora.)",
      "certo": "I have to go now. (Eu tenho que ir agora.)",
      "porque": "Have to precisa de to antes do verbo. O verbo depois de to fica na forma base."
    },
    {
      "errado": "She have to work. (Ela tem que trabalhar.)",
      "certo": "She has to work. (Ela tem que trabalhar.)",
      "porque": "Have to muda com he, she e it. Use has to na terceira pessoa."
    },
    {
      "errado": "I had to went. (Eu tive que ir.)",
      "certo": "I had to go. (Eu tive que ir.)",
      "porque": "Had to e o passado de have to. Depois de had to use a forma base do verbo."
    },
    {
      "errado": "You do not have to park here. (Voce nao pode estacionar aqui.)",
      "certo": "You must not park here. (Voce nao deve estacionar aqui.)",
      "porque": "Do not have to indica falta de dever. Para dizer que algo nao pode ser feito use must not ou cannot."
    }
  ],
  "contraste": "Have to mostra dever comum no dia a dia. Must mostra dever forte e aparece mais em regras. Do not have to diz que algo nao e preciso. Must not diz que algo nao pode ser feito.",
  "pronuncia": "Can tem som curto e fraco em frases afirmativas. Should e must soam mais fortes em frases negativas e de dever. Have to tem ritmo com to curto e o verbo principal mais forte.",
  "resumo": [
    "Can mostra habilidade. Use can com a forma base.",
    "Should mostra conselho. Use should sem to.",
    "Must mostra dever forte. Use must sem to.",
    "Have to mostra dever comum. Use have to com to."
  ],
  "checklist": [
    "Eu sei quando usar can para habilidade?",
    "Eu sei quando usar should para conselho?",
    "Eu sei quando usar must para dever forte?",
    "Eu sei quando usar have to para dever comum?",
    "Eu sei a diferenca entre do not have to e must not?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000309';

update public.lessons set teach_content = $aula${
  "objetivo": "O aluno usa pronomes objeto me, him, her, us e them em frases simples. O aluno descreve pessoas com adjetivos basicos. O aluno entende a diferenca entre pronomes de sujeito e pronomes de objeto. O aluno pratica afirmativas, negativas e perguntas com respostas curtas.",
  "situacao": "Na escola, Lucas fala sobre sua turma. Ele diz: My teacher is kind, e traduz: Minha professora e gentil. She helps me every day, e traduz: Ela me ajuda todos os dias. My friend calls him after class, e traduz: Meu amigo liga para ele depois da aula. We like them, e traduz: Nos gostamos deles.",
  "regra": "Pronome objeto aparece depois do verbo. Em portugues, o pronome pode vir antes do verbo, como em Ela me ajuda. Em ingles, o pronome fica depois, como em She helps me. Use me para mim, him para ele, her para ela, us para nos e them para eles. O verbo descreve a acao, e o pronome objeto mostra quem recebe a acao. Adjetivos descrevem pessoas e vao antes do substantivo em ingles, como kind teacher, que significa professora gentil. Em portugues, o adjetivo pode vir antes ou depois, como professora gentil ou gentil professora. Para descrever, use I am, You are, He is, She is, It is, We are, They are. Use do not para negativo e does not para ele ou ela. Perguntas usam Do ou Does antes do sujeito, e respostas curtas usam Yes ou No com o auxiliar.",
  "formula": "Use sujeito + verbo + pronome objeto. Exemplo: He sees me, e traduz: Ele me ve.",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "Escolha o pronome objeto certo para a pessoa. Me, him, her, us e them mostram quem recebe a acao. Pense se a frase fala sobre mim, ele, ela, nos ou eles."
    },
    {
      "titulo": "Afirmativa",
      "texto": "Na frase afirmativa, use sujeito, verbo e pronome objeto. Exemplo: She calls me, e traduz: Ela me liga. Exemplo: He likes us, e traduz: Ele gosta de nos."
    },
    {
      "titulo": "Negativa",
      "texto": "Na negativa, use do not ou does not antes do verbo principal. Exemplo: I do not see him, e traduz: Eu nao vejo ele. Exemplo: She does not like them, e traduz: Ela nao gosta deles."
    },
    {
      "titulo": "Pergunta",
      "texto": "Na pergunta, use Do ou Does antes do sujeito. Exemplo: Do you know her, e traduz: Voce conhece ela? Exemplo: Does he help us, e traduz: Ele nos ajuda?"
    },
    {
      "titulo": "Resposta curta",
      "texto": "Na resposta curta, use Yes ou No com o auxiliar. Exemplo: Yes, I do, e traduz: Sim, eu conheco. Exemplo: No, she does not, e traduz: Nao, ela nao ajuda."
    }
  ],
  "tabela": {
    "colunas": [
      "Pronome",
      "Exemplo com descricao",
      "Traducao",
      "Quem recebe",
      "Detalhe"
    ],
    "linhas": [
      [
        "me",
        "The kind teacher helps me.",
        "A professora gentil me ajuda.",
        "Pessoa que fala.",
        "Adjetivo kind descreve a professora."
      ],
      [
        "him",
        "My tall friend calls him.",
        "Meu amigo alto liga para ele.",
        "Homem ou menino.",
        "Adjetivo tall descreve o amigo."
      ],
      [
        "her",
        "The nice girl sees her.",
        "A menina legal ve ela.",
        "Mulher ou menina.",
        "Adjetivo nice descreve a menina."
      ],
      [
        "us",
        "The funny teacher likes us.",
        "O professor alegre gosta de nos.",
        "Grupo que fala.",
        "Adjetivo funny descreve o professor."
      ],
      [
        "them",
        "The polite students help them.",
        "Os estudantes educados ajudam eles.",
        "Grupo de pessoas.",
        "Adjetivo polite descreve os estudantes."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I see him at school. He is tall and quiet.",
      "pt": "Eu o vejo na escola. Ele e alto e calmo."
    },
    {
      "en": "She calls me every day. I am happy and friendly.",
      "pt": "Ela me liga todos os dias. Eu estou feliz e gentil."
    },
    {
      "en": "We help them at home. They are old and tired.",
      "pt": "Nos ajudamos eles em casa. Eles sao velhos e cansados."
    },
    {
      "en": "My friend likes her. She is young and funny.",
      "pt": "Meu amigo gosta dela. Ela e jovem e divertida."
    },
    {
      "en": "The teacher asks us questions. We are smart and calm.",
      "pt": "O professor faz perguntas a nos. Nos somos inteligentes e calmos."
    },
    {
      "en": "Please call me now. I am ready and busy.",
      "pt": "Por favor, me ligue agora. Eu estou pronto e ocupado."
    },
    {
      "en": "I do not know him. He is tall and strong.",
      "pt": "Eu nao sei quem ele e. Ele e alto e forte."
    },
    {
      "en": "She does not help us. We are tired and sad.",
      "pt": "Ela nao nos ajuda. Nos estamos cansados e tristes."
    },
    {
      "en": "They see me at work. I am happy and ready.",
      "pt": "Eles me veem no trabalho. Eu estou feliz e pronto."
    },
    {
      "en": "Call her now. She is busy and calm.",
      "pt": "Ligue para ela agora. Ela esta ocupada e calma."
    },
    {
      "en": "I do not see them. They are short and quiet.",
      "pt": "Eu nao vejo eles. Eles sao baixos e calmos."
    },
    {
      "en": "He helps me every day. I am smart and kind.",
      "pt": "Ele me ajuda todos os dias. Eu sou inteligente e gentil."
    },
    {
      "en": "We do not know her. She is old and nice.",
      "pt": "Nos nao conhecemos ela. Ela e velha e boa."
    },
    {
      "en": "The nurse helps us at the hospital. We are sick and tired.",
      "pt": "A enfermeira nos ajuda no hospital. Nos estamos doentes e cansados."
    }
  ],
  "diaadia": [
    {
      "contexto": "No trabalho. A equipe precisa de ajuda.",
      "en": "I help my boss. He is busy and smart. We do not see them today.",
      "pt": "Eu ajudo meu chefe. Ele esta ocupado e inteligente. Nos nao vemos eles hoje."
    },
    {
      "contexto": "Na viagem. O hotel esta perto.",
      "en": "She calls me at the hotel. He is tall and kind. I do not know them.",
      "pt": "Ela me liga no hotel. Ele e alto e gentil. Eu nao sei quem eles sao."
    },
    {
      "contexto": "No WhatsApp. O grupo esta ativo.",
      "en": "They send me photos. We are happy and ready. I do not see her now.",
      "pt": "Eles me mandam fotos. Nos estamos felizes e prontos. Eu nao vejo ela agora."
    },
    {
      "contexto": "Na reuniao. O projeto precisa de cuidado.",
      "en": "The manager asks us questions. They are calm and busy. I help her today.",
      "pt": "O gerente faz perguntas a nos. Eles estao calmos e ocupados. Eu ajudo ela hoje."
    },
    {
      "contexto": "Nas compras. A loja esta cheia.",
      "en": "I do not see him in the store. She is nice and tall. They help us at the store.",
      "pt": "Eu nao vejo ele na loja. Ela e boa e alta. Eles nos ajudam na loja."
    },
    {
      "contexto": "Na saude. O paciente precisa de ajuda.",
      "en": "The doctor helps me at the clinic. He is kind and quiet. We call them now.",
      "pt": "O medico me ajuda na clinica. Ele e gentil e calmo. Nos ligamos para eles agora."
    },
    {
      "contexto": "No estudo. O aluno precisa de ajuda.",
      "en": "The teacher explains it to us. They are smart and happy. I do not know her.",
      "pt": "O professor explica para nos. Eles sao inteligentes e felizes. Eu nao sei quem ela e."
    }
  ],
  "vocabulario": [
    {
      "en": "me",
      "pt": "mim",
      "exemplo": "Call me now. I am ready. Ligue para mim agora. Eu estou pronto."
    },
    {
      "en": "him",
      "pt": "ele",
      "exemplo": "I see him today. He is tall. Eu vejo ele hoje. Ele e alto."
    },
    {
      "en": "her",
      "pt": "ela",
      "exemplo": "I call her now. She is young. Eu ligo para ela agora. Ela e jovem."
    },
    {
      "en": "us",
      "pt": "nos",
      "exemplo": "They ask us questions. We are smart. Eles fazem perguntas a nos. Nos somos inteligentes."
    },
    {
      "en": "them",
      "pt": "eles",
      "exemplo": "I do not know them. They are old. Eu nao sei quem eles sao. Eles sao velhos."
    },
    {
      "en": "tall",
      "pt": "alto",
      "exemplo": "He is tall and strong. I see him. Ele e alto e forte. Eu vejo ele."
    },
    {
      "en": "short",
      "pt": "baixo",
      "exemplo": "She is short and quiet. I help her. Ela e baixa e calma. Eu ajudo ela."
    },
    {
      "en": "friendly",
      "pt": "gentil",
      "exemplo": "They are friendly and calm. I know them. Eles sao gentis e calmos. Eu sei quem eles sao."
    },
    {
      "en": "young",
      "pt": "jovem",
      "exemplo": "He is young and happy. I see him. Ele e jovem e feliz. Eu vejo ele."
    },
    {
      "en": "old",
      "pt": "velho",
      "exemplo": "She is old and kind. I help her. Ela e velha e gentil. Eu ajudo ela."
    },
    {
      "en": "happy",
      "pt": "feliz",
      "exemplo": "We are happy and ready. They see us. Nos estamos felizes e prontos. Eles veem nos."
    },
    {
      "en": "tired",
      "pt": "cansado",
      "exemplo": "I am tired and busy. He helps me. Eu estou cansado e ocupado. Ele me ajuda."
    }
  ],
  "erros": [
    {
      "errado": "I see she. (Eu vejo ela.)",
      "certo": "I see her. (Eu vejo ela.)",
      "porque": "Depois de verbos como see use pronome objeto. She e pronome sujeito e so aparece antes do verbo."
    },
    {
      "errado": "I see her. (Eu vejo ele.)",
      "certo": "I see him. (Eu vejo ele.)",
      "porque": "Use him para objeto masculino e her para objeto feminino. A frase descreve um homem, portanto o pronome deve ser him."
    },
    {
      "errado": "I see they. (Eu vejo eles.)",
      "certo": "I see them. (Eu vejo eles.)",
      "porque": "Depois de verbos no plural use them como objeto. They e pronome sujeito e nao aparece depois de see."
    },
    {
      "errado": "This book is for we. (Este livro e para nos.)",
      "certo": "This book is for us. (Este livro e para nos.)",
      "porque": "Depois de palavras como for use us como pronome objeto. We e pronome sujeito e so funciona antes do verbo."
    },
    {
      "errado": "Him is tall. (Ele e alto.)",
      "certo": "He is tall. (Ele e alto.)",
      "porque": "Para descrever pessoas use he como sujeito. Him e pronome objeto e nao pode iniciar a frase para descrever pessoas."
    },
    {
      "errado": "Please call we. (Por favor ligue para nos.)",
      "certo": "Please call us. (Por favor ligue para nos.)",
      "porque": "Em ordens educadas use us depois de call. We e sujeito e nao fica depois do verbo imperativo."
    },
    {
      "errado": "She is teacher. (Ela e professora.)",
      "certo": "She is a teacher. (Ela e professora.)",
      "porque": "Para nomes de trabalho use a ou an depois de is. A frase precisa de artigo singular em ingles."
    }
  ],
  "contraste": "Use I, you, he, she, we, they before verbs. Use me, you, him, her, us, them after verbs and after for. He is tall means Ele e alto and uses subject pronoun. I see him means Eu vejo ele and uses object pronoun.",
  "pronuncia": "Em me, him, her, us, them os sons sao curtos e fracos. Use som fraco no meio da frase para soar mais fluente. Diga I see them com ritmo curto em them para nao separar demais.",
  "resumo": [
    "Use me, him, her, us, them depois de verbos. They nao e pronome objeto.",
    "Use he, she e they antes de verbos. Him e her sao objeto.",
    "Depois de for use us e them. Depois de call use me e us.",
    "Para descrever pessoas use is com adjetivos. Use a ou an para nomes de trabalho."
  ],
  "checklist": [
    "Eu uso me, him, her, us, them depois de verbos? Eu confiro se o pronome esta certo.",
    "Eu uso them depois de see e for? Eu nao uso they como objeto.",
    "Eu uso him para homem e her para mulher? Eu verifico a pessoa antes de falar.",
    "Eu uso he, she e they como sujeito? Eu nao coloco him no inicio da frase.",
    "Eu descrevo pessoas com is e adjetivos? Eu uso a ou an para nomes de trabalho."
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000310';

commit;
