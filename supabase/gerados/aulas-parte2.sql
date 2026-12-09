begin;

update public.lessons set teach_content = $aula${
  "objetivo": "O objetivo da aula e pedir e entender direcoes em viagens. Voce vai aprender a perguntar onde fica um lugar e a ouvir respostas simples. Tambem vai usar frases para confirmar informacoes e evitar erros.",
  "situacao": "Imagine que voce chega ao aeroporto e precisa ir para o hotel. Voce pergunta em ingles Where is the bus station, ou seja, Onde fica a estacao de onibus. A resposta diz It is on the left, ou seja, fica na esquerda. Voce confirma com Do I take the bus, ou seja, eu pego o onibus. Ele diz Take the bus and do not turn right, ou seja, pegue o onibus e nao vire a direita. Voce segue a direcao e chega ao seu destino.",
  "regra": "Em ingles, as direcoes usam verbos no imperativo, como go, turn, take e continue. No portugues, voce tambem diz vire a esquerda ou siga em frente, mas a ordem das palavras pode mudar. A palavra left significa esquerda, e a palavra right significa direita. Use the antes de lugares e objetos comuns, como the bus station ou the hotel. Em perguntas com where, o verbo comeca com is quando o lugar e singular. Use do not para negar uma ordem, como do not turn left. Para confirmar, repita a informacao em ingles com uma frase curta. Essa estrutura ajuda a evitar erros em viagens, porque o vocabulario e simples e previsivel.",
  "formula": "A formula basica e Where is the place para perguntar e It is on the left para responder. Para direcoes use Go straight, turn left, take the bus ou do not turn right.",
  "passos": [
    {
      "titulo": "Escolher a forma",
      "texto": "A primeira escolha e usar uma ordem ou uma pergunta. Para ordem, use palavras como go, turn e take. Para pergunta, use where is ou how do I get to."
    },
    {
      "titulo": "Forma afirmativa",
      "texto": "Na forma afirmativa, o verbo fica no imperativo para dar direcoes. Use It is on the left para dizer onde algo fica. Use Go straight ahead para pedir que a pessoa siga em frente."
    },
    {
      "titulo": "Forma negativa",
      "texto": "Na forma negativa, use do not antes do verbo de direcao. Use Do not turn right para dizer nao vire a direita. Use It is not near the station para dizer que nao fica perto."
    },
    {
      "titulo": "Pergunta",
      "texto": "Na pergunta, comece com where, how ou can. Use Where is the hotel para perguntar onde fica o hotel. Use How do I get to the bus station para perguntar como chegar."
    },
    {
      "titulo": "Resposta curta",
      "texto": "Na resposta curta, confirme o local com uma frase simples. Use Yes, it is near the corner para dizer sim, fica na esquina. Use No, it is not on the left para dizer nao, fica do outro lado."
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
        "Where is the bus station?",
        "Onde fica a estacao de onibus?",
        "Pergunta de lugar"
      ],
      [
        "Go straight and turn left.",
        "Siga em frente e vire a esquerda.",
        "Ordem de direcao"
      ],
      [
        "It is on the right.",
        "Fica na direita.",
        "Resposta de local"
      ],
      [
        "Do not take the taxi.",
        "Nao pegue o taxi.",
        "Negacao de conselho"
      ],
      [
        "How do I get to the airport?",
        "Como eu chego ao aeroporto?",
        "Pergunta de caminho"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "Excuse me, where is the train station? Please turn left and continue for two blocks.",
      "pt": "Com licenca, onde fica a estacao de trem? Vire a esquerda e continue por dois blocos."
    },
    {
      "en": "I need to go to the bus stop. Is it near the supermarket or far from here?",
      "pt": "Preciso ir ao ponto de onibus. Fica perto do supermercado ou longe daqui?"
    },
    {
      "en": "My flight is late. Where can I find the new gate information?",
      "pt": "Meu voo esta atrasado. Onde posso encontrar a nova informacao do portao?"
    },
    {
      "en": "The hotel is not far from here. You can walk straight and turn right at the traffic light.",
      "pt": "O hotel nao fica longe daqui. Voce pode caminhar reto e virar a direita no semforo."
    },
    {
      "en": "Open the map application on your phone. Tap the destination and follow the blue route.",
      "pt": "Abra o aplicativo de mapa no seu celular. Toque no destino e siga a rota azul."
    },
    {
      "en": "The bus leaves at seven in the morning. It arrives at the airport in forty minutes.",
      "pt": "O onibus sai as sete da manha. Ele chega ao aeroporto em quarenta minutos."
    },
    {
      "en": "Do not take the wrong subway line. Get off at the second station and change to the red line.",
      "pt": "Nao pegue a linha de metro errada. Desca na segunda estacao e mude para a linha vermelha."
    },
    {
      "en": "Please drive me to the central market. Stop when you see the blue building on the left.",
      "pt": "Por favor, me leve ao mercado central. Pare quando vir o predio azul a esquerda."
    },
    {
      "en": "We are lost in this neighborhood. Can you show us the way to the main square?",
      "pt": "Estamos perdidos neste bairro. Voce pode mostrar o caminho para a praca principal?"
    },
    {
      "en": "The traffic is very heavy today. The train may be a better option for the city center.",
      "pt": "O transito esta muito pesado hoje. O trem pode ser uma melhor opcao para o centro da cidade."
    },
    {
      "en": "I cannot find my passport at the airport. I need help at the information desk now.",
      "pt": "Nao consigo encontrar meu passaporte no aeroporto. Preciso de ajuda no balcao de informacoes agora."
    },
    {
      "en": "Please show your ticket and passport at the check-in desk. The agent will give you a boarding pass.",
      "pt": "Mostre seu bilhete e passaporte no balcao de check in. O atendente vai dar a voce um cartao de embarque."
    },
    {
      "en": "The plane is ready to leave the gate. Please go to the boarding area and wait for your number.",
      "pt": "O aviao esta pronto para deixar o portao. Siga para a area de embarque e espere pelo seu numero."
    },
    {
      "en": "Our flight arrives at nine at night. We can take a taxi or a shuttle bus to the hotel.",
      "pt": "Nosso voo chega as nove da noite. Podemos pegar um taxi ou um onibus shuttle para o hotel."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "I am late for the meeting. Please take the elevator to the third floor.",
      "pt": "Estou atrasado para a reuniao. Por favor, pegue o elevador ate o terceiro andar."
    },
    {
      "contexto": "viagem",
      "en": "The train from Sao Paulo arrives in two hours. We should buy tickets now.",
      "pt": "O trem de Sao Paulo chega em duas horas. Devemos comprar os bilhetes agora."
    },
    {
      "contexto": "WhatsApp",
      "en": "Can you send me the address on WhatsApp? I need to share my location with you.",
      "pt": "Voce pode me mandar o endereco no WhatsApp? Preciso compartilhar minha localizacao com voce."
    },
    {
      "contexto": "reuniao",
      "en": "The meeting starts at ten in the conference room. Please bring your notes and the project file.",
      "pt": "A reuniao comeca as dez na sala de conferencia. Traga suas anotacoes e o arquivo do projeto."
    },
    {
      "contexto": "compras",
      "en": "I want to return this jacket. Where is the customer service desk?",
      "pt": "Quero devolver esta jaqueta. Onde fica o setor de atendimento ao cliente?"
    },
    {
      "contexto": "saude",
      "en": "I have a headache and a fever. Do I need to wait in the emergency room?",
      "pt": "Tenho dor de cabeca e febre. Preciso esperar na sala de emergencia?"
    },
    {
      "contexto": "estudo",
      "en": "The library is on the second floor of the university. Please show your student card at the entrance.",
      "pt": "A biblioteca fica no segundo andar da universidade. Mostre sua carteira de estudante na entrada."
    }
  ],
  "vocabulario": [
    {
      "en": "left",
      "pt": "esquerda",
      "exemplo": "Turn left at the bank. The pharmacy is on the left side.",
      "exemplo_pt": "Vire a esquerda no banco. A farmacia fica no lado esquerdo."
    },
    {
      "en": "right",
      "pt": "direita",
      "exemplo": "Turn right after the traffic light. The hotel is on the right side.",
      "exemplo_pt": "Vire a direita depois do semforo. O hotel fica no lado direito."
    },
    {
      "en": "straight",
      "pt": "reto",
      "exemplo": "Go straight for two blocks. Do not turn left or right.",
      "exemplo_pt": "Siga reto por dois blocos. Nao vire a esquerda nem a direita."
    },
    {
      "en": "block",
      "pt": "quarteirao",
      "exemplo": "Walk one block and turn right. The bus stop is near that block.",
      "exemplo_pt": "Caminhe um quarteirao e vire a direita. O ponto de onibus fica perto desse quarteirao."
    },
    {
      "en": "station",
      "pt": "estacao",
      "exemplo": "The train station is large and clean. Buy your ticket inside the station.",
      "exemplo_pt": "A estacao de trem e grande e limpa. Compre seu bilhete dentro da estacao."
    },
    {
      "en": "airport",
      "pt": "aeroporto",
      "exemplo": "The airport is open all day. Check your flight before going to the airport.",
      "exemplo_pt": "O aeroporto fica aberto o dia todo. Verifique seu voo antes de ir ao aeroporto."
    },
    {
      "en": "ticket",
      "pt": "bilhete",
      "exemplo": "You need a ticket for the bus. The ticket costs two dollars.",
      "exemplo_pt": "Voce precisa de um bilhete para o onibus. O bilhete custa dois dolares."
    },
    {
      "en": "passport",
      "pt": "passaporte",
      "exemplo": "Keep your passport in a safe place. Do not forget your passport at the hotel.",
      "exemplo_pt": "Guarde seu passaporte em um lugar seguro. Nao esqueca seu passaporte no hotel."
    },
    {
      "en": "map",
      "pt": "mapa",
      "exemplo": "Use a map to find the route. The map shows the main streets here.",
      "exemplo_pt": "Use um mapa para encontrar o caminho. O mapa mostra as ruas principais aqui."
    },
    {
      "en": "gate",
      "pt": "portao",
      "exemplo": "Go to gate twelve for your flight. The gate is closed now.",
      "exemplo_pt": "Siga para o portao doze para seu voo. O portao esta fechado agora."
    },
    {
      "en": "bus",
      "pt": "onibus",
      "exemplo": "The bus stops at the corner. Wait for the bus on the sidewalk.",
      "exemplo_pt": "O onibus para na esquina. Espere pelo onibus na calcada."
    },
    {
      "en": "information",
      "pt": "informacao",
      "exemplo": "Ask for information at the desk. The staff will give you good information.",
      "exemplo_pt": "Peca informacao no balcao. Os funcionarios vao dar boa informacao."
    }
  ],
  "erros": [
    {
      "errado": "Can you tell me where is the train station? (Voce pode me dizer onde esta a estacao de trem?)",
      "certo": "Can you tell me where the train station is? (Voce pode me dizer onde a estacao de trem fica?)",
      "porque": "Em perguntas indiretas, o verbo fica depois do sujeito. Assim, use onde a estacao fica, e nao onde fica a estacao."
    },
    {
      "errado": "How do I go in the airport? (Como eu vou no aeroporto?)",
      "certo": "How do I go to the airport? (Como eu vou ao aeroporto?)",
      "porque": "Para movimento, use to com lugares. In mostra dentro de um lugar, e nao direcao."
    },
    {
      "errado": "Where is bus stop? (Onde esta ponto de onibus?)",
      "certo": "Where is the bus stop? (Onde esta o ponto de onibus?)",
      "porque": "Palavras no singular precisam de artigo. Em viagens, use the para um ponto especifico."
    },
    {
      "errado": "Give me directions to the hotel. (Me de direcoes para o hotel.)",
      "certo": "Could you tell me the way to the hotel? (Voce poderia me dizer o caminho para o hotel?)",
      "porque": "Em ingles, pedidos com could soam mais educados. Use could you tell me em vez de ordens diretas."
    },
    {
      "errado": "Turn in left at the traffic light. (Vire na esquerda no semafaro.)",
      "certo": "Turn left at the traffic light. (Vire a esquerda no semafaro.)",
      "porque": "Turn left e turn right nao usam in. Use at para indicar o ponto exato da virada."
    },
    {
      "errado": "Pass the street and continue. (Passe a rua e continue.)",
      "certo": "Cross the street and continue. (Atravesse a rua e continue.)",
      "porque": "Pass mostra passar por algo, e cross mostra atravessar. Em direcoes, use cross com ruas."
    },
    {
      "errado": "There is a pharmacy near here? (Existe uma farmacia perto daqui?)",
      "certo": "Is there a pharmacy near here? (Existe uma farmacia perto daqui?)",
      "porque": "Em perguntas com there, o verbo vem antes de there. Assim, use is there ou are there."
    }
  ],
  "contraste": "A estrutura mais confundida e a pergunta direta com a pergunta educada. Em pergunta direta, use Where is the station, ou Onde esta a estacao. Em pergunta educada, use Can you tell me where the station is, ou Voce pode me dizer onde a estacao fica. A diferenca esta na ordem das palavras depois de tell me.",
  "pronuncia": "Em perguntas educadas, a voz sobe no final e soa mais natural. Em ordens como turn left, o ritmo e rapido e firme. Em station, o s e forte e o t e curto.",
  "resumo": [
    "Pergunte com could you tell me.",
    "Use to para indicar destino.",
    "Diga turn left sem in.",
    "Confira artigo e ordem das palavras."
  ],
  "checklist": [
    "Voce sabe pedir direcoes com could you tell me?",
    "Voce usa to para falar de destino?",
    "Voce coloca o artigo em bus stop?",
    "Voce diz turn left sem in?",
    "Voce faz pergunta com is there corretamente?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000402';

update public.lessons set teach_content = $aula${
  "objetivo": "O aluno vai aprender os principais verbos irregulares no passado. Ele vai narrar eventos passados com frases simples. O aluno vai usar afirmativa, negativa e pergunta no Simple Past.",
  "situacao": "Ontem eu acordei tarde e fui ao mercado. Eu vi uma amiga e falei com ela. Ela me contou que comeu uma pizza e bebeu um suco. Nos ouvimos uma musica nova e voltamos para casa. A cena mostra eventos passados com verbos irregulares.",
  "regra": "No ingles, o Simple Past mostra acoes que ja terminaram. Em portugues, usamos o preterito perfeito, como eu fui, eu vi, eu comi. Verbos regulares no ingles ganham ed, mas verbos irregulares mudam a forma. O verbo go fica went no passado. O verbo see fica saw no passado. O verbo have fica had no passado. No passado, a mesma forma vale para I, you, he, she, it, we e they. Por isso o aluno precisa memorizar a forma irregular.",
  "formula": "Afirmativa: sujeito + verbo no passado + complemento. Negativa: sujeito + did not + verbo no infinitivo + complemento. Pergunta: did + sujeito + verbo no infinitivo + complemento?",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "O aluno escolhe o verbo no presente e pensa se ele e irregular. Depois ele escolhe a forma do passado na memoria. Exemplo: go -> went (ir -> fui)."
    },
    {
      "titulo": "afirmativa",
      "texto": "Na afirmativa, o verbo irregular fica no passado sem auxiliar. Exemplo: I went to school (Eu fui para a escola). Exemplo: She saw a movie (Ela viu um filme)."
    },
    {
      "titulo": "negativa",
      "texto": "Na negativa, use did not e volte o verbo para o infinitivo. Exemplo: I did not go to school (Eu nao fui para a escola). Exemplo: She did not see a movie (Ela nao viu um filme)."
    },
    {
      "titulo": "pergunta",
      "texto": "Na pergunta, comece com did e use o verbo no infinitivo. Exemplo: Did you go to school - Voce foi para a escola. Exemplo: Did she see a movie - Ela viu um filme."
    },
    {
      "titulo": "resposta curta",
      "texto": "Para responder sim, use Yes, I did ou Yes, she did. Para responder nao, use No, I did not ou No, she did not. Exemplo: Did you go, Yes, I did (Voce foi, Sim, eu fui)."
    }
  ],
  "tabela": {
    "colunas": [
      "verbo no presente",
      "passado irregular",
      "exemplo em ingles",
      "traducao"
    ],
    "linhas": [
      [
        "go",
        "went",
        "I go -> I went",
        "Eu vou -> Eu fui"
      ],
      [
        "see",
        "saw",
        "She sees -> She saw",
        "Ela ve -> Ela viu"
      ],
      [
        "come",
        "came",
        "He comes -> He came",
        "Ele vem -> Ele veio"
      ],
      [
        "eat",
        "ate",
        "We eat -> We ate",
        "Nos comemos -> Nos comemos ontem"
      ],
      [
        "have",
        "had",
        "They have -> They had",
        "Eles tem -> Eles tinham"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I went to school yesterday.",
      "pt": "Eu fui para a escola ontem. Go e um verbo irregular. No passado simples, go vira went. Use went para um evento terminado."
    },
    {
      "en": "She saw a friend at the mall.",
      "pt": "Ela viu um amigo no shopping. See e um verbo irregular. No passado simples, see vira saw. Use saw para falar de algo que voce viu."
    },
    {
      "en": "We took a bus to the airport.",
      "pt": "Nos pegamos um onibus para o aeroporto. Take e um verbo irregular. No passado simples, take vira took. Use took para falar de transporte no passado."
    },
    {
      "en": "He bought a new phone last month.",
      "pt": "Ele comprou um celular novo no mes passado. Buy e um verbo irregular. No passado simples, buy vira bought. Use bought para falar de compras passadas."
    },
    {
      "en": "They made a delicious cake for the party.",
      "pt": "Eles fizeram um bolo delicioso para a festa. Make e um verbo irregular. No passado simples, make vira made. Use made para falar de algo que foi feito."
    },
    {
      "en": "I had a cold last week.",
      "pt": "Eu tive um resfriado na semana passada. Have e um verbo irregular. No passado simples, have vira had. Use had para falar de algo que voce teve."
    },
    {
      "en": "She did not do her homework on time.",
      "pt": "Ela nao fez a tarefa de casa no horario. Do e um verbo irregular. No passado simples, do vira did. Did not forma a frase negativa."
    },
    {
      "en": "My cousin came to our house on Sunday.",
      "pt": "Meu primo veio a nossa casa no domingo. Come e um verbo irregular. No passado simples, come vira came. Use came para falar de visitas passadas."
    },
    {
      "en": "He got a good grade in the exam.",
      "pt": "Ele tirou uma boa nota na prova. Get e um verbo irregular. No passado simples, get vira got. Use got para falar de resultado ou situacao."
    },
    {
      "en": "She gave me a nice gift.",
      "pt": "Ela me deu um presente bonito. Give e um verbo irregular. No passado simples, give vira gave. Use gave para falar de algo que foi dado."
    },
    {
      "en": "I knew the answer after a few minutes.",
      "pt": "Eu soube a resposta depois de alguns minutos. Know e um verbo irregular. No passado simples, know vira knew. Use knew para falar de conhecimento no passado."
    },
    {
      "en": "We thought about the problem all day.",
      "pt": "Nos pensamos no problema o dia todo. Think e um verbo irregular. No passado simples, think vira thought. Use thought para falar de reflexao no passado."
    },
    {
      "en": "He said hello to everyone in the meeting.",
      "pt": "Ele disse oi para todos na reuniao. Say e um verbo irregular. No passado simples, say vira said. Use said para falar de algo que foi dito."
    },
    {
      "en": "I wrote an email to my boss yesterday.",
      "pt": "Eu escrevi um email para meu chefe ontem. Write e um verbo irregular. No passado simples, write vira wrote. Use wrote para falar de algo que foi escrito."
    }
  ],
  "diaadia": [
    {
      "contexto": "Voce precisa falar com um colega sobre o que fez ontem no trabalho. Use o passado simples para contar eventos terminados.",
      "en": "I sent the report and called the client.",
      "pt": "Eu enviei o relatorio e liguei para o cliente. Send e um verbo irregular. No passado simples, send vira sent. Use sent para falar de algo enviado no passado."
    },
    {
      "contexto": "Voce esta em outro pais e conta sua viagem para um amigo. Fale sobre transporte e fotos no passado.",
      "en": "We flew to Paris and took many photos.",
      "pt": "Nos voamos para Paris e tiramos muitas fotos. Fly e um verbo irregular. No passado simples, fly vira flew. Take e um verbo irregular, e seu passado e took."
    },
    {
      "contexto": "Voce manda uma mensagem para explicar o que aconteceu ontem. Use frases curtas e claras no passado.",
      "en": "I did not see your message until today.",
      "pt": "Eu nao vi sua mensagem ate hoje. See e um verbo irregular. No passado simples, see vira saw. Did not forma a frase negativa."
    },
    {
      "contexto": "Em uma reuniao, voce conta o que a equipe fez na semana passada. Use verbos irregulares para relatar tarefas.",
      "en": "We made a plan and gave new tasks.",
      "pt": "Nos fizemos um plano e demos novas tarefas. Make e um verbo irregular. No passado simples, make vira made. Give e um verbo irregular, e seu passado e gave."
    },
    {
      "contexto": "Voce conta para um amigo o que comprou no shopping. Fale sobre dinheiro e itens no passado.",
      "en": "I bought a shirt and got a good price.",
      "pt": "Eu comprei uma camisa e consegui um bom preco. Buy e um verbo irregular. No passado simples, buy vira bought. Get e um verbo irregular, e seu passado e got."
    },
    {
      "contexto": "Voce diz ao medico o que sentiu ontem. Use o passado simples para descrever sintomas.",
      "en": "I felt sick and slept all day.",
      "pt": "Eu me senti doente e dormi o dia todo. Feel e um verbo irregular. No passado simples, feel vira felt. Sleep e um verbo irregular, e seu passado e slept."
    },
    {
      "contexto": "Voce conta para um professor o que estudou ontem. Use verbos irregulares para falar de tarefas.",
      "en": "I wrote a summary and read two pages.",
      "pt": "Eu escrevi um resumo e li duas paginas. Write e um verbo irregular. No passado simples, write vira wrote. Read e um verbo irregular, e seu passado e read."
    }
  ],
  "vocabulario": [
    {
      "en": "went",
      "pt": "Went e o passado simples de go. Go e um verbo irregular. Use went para falar de movimento ou viagem no passado.",
      "exemplo": "I went to the park after class. Go is irregular. Its past form is went. Use went for finished actions."
    },
    {
      "en": "saw",
      "pt": "Saw e o passado simples de see. See e um verbo irregular. Use saw para falar de algo que voce viu.",
      "exemplo": "She saw a movie last night. See is irregular. Its past form is saw. Use saw for finished actions."
    },
    {
      "en": "took",
      "pt": "Took e o passado simples de take. Take e um verbo irregular. Use took para falar de transporte, fotos ou objetos.",
      "exemplo": "We took a bus to the airport. Take is irregular. Its past form is took. Use took for finished actions."
    },
    {
      "en": "bought",
      "pt": "Bought e o passado simples de buy. Buy e um verbo irregular. Use bought para falar de compras no passado.",
      "exemplo": "He bought a new phone last month. Buy is irregular. Its past form is bought. Use bought for finished actions."
    },
    {
      "en": "made",
      "pt": "Made e o passado simples de make. Make e um verbo irregular. Use made para falar de algo que foi feito.",
      "exemplo": "They made a cake for the party. Make is irregular. Its past form is made. Use made for finished actions."
    },
    {
      "en": "had",
      "pt": "Had e o passado simples de have. Have e um verbo irregular. Use had para falar de posse, doenca ou experiencia.",
      "exemplo": "I had a cold last week. Have is irregular. Its past form is had. Use had for finished states."
    },
    {
      "en": "did",
      "pt": "Did e o passado simples de do. Do e um verbo irregular. Use did para falar de acoes no passado.",
      "exemplo": "She did not do her homework on time. Do is irregular. Its past form is did. Use did not for negative sentences."
    },
    {
      "en": "came",
      "pt": "Came e o passado simples de come. Come e um verbo irregular. Use came para falar de visitas ou chegada.",
      "exemplo": "My cousin came to our house on Sunday. Come is irregular. Its past form is came. Use came for finished visits."
    },
    {
      "en": "got",
      "pt": "Got e o passado simples de get. Get e um verbo irregular. Use got para falar de resultado ou situacao.",
      "exemplo": "He got a good grade in the exam. Get is irregular. Its past form is got. Use got for finished results."
    },
    {
      "en": "gave",
      "pt": "Gave e o passado simples de give. Give e um verbo irregular. Use gave para falar de algo que foi dado.",
      "exemplo": "She gave me a nice gift. Give is irregular. Its past form is gave. Use gave for finished actions."
    },
    {
      "en": "knew",
      "pt": "Knew e o passado simples de know. Know e um verbo irregular. Use knew para falar de conhecimento no passado.",
      "exemplo": "I knew the answer after a few minutes. Know is irregular. Its past form is knew. Use knew for finished knowledge."
    },
    {
      "en": "thought",
      "pt": "Thought e o passado simples de think. Think e um verbo irregular. Use thought para falar de reflexao no passado.",
      "exemplo": "We thought about the problem all day. Think is irregular. Its past form is thought. Use thought for finished actions."
    }
  ],
  "erros": [
    {
      "errado": "I goed to school yesterday. Eu fui para a escola ontem. A frase fica errada.",
      "certo": "I went to school yesterday. Eu fui para a escola ontem. A frase fica certa.",
      "porque": "Some learners add ed to irregular verbs. The past form of go is went."
    },
    {
      "errado": "Did you went to school yesterday? Voce foi para a escola ontem? A pergunta fica errada.",
      "certo": "Did you go to school yesterday? Voce foi para a escola ontem? A pergunta fica certa.",
      "porque": "After did, use the base form go. Do not use the past form went."
    },
    {
      "errado": "I gone to school yesterday. Eu fui para a escola ontem. A frase fica errada.",
      "certo": "I went to school yesterday. Eu fui para a escola ontem. A frase fica certa.",
      "porque": "Gone is a past participle, not simple past. In simple past, use went."
    },
    {
      "errado": "I writ a letter yesterday. Eu escrevi uma carta ontem. A frase fica errada.",
      "certo": "I wrote a letter yesterday. Eu escrevi uma carta ontem. A frase fica certa.",
      "porque": "Write changes to wrote in the past. Do not use writ as a past form."
    },
    {
      "errado": "I cutted my hair yesterday. Eu cortei meu cabelo ontem. A frase fica errada.",
      "certo": "I cut my hair yesterday. Eu cortei meu cabelo ontem. A frase fica certa.",
      "porque": "Some irregular verbs do not change in the past. The past of cut is cut, not cutted."
    },
    {
      "errado": "I not went to school yesterday. Eu nao fui para a escola ontem. A frase fica errada.",
      "certo": "I did not go to school yesterday. Eu nao fui para a escola ontem. A frase fica certa.",
      "porque": "Simple past negatives use did not plus the base form. Do not use not with the past form."
    },
    {
      "errado": "I go to school yesterday. Eu fui para a escola ontem. A frase fica errada.",
      "certo": "I went to school yesterday. Eu fui para a escola ontem. A frase fica certa.",
      "porque": "Yesterday requires a past verb form. The past of go is went, not go."
    }
  ],
  "contraste": "In negative and question forms, use did plus the base form. Nas negativas e perguntas, use did mais a forma base. Do not use the past form after did. Voce pode dizer did you go, not did you went.",
  "pronuncia": "Some irregular past forms change the vowel sound. For example, go and went sound different. Voce pode ouvir a troca no som.",
  "resumo": [
    "Irregular verbs do not add ed. Verbos irregulares nao usam ed.",
    "With did, use the base form. Com did, use a forma base.",
    "Learn pairs like go and went. Aprenda pares como go e went.",
    "Check time words like yesterday. Verifique palavras de tempo como ontem."
  ],
  "checklist": [
    "Did you use the correct irregular past form? Voce usou a forma correta no passado?",
    "Did you avoid adding ed to irregular verbs? Voce evitou usar ed com verbos irregulares?",
    "Did you use did plus base form in questions? Voce usou did mais a forma base nas perguntas?",
    "Did you use did not plus base form in negatives? Voce usou did not mais a forma base nas negativas?",
    "Did you check time words like yesterday? Voce verificou palavras de tempo como ontem?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000304';

update public.lessons set teach_content = $aula${
  "objetivo": "O aluno aprende a falar de acoes concluidas no passado com verbos regulares. Ele entende a forma ed no verbo principal. Ele pratica frases afirmativas, negativas e perguntas simples. Ele usa respostas curtas para confirmar informacoes.",
  "situacao": "Ontem, Maria falou sobre a acao dela no cafe. Ela disse: I worked at a cafe, e eu traduzo Eu trabalhei em um cafe. Then I cleaned the tables, e eu traduzo Depois eu limpei as mesas. She also said: I studied English, e eu traduzo Ela tambem disse Eu estudei ingles.",
  "regra": "O Simple Past fala de acoes concluidas no passado. Em portugues, usamos preterito perfeito para dizer que algo terminou. No ingles, o verbo regular ganha ed no passado. Alguns verbos terminados em e usam d, e verbos terminados em y podem usar ied. I worked means Eu trabalhei, e I studied means Eu estudei. Em frases negativas, usamos did not antes do verbo normal. I did not work means Eu nao trabalhei. Em perguntas, usamos Did no inicio, como Did you work means Voce trabalhou. Respostas curtas usam did ou did not, como Yes, I did.",
  "formula": "Afirmativa: sujeito mais verbo mais ed. Negativa: sujeito mais did not mais verbo base. Pergunta: Did mais sujeito mais verbo base.",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "Escolha a forma da frase. Decida se sera afirmativa, negativa ou pergunta. Pense no verbo regular no passado, como work becomes worked, e eu digo Eu trabalhei."
    },
    {
      "titulo": "Afirmativa",
      "texto": "Na afirmativa, o sujeito vem antes do verbo no passado. Use verbo mais ed quando o verbo regular terminar em ed. Exemplo: I worked yesterday, e eu traduzo Eu trabalhei ontem."
    },
    {
      "titulo": "Negativa",
      "texto": "Na negativa, use did not antes do verbo normal. O verbo principal perde ed e volta para a forma base. Exemplo: I did not work yesterday, e eu traduzo Eu nao trabalhei ontem."
    },
    {
      "titulo": "Pergunta",
      "texto": "Na pergunta, Did vem no inicio da frase. O verbo principal fica na forma base sem ed. Exemplo: Did you work yesterday, e eu traduzo Voce trabalhou ontem."
    },
    {
      "titulo": "Resposta curta",
      "texto": "Respostas curtas usam Yes, I did ou No, I did not. Nao repita o verbo no ed na resposta curta. Exemplo: Did you study yesterday, Yes, I did, e eu traduzo Voce estudou ontem, Sim, eu estudei."
    }
  ],
  "tabela": {
    "colunas": [
      "Forma",
      "Exemplo em ingles",
      "Traducao em portugues"
    ],
    "linhas": [
      [
        "Forma afirmativa. Use verbo mais ed no passado.",
        "I worked at home. I cleaned my room.",
        "Eu trabalhei em casa. Eu limpei meu quarto."
      ],
      [
        "Forma negativa. Use did not antes do verbo base.",
        "I did not work at home. I did not clean my room.",
        "Eu nao trabalhei em casa. Eu nao limpei meu quarto."
      ],
      [
        "Forma de pergunta. Use Did no inicio da frase.",
        "Did you work at home? Did you clean your room?",
        "Voce trabalhou em casa? Voce limpou seu quarto?"
      ],
      [
        "Forma de resposta curta. Use did ou did not.",
        "Yes, I did. No, I did not.",
        "Sim, eu trabalhei. Nao, eu nao trabalhei."
      ],
      [
        "Forma com verbo terminado em y. A letra y muda para i antes de ed. Use studied no passado.",
        "I studied English. I studied grammar.",
        "Eu estudei ingles. Eu estudei gramatica."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I worked yesterday. My boss called me after work.",
      "pt": "Eu trabalhei ontem. Meu chefe me ligou depois do trabalho."
    },
    {
      "en": "Did you watch a movie last night? I watched a funny movie.",
      "pt": "Voce assistiu a um filme ontem a noite? Eu assisti a um filme divertido."
    },
    {
      "en": "They visited a museum last week. We visited a small park too.",
      "pt": "Eles visitaram um museu na semana passada. A gente visitou um parque pequeno tambem."
    },
    {
      "en": "He studied English for two hours. She studied math at night.",
      "pt": "Ele estudou ingles por duas horas. Ela estudou matematica a noite."
    },
    {
      "en": "I cleaned my room on Saturday. My sister cleaned the kitchen too.",
      "pt": "Eu limpei meu quarto no sabado. Minha irma limpou a cozinha tambem."
    },
    {
      "en": "The manager called the client this morning. The assistant answered the phone quickly.",
      "pt": "O gerente ligou para o cliente esta manha. A assistente atendeu o telefone rapidamente."
    },
    {
      "en": "I did not work yesterday. I rested at home all day.",
      "pt": "Eu nao trabalhei ontem. Eu descansei em casa o dia todo."
    },
    {
      "en": "Did they arrive on time? They arrived before the meeting.",
      "pt": "Eles chegaram no horario? Eles chegaram antes da reuniao."
    },
    {
      "en": "She helped her friend with the project. He helped his brother with the homework.",
      "pt": "Ela ajudou a amiga dela no projeto. Ele ajudou o irmao dele com a tarefa."
    },
    {
      "en": "He opened the store at 8 am. She closed the store at 8 pm.",
      "pt": "Ele abriu a loja as 8 da manha. Ela fechou a loja as 8 da noite."
    },
    {
      "en": "We waited for the bus for ten minutes. They waited for a taxi in the rain.",
      "pt": "A gente esperou pelo onibus por dez minutos. Eles esperaram por um taxi na chuva."
    },
    {
      "en": "I cooked dinner after work. My husband cooked breakfast before school.",
      "pt": "Eu cozinhei o jantar depois do trabalho. Meu marido cozinhou o cafe antes da aula."
    },
    {
      "en": "They played football last Sunday. We played volleyball at the beach.",
      "pt": "Eles jogaram futebol no ultimo domingo. A gente jogou volei na praia."
    },
    {
      "en": "I texted my friend after lunch. She texted me back in five minutes.",
      "pt": "Eu mandei mensagem para minha amiga depois do almoco. Ela me respondeu em cinco minutos."
    }
  ],
  "diaadia": [
    {
      "contexto": "No trabalho, o Simple Past mostra acoes concluidas. Verbos regulares recebem ed no passado. Use worked, called, answered, helped para relatar fatos.",
      "en": "I answered the client email after the meeting. My manager helped me with the report.",
      "pt": "Eu respondi ao email do cliente depois da reuniao. Meu gerente me ajudou com o relatorio."
    },
    {
      "contexto": "Na viagem, o Simple Past fala de acoes concluidas. Verbos regulares recebem ed no passado. Use visited, arrived, stopped, packed para contar a viagem.",
      "en": "We visited a famous park last summer. We stopped in a small town on the way.",
      "pt": "A gente visitou um parque famoso no ultimo verao. A gente parou em uma cidade pequena no caminho."
    },
    {
      "contexto": "No WhatsApp, o Simple Past mostra mensagens e chamadas concluidas. Verbos regulares recebem ed no passado. Use texted, called, answered, asked para contar o que aconteceu. Use did not para negar.",
      "en": "I texted my friend after lunch. She answered me in five minutes.",
      "pt": "Eu mandei mensagem para minha amiga depois do almoco. Ela me respondeu em cinco minutos."
    },
    {
      "contexto": "Na reuniao, o Simple Past relata o que aconteceu. Verbos regulares recebem ed no passado. Use discussed, started, finished, agreed para falar de fatos.",
      "en": "The team started the meeting at 10 am. They finished the discussion before noon.",
      "pt": "A equipe comecou a reuniao as 10 da manha. Eles terminaram a discussao antes do meio dia."
    },
    {
      "contexto": "Nas compras, o Simple Past descreve acoes concluidas. Verbos regulares recebem ed no passado. Use shopped, ordered, returned, tried para contar compras.",
      "en": "I ordered new shoes online yesterday. My sister shopped for a jacket last week.",
      "pt": "Eu encomendei sapatos novos pela internet ontem. Minha irma comprou um casaco na semana passada."
    },
    {
      "contexto": "Na saude, o Simple Past fala de cuidados concluidos. Verbos regulares recebem ed no passado. Use rested, walked, called, visited para contar o que fez.",
      "en": "He rested at home and walked for thirty minutes. She called the doctor after the pain.",
      "pt": "Ele descansou em casa e caminhou por trinta minutos. Ela ligou para o medico depois da dor."
    },
    {
      "contexto": "No estudo, o Simple Past mostra acoes concluidas. Verbos regulares recebem ed no passado. Use studied, practiced, reviewed, completed para falar de tarefas. Use did para perguntas.",
      "en": "She studied English and practiced listening every day. He reviewed his notes before the test.",
      "pt": "Ela estudou ingles e praticou a escuta todos os dias. Ele revisou as anotacoes antes da prova."
    }
  ],
  "vocabulario": [
    {
      "en": "worked",
      "pt": "worked significa trabalhou. Este e um verbo regular no Simple Past. Adicione ed ao verbo work.",
      "exemplo": "I worked yesterday. My friend worked too."
    },
    {
      "en": "called",
      "pt": "called significa ligou ou chamou. Este verbo regular termina em ed no passado. Use para acoes no telefone.",
      "exemplo": "My mother called me at night. I called her back later."
    },
    {
      "en": "answered",
      "pt": "answered significa respondeu. Este e um verbo regular no Simple Past. Junte ed ao verbo answer.",
      "exemplo": "I answered the email quickly. She answered the phone too."
    },
    {
      "en": "studied",
      "pt": "studied significa estudou. Verbos terminados em y mudam para ied quando a letra antes e uma consoante. Estude esta regra para verbos regulares.",
      "exemplo": "He studied math last night. She studied English too."
    },
    {
      "en": "watched",
      "pt": "watched significa assistiu ou observou. Este e um verbo regular no Simple Past. Use para filmes ou TV.",
      "exemplo": "We watched a movie at home. They watched the game on TV."
    },
    {
      "en": "visited",
      "pt": "visited significa visitou. Este verbo regular termina em ed no passado. Use para lugares e pessoas.",
      "exemplo": "I visited my aunt last month. My cousin visited me too."
    },
    {
      "en": "cleaned",
      "pt": "cleaned significa limpou. Este e um verbo regular no Simple Past. Junte ed ao verbo clean.",
      "exemplo": "I cleaned my room on Sunday. My brother cleaned the bathroom."
    },
    {
      "en": "helped",
      "pt": "helped significa ajudou. Este verbo regular termina em ed no passado. Use para acoes de apoio.",
      "exemplo": "She helped her friend with homework. He helped his father at work."
    },
    {
      "en": "started",
      "pt": "started significa comecou. Este e um verbo regular no Simple Past. Use para o comeco de uma acao.",
      "exemplo": "The class started at 8 am. The meeting started after lunch."
    },
    {
      "en": "finished",
      "pt": "finished significa terminou. Este verbo regular termina em ed no passado. Use para tarefas concluidas.",
      "exemplo": "I finished my report before noon. She finished the test quickly."
    },
    {
      "en": "arrived",
      "pt": "arrived significa chegou. Este e um verbo regular no Simple Past. Use para lugares e tempos.",
      "exemplo": "He arrived home late yesterday. They arrived early today."
    },
    {
      "en": "waited",
      "pt": "waited significa esperou. Este verbo regular termina em ed no passado. Use waited com for e um tempo.",
      "exemplo": "I waited for the bus for ten minutes. She waited for her friend at the cafe."
    }
  ],
  "erros": [
    {
      "errado": "I play soccer yesterday / Eu joguei futebol ontem",
      "certo": "I played soccer yesterday / Eu joguei futebol ontem",
      "porque": "O verbo regular precisa de ed no Simple Past. A frase fala de uma acao concluida ontem."
    },
    {
      "errado": "I did not studied English / Eu nao estudei ingles",
      "certo": "I did not study English / Eu nao estudei ingles",
      "porque": "O auxiliar did ja marca o passado. O verbo principal deve ficar na forma base."
    },
    {
      "errado": "I stoped my car / Eu parei meu carro",
      "certo": "I stopped my car / Eu parei meu carro",
      "porque": "O verbo stop termina em consoante e som curto. O passado dobrado e stopped."
    },
    {
      "errado": "I studyed my lesson / Eu estudei minha licao",
      "certo": "I studied my lesson / Eu estudei minha licao",
      "porque": "Verbos terminados em y usam ied no passado. O certo e studied sem y no final."
    },
    {
      "errado": "I did studied my lesson / Eu estudei minha licao",
      "certo": "I studied my lesson / Eu estudei minha licao",
      "porque": "O did e usado em perguntas ou negativas. Na afirmativa o verbo regular recebe ed."
    },
    {
      "errado": "I have studied yesterday / Eu estudei ontem",
      "certo": "I studied yesterday / Eu estudei ontem",
      "porque": "Yesterday e um tempo concluido e pede Simple Past. Present Perfect nao usa tempo definido no passado."
    },
    {
      "errado": "I was play soccer / Eu joguei futebol",
      "certo": "I played soccer / Eu joguei futebol",
      "porque": "Was marca passado continuo ou estado. A acao concluida usa verbo regular com ed."
    }
  ],
  "contraste": "O Simple Past mostra uma acao concluida em um tempo definido. O Present Perfect mostra uma acao com ligacao com o presente. Use I studied yesterday para falar de ontem. Use I have studied this year para falar de um periodo aberto.",
  "pronuncia": "A terminacao ed pode soar como t depois de som surdo. A terminacao ed pode soar como d depois de som sonoro. A terminacao ed pode soar como id depois de t ou d.",
  "resumo": [
    "Use ed no verbo regular no passado.",
    "Diga quando a acao acabou.",
    "Use did somente para perguntas e negativas.",
    "Pronuncie ed como t, d ou id."
  ],
  "checklist": [
    "Eu sei quando usar Simple Past?",
    "Eu adiciono ed ao verbo regular?",
    "Eu uso did sem ed na negativa?",
    "Eu escrevo stopped e studied corretamente?",
    "Eu pronuncio ed como t, d ou id?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000301';

update public.lessons set teach_content = $aula${
  "objetivo": "Nesta aula voce aprende a falar de planos e intencoes futuras. Voce usa going to para mostrar algo ja decidido. Voce tambem faz perguntas e respostas curtas sobre o futuro. Assim voce conversa sobre compromissos e projetos pessoais.",
  "situacao": "Hoje e segunda feira e Maria esta no cafe com seu amigo. Ela diz: I am going to study tonight. A traducao e: Eu vou estudar hoje a noite. Seu amigo responde: Are you going to study alone? Maria diz: No, I am not going to study alone. Ela vai estudar com a colega.",
  "regra": "Voce usa going to para planos e intencoes ja decididas antes da conversa. Em portugues isso lembra a expressao ir mais o infinitivo. A estrutura em ingles usa o verbo to be e depois going to. O verbo principal fica no infinitivo depois de going to. Essa forma mostra que a pessoa ja pensou e decidiu o que vai fazer. Ela pode ser usada com hoje, amanha, semana que vem ou outros tempos futuros. Compare com a frase em portugues: Eu vou visitar meus avos. Em ingles a frase fica: I am going to visit my grandparents. A diferenca e que o ingles precisa do verbo to be antes de going to. Sem o verbo to be a frase fica errada.",
  "formula": "sujeito + verbo to be + going to + verbo principal no infinitivo",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "Primeiro escolha o sujeito da frase. Depois escolha a forma correta do verbo to be. Essa escolha muda a frase inteira."
    },
    {
      "titulo": "afirmativa",
      "texto": "Monte a frase com sujeito, verbo to be, going to e verbo principal. Exemplo: I am going to work on Friday. A traducao e: Eu vou trabalhar na sexta feira."
    },
    {
      "titulo": "negativa",
      "texto": "Para negar use not depois do verbo to be. Exemplo: She is not going to travel next month. A traducao e: Ela nao vai viajar no proximo mes."
    },
    {
      "titulo": "pergunta",
      "texto": "Para perguntar coloque o verbo to be antes do sujeito. Exemplo: Are they going to meet us tomorrow? A traducao e: Eles vao se encontrar conosco amanha?"
    },
    {
      "titulo": "resposta curta",
      "texto": "Responda com sim ou nao usando o verbo to be. Exemplo: Yes, I am. Exemplo negativo: No, I am not."
    }
  ],
  "tabela": {
    "colunas": [
      "forma",
      "exemplo em ingles",
      "traducao"
    ],
    "linhas": [
      [
        "afirmativa",
        "We are going to watch a movie.",
        "Nos vamos assistir a um filme."
      ],
      [
        "negativa",
        "He is not going to drive today.",
        "Ele nao vai dirigir hoje."
      ],
      [
        "pergunta",
        "Is she going to call you later?",
        "Ela vai ligar para voce mais tarde?"
      ],
      [
        "resposta curta",
        "Yes, I am.",
        "Sim, eu vou."
      ],
      [
        "plano decidido",
        "I am going to cook dinner tonight.",
        "Eu vou cozinhar o jantar hoje a noite."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I am going to visit my family next month. I am going to take the bus early.",
      "pt": "Eu vou visitar minha familia no proximo mes. Eu vou pegar o onibus cedo."
    },
    {
      "en": "She is going to cook dinner tonight. She is going to make a simple salad.",
      "pt": "Ela vai cozinhar o jantar hoje a noite. Ela vai fazer uma salada simples."
    },
    {
      "en": "They are going to play soccer on Saturday. They are going to invite two friends.",
      "pt": "Eles vao jogar futebol no sabado. Eles vao convidar dois amigos."
    },
    {
      "en": "We are going to save money this month. We are going to buy a new phone next week.",
      "pt": "Nos vamos guardar dinheiro este mes. Nos vamos comprar um celular novo na proxima semana."
    },
    {
      "en": "He is going to learn English in the morning. He is going to review new words after breakfast.",
      "pt": "Ele vai aprender ingles de manha. Ele vai revisar palavras novas depois do cafe da manha."
    },
    {
      "en": "I am going to call my doctor tomorrow. I am going to ask about my health.",
      "pt": "Eu vou ligar para meu medico amanha. Eu vou perguntar sobre minha saude."
    },
    {
      "en": "My sister is going to travel to Brazil in June. She is going to take photos at the beach.",
      "pt": "Minha irma vai viajar para o Brasil em junho. Ela vai tirar fotos na praia."
    },
    {
      "en": "The students are going to write a short text today. They are going to use going to for plans.",
      "pt": "Os estudantes vao escrever um texto curto hoje. Eles vao usar going to para planos."
    },
    {
      "en": "I am going to work from home on Friday. I am going to join the meeting online.",
      "pt": "Eu vou trabalhar de casa na sexta. Eu vou entrar na reuniao online."
    },
    {
      "en": "We are going to go shopping after lunch. We are going to look for a gift for my mother.",
      "pt": "Nos vamos ir as compras depois do almoco. Nos vamos procurar um presente para minha mae."
    },
    {
      "en": "He is going to start running in the park. He is going to drink more water every day.",
      "pt": "Ele vai comecar a correr no parque. Ele vai beber mais agua todos os dias."
    },
    {
      "en": "They are going to fix the computer this evening. They are going to test the software again.",
      "pt": "Eles vao consertar o computador esta noite. Eles vao testar o software de novo."
    },
    {
      "en": "I am going to read one page before bed. I am going to keep my notes in a notebook.",
      "pt": "Eu vou ler uma pagina antes de dormir. Eu vou guardar minhas anotacoes em um caderno."
    },
    {
      "en": "She is going to apply for a new job next week. She is going to update her resume today.",
      "pt": "Ela vai se candidatar a um novo emprego na proxima semana. Ela vai atualizar seu curriculo hoje."
    }
  ],
  "diaadia": [
    {
      "contexto": "No trabalho. Um colega faz uma pergunta.",
      "en": "I am going to finish the report today. I am going to send it before five in the afternoon.",
      "pt": "Eu vou terminar o relatorio hoje. Eu vou enviar antes das cinco da tarde."
    },
    {
      "contexto": "Na viagem. Eu falo com meu amigo.",
      "en": "We are going to arrive at the airport at six. We are going to take a taxi to the hotel.",
      "pt": "Nos vamos chegar ao aeroporto as seis. Nos vamos pegar um taxi para o hotel."
    },
    {
      "contexto": "No WhatsApp. Eu respondo uma mensagem.",
      "en": "I am going to call you later. I am going to send a photo when I arrive.",
      "pt": "Eu vou ligar para voce mais tarde. Eu vou mandar uma foto quando eu chegar."
    },
    {
      "contexto": "Na reuniao. A gerente fala sobre o projeto.",
      "en": "We are going to present the new plan on Monday. We are going to ask for feedback at the end.",
      "pt": "Nos vamos apresentar o novo plano na segunda. Nos vamos pedir feedback no final."
    },
    {
      "contexto": "Nas compras. Eu falo no caixa.",
      "en": "I am going to pay with my card. I am going to return the shirt tomorrow.",
      "pt": "Eu vou pagar com meu cartao. Eu vou devolver a camisa amanha."
    },
    {
      "contexto": "Na saude. Eu falo com o medico.",
      "en": "I am going to take the medicine twice a day. I am going to rest more this week.",
      "pt": "Eu vou tomar o remedio duas vezes ao dia. Eu vou descansar mais esta semana."
    },
    {
      "contexto": "No estudo. Eu falo com meu professor.",
      "en": "I am going to practice listening every day. I am going to write five new sentences tonight.",
      "pt": "Eu vou praticar listening todos os dias. Eu vou escrever cinco frases novas hoje a noite."
    }
  ],
  "vocabulario": [
    {
      "en": "going to",
      "pt": "ir fazer",
      "exemplo": "I am going to travel soon. It is going to be fun."
    },
    {
      "en": "plan",
      "pt": "plano",
      "exemplo": "We have a plan for the weekend. We are going to visit the museum."
    },
    {
      "en": "intention",
      "pt": "intencao",
      "exemplo": "Her intention is to study more. She is going to use English every day."
    },
    {
      "en": "decide",
      "pt": "decidir",
      "exemplo": "I decide to wake up early. I am going to run before work."
    },
    {
      "en": "future",
      "pt": "futuro",
      "exemplo": "The future can be bright. I am going to learn new skills."
    },
    {
      "en": "tonight",
      "pt": "hoje a noite",
      "exemplo": "I am going to rest tonight. I am going to sleep early."
    },
    {
      "en": "tomorrow",
      "pt": "amanha",
      "exemplo": "She is going to work tomorrow. She is going to meet her boss at nine."
    },
    {
      "en": "next week",
      "pt": "proxima semana",
      "exemplo": "We are going to start a course next week. We are going to buy books online."
    },
    {
      "en": "meeting",
      "pt": "reuniao",
      "exemplo": "The meeting is important. I am going to prepare my notes."
    },
    {
      "en": "trip",
      "pt": "viagem",
      "exemplo": "The trip is short. We are going to drive to the coast."
    },
    {
      "en": "study",
      "pt": "estudar",
      "exemplo": "I need to study daily. I am going to review my mistakes."
    },
    {
      "en": "health",
      "pt": "saude",
      "exemplo": "My health is important. I am going to drink water and walk more."
    }
  ],
  "erros": [
    {
      "errado": "I going to study tomorrow. Eu vou estudar amanha.",
      "certo": "I am going to study tomorrow. Eu vou estudar amanha.",
      "porque": "Em ingles, going to precisa do verbo to be antes dele. O verbo to be muda conforme o sujeito."
    },
    {
      "errado": "He going to travel next week. Ele vai viajar na proxima semana.",
      "certo": "He is going to travel next week. Ele vai viajar na proxima semana.",
      "porque": "O sujeito he pede is, nao are ou am. Usar o verbo to be correto deixa a frase clara."
    },
    {
      "errado": "We are going to to visit our friends. A gente vai visitar nossos amigos.",
      "certo": "We are going to visit our friends. A gente vai visitar nossos amigos.",
      "porque": "Going to ja traz o to antes do verbo principal. O verbo depois usa a forma base sem outro to."
    },
    {
      "errado": "I am going to will call you later. Eu vou ligar para voce depois.",
      "certo": "I am going to call you later. Eu vou ligar para voce depois.",
      "porque": "Going to e will sao duas formas de futuro. Nao se deve colocar will depois de going to."
    },
    {
      "errado": "I do not going to play tonight. Eu nao vou jogar hoje a noite.",
      "certo": "I am not going to play tonight. Eu nao vou jogar hoje a noite.",
      "porque": "A negacao com going to usa not depois do verbo to be. Do not e usado com o presente simples, nao com going to."
    },
    {
      "errado": "Do you going to work this weekend? Voce vai trabalhar neste fim de semana?",
      "certo": "Are you going to work this weekend? Voce vai trabalhar neste fim de semana?",
      "porque": "A pergunta com going to inverte o verbo to be e o sujeito. Do you aparece com verbos normais, nao com going to."
    },
    {
      "errado": "I gonna buy a new phone. Eu vou comprar um celular novo.",
      "certo": "I am going to buy a new phone. Eu vou comprar um celular novo.",
      "porque": "Gonna e uma reducao informal da fala. Em textos e provas, escreva I am going to."
    }
  ],
  "contraste": "Will fala de uma decisao tomada no momento da fala, como I will help you, eu vou te ajudar. Going to fala de um plano ja decidido, como I am going to visit my aunt, eu vou visitar minha tia. Use will para promessas ou ofertas, mas use going to para intencoes e sinais do futuro. Em conversas informais, brasileiros podem confundir os dois, mas a diferenca fica na decisao antes ou no momento.",
  "pronuncia": "Em fala rapida, going to costuma soar como gonna, mas o som ainda soa curto e ligado. A palavra going recebe o acento principal, e to fica fraco e quase sem som de to. A frase tem ritmo de dois blocos, sujeito com going to e depois o verbo principal.",
  "resumo": [
    "Going to fala de planos e intencoes ja decididas.",
    "Use am, is ou are antes de going to.",
    "Depois de going to, use a forma base do verbo.",
    "Para negar, use not depois do verbo to be."
  ],
  "checklist": [
    "Revise sua frase. Eu usei am, is ou are antes de going to?",
    "Leia o verbo depois de going to. Eu usei a forma base sem outro to?",
    "Veja a negacao. Eu coloquei not depois do verbo to be?",
    "Veja a pergunta. Eu inverti o verbo to be com o sujeito?",
    "Pense no plano. Eu usei going to para uma intencao ja decidida?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000302';

update public.lessons set teach_content = $aula${
  "objetivo": "O aluno vai distinguir planos com going to de decisoes espontaneas com will. O aluno vai reconhecer previsoes com will e com going to. O aluno vai usar as duas formas em frases simples. O aluno vai escolher a forma correta em situacoes do dia a dia.",
  "situacao": "Imagine que voce esta em casa e o telefone toca. Voce diz que vai atender agora mesmo. Depois voce lembra que vai estudar na noite. Seu irmao entra no quarto e diz que vai comprar agua. Voce percebe que alguns planos ja existiam. As decisoes novas aparecem no momento.",
  "regra": "Will e going to aparecem em portugues como futuro, mas usam situacoes diferentes. Going to mostra um plano que voce ja decidiu antes. Will mostra uma decisao espontanea feita no momento. Em portugues, voce pode dizer vou atender ou vou estudar. Em ingles, use I am going to study para plano. Use I will help you para decisao rapida. Will tambem serve para previsoes sem prova forte. Going to tambem serve para previsoes com evidencia visivel. A diferenca principal esta na decisao antes ou no momento. Voce escolhe going to para plano e will para espontaneidade.",
  "formula": "A estrutura do will usa will mais o verbo principal. A estrutura do going to usa am, is ou are mais going to mais o verbo principal. Em perguntas, o auxiliar will ou o verbo am, is, are vem antes do sujeito. Em negativas, use not depois do auxiliar.",
  "passos": [
    {
      "titulo": "Escolher a forma",
      "texto": "Pense se a ideia e um plano antigo. Pense se a ideia e uma decisao nova. Escolha going to para plano e will para espontaneidade."
    },
    {
      "titulo": "Afirmativa",
      "texto": "Monte a frase com sujeito mais will mais verbo. Monte a frase com sujeito mais am, is ou are mais going to mais verbo. Use I will call you e I am going to call you."
    },
    {
      "titulo": "Negativa",
      "texto": "Adicione not depois de will na forma negativa. Adicione not depois de am, is ou are na forma negativa. Use She will not come e He is not going to come."
    },
    {
      "titulo": "Pergunta",
      "texto": "Coloque will antes do sujeito para fazer pergunta. Coloque am, is ou are antes do sujeito para fazer pergunta. Use Will you help me e Are you going to come."
    },
    {
      "titulo": "Resposta curta",
      "texto": "Responda com yes ou no mais o auxiliar. Use Yes, I will e No, I will not para will. Use Yes, I am e No, I am not para going to."
    }
  ],
  "tabela": {
    "colunas": [
      "Situacao",
      "Will",
      "Going to",
      "Exemplo em ingles",
      "Traducao"
    ],
    "linhas": [
      [
        "Plano",
        "Will nao e a melhor forma para plano.",
        "Going to e a forma correta para plano.",
        "I am going to visit my mother.",
        "Eu vou visitar minha mae."
      ],
      [
        "Decisao nova",
        "Will e a melhor forma para decisao nova.",
        "Going to nao e a melhor forma para decisao nova.",
        "I will open the window.",
        "Eu vou abrir a janela."
      ],
      [
        "Previsao com evidencia",
        "Will nao mostra a evidencia.",
        "Going to mostra a evidencia visivel.",
        "Look at the clouds. It is going to rain.",
        "Olhe as nuvens. Vai chover."
      ],
      [
        "Previsao geral",
        "Will e comum para previsao geral.",
        "Going to pode ser menos comum.",
        "People will live longer in the future.",
        "As pessoas vao viver mais no futuro."
      ],
      [
        "Oferta ou promessa",
        "Will e comum para oferta rapida.",
        "Going to nao e comum para oferta.",
        "I will help you with the box.",
        "Eu vou ajudar voce com a caixa."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "I am going to visit my family next month. I already bought the tickets.",
      "pt": "Eu vou visitar minha familia no proximo mes. Eu ja comprei as passagens."
    },
    {
      "en": "The phone is ringing. I will answer it now.",
      "pt": "O telefone esta tocando. Eu vou atender agora."
    },
    {
      "en": "Look at those dark clouds. It is going to rain soon.",
      "pt": "Olhe essas nuvens escuras. Vai chover logo."
    },
    {
      "en": "I think people will work from home more. This will be common in the future.",
      "pt": "Eu acho que as pessoas vao trabalhar mais de casa. Isso sera comum no futuro."
    },
    {
      "en": "We are going to open a small store. We already found a place.",
      "pt": "A gente vai abrir uma pequena loja. A gente ja encontrou um lugar."
    },
    {
      "en": "That box looks heavy. I will help you carry it.",
      "pt": "Aquela caixa parece pesada. Eu vou ajudar voce a levar."
    },
    {
      "en": "I will not be late again. I am going to leave earlier tomorrow.",
      "pt": "Eu nao vou me atrasar de novo. Eu vou sair mais cedo amanha."
    },
    {
      "en": "She is going to have an appointment at 3 pm. She made it yesterday.",
      "pt": "Ela vai ter uma consulta as 3 da tarde. Ela marcou ontem."
    },
    {
      "en": "We do not have milk. I will buy some now.",
      "pt": "A gente nao tem leite. Eu vou comprar um pouco agora."
    },
    {
      "en": "My brother is coughing. He is going to get sick.",
      "pt": "Meu irmao esta tossindo. Ele vai ficar doente."
    },
    {
      "en": "The doorbell is ringing. I will open the door.",
      "pt": "A campainha esta tocando. Eu vou abrir a porta."
    },
    {
      "en": "One day, robots will do many jobs. They will make life easier.",
      "pt": "Um dia, os robos vao fazer muitos trabalhos. Eles vao tornar a vida mais facil."
    },
    {
      "en": "They are going to study for the test tonight. They already printed the notes.",
      "pt": "Eles vao estudar para o teste esta noite. Eles ja imprimiram as notas."
    },
    {
      "en": "I think it will be sunny tomorrow. I am going to go to the beach.",
      "pt": "Eu acho que amanha vai fazer sol. Eu vou para a praia."
    }
  ],
  "diaadia": [
    {
      "contexto": "Trabalho: use will para decisoes espontaneas. Seu chefe pede um documento agora. Voce decide naquele momento.",
      "en": "I will send the document now. I am going to check the numbers first.",
      "pt": "Eu vou enviar o documento agora. Eu vou conferir os numeros primeiro."
    },
    {
      "contexto": "Viagem: use going to para planos ja decididos. Voce ja comprou passagem e hotel. Voce fala sobre o plano antes da viagem.",
      "en": "I am going to fly to Paris in June. I will probably take a taxi from the airport.",
      "pt": "Eu vou voar para Paris em junho. Eu provavelmente vou pegar um taxi do aeroporto."
    },
    {
      "contexto": "WhatsApp: use will para respostas rapidas. Um amigo pergunta se voce pode sair hoje. Voce responde rapido e depois planeja o horario.",
      "en": "I will go out tonight. I am going to check the time with my brother.",
      "pt": "Eu vou sair hoje a noite. Eu vou conferir o horario com meu irmao."
    },
    {
      "contexto": "Reuniao: use will para decisoes no momento. Durante a reuniao, voce percebe um erro no prazo. Voce decide mudar algo agora.",
      "en": "I will ask the team to change the deadline. We are going to review the budget tomorrow.",
      "pt": "Eu vou pedir a equipe para mudar o prazo. A gente vai revisar o orcamento amanha."
    },
    {
      "contexto": "Compras: use will para decisoes e going to para planos. Voce ve um desconto na loja e decide comprar agora. Voce ja planejou usar seu cartao.",
      "en": "I will buy this shirt now. I am going to use my card.",
      "pt": "Eu vou comprar esta camisa agora. Eu vou usar meu cartao."
    },
    {
      "contexto": "Saude: use going to para planos e previsoes com evidencia. Voce esta tossindo faz dias. A tosse pode piorar.",
      "en": "I am going to see a doctor tomorrow. I will drink more water today.",
      "pt": "Eu vou ver um medico amanha. Eu vou beber mais agua hoje."
    },
    {
      "contexto": "Estudo: use going to para planos e will para decisoes. Sua prova sera amanha. Voce decide estudar com amigos hoje.",
      "en": "I am going to study with my friends tonight. I will ask the teacher if I do not understand.",
      "pt": "Eu vou estudar com meus amigos esta noite. Eu vou perguntar ao professor se eu nao entendo."
    }
  ],
  "vocabulario": [
    {
      "en": "plan",
      "pt": "plano",
      "exemplo": "I am going to make a plan for the trip. The plan is simple."
    },
    {
      "en": "decision",
      "pt": "decisao",
      "exemplo": "I will make a decision now. It is a quick decision."
    },
    {
      "en": "prediction",
      "pt": "previsao",
      "exemplo": "My prediction is that it will rain tomorrow. The sky looks dark."
    },
    {
      "en": "evidence",
      "pt": "evidencia",
      "exemplo": "Look at the evidence. It is going to rain."
    },
    {
      "en": "spontaneous",
      "pt": "espontanea",
      "exemplo": "This is a spontaneous decision. I will call her now."
    },
    {
      "en": "intention",
      "pt": "intencao",
      "exemplo": "I am going to study English. This is my intention."
    },
    {
      "en": "ticket",
      "pt": "passagem",
      "exemplo": "I am going to buy a ticket today. I will leave next week."
    },
    {
      "en": "appointment",
      "pt": "consulta",
      "exemplo": "She is going to have an appointment at 3 pm. She will not miss it."
    },
    {
      "en": "meeting",
      "pt": "reuniao",
      "exemplo": "We are going to have a meeting tomorrow. I will send the agenda."
    },
    {
      "en": "report",
      "pt": "relatorio",
      "exemplo": "I will write the report now. It is going to be short."
    },
    {
      "en": "weather",
      "pt": "tempo",
      "exemplo": "The weather is going to change. I will bring an umbrella."
    },
    {
      "en": "future",
      "pt": "futuro",
      "exemplo": "I think the future will be different. People are going to use more technology."
    }
  ],
  "erros": [
    {
      "errado": "I will meet my friends at 7 pm tomorrow. (Eu vou encontrar meus amigos as 7 da noite amanha.)",
      "certo": "I am going to meet my friends at 7 pm tomorrow. (Eu vou encontrar meus amigos as 7 da noite amanha.)",
      "porque": "Use going to quando o plano ja existia antes de falar. Will soa como uma decisao feita agora, entao fica menos claro para um encontro marcado. A frase certa mostra um plano combinado antes. Pense em going to como um futuro ja decidido."
    },
    {
      "errado": "I going to call you later. (Eu vou ligar para voce mais tarde.)",
      "certo": "I am going to call you later. (Eu vou ligar para voce mais tarde.)",
      "porque": "Going to precisa de uma forma de be depois do sujeito. Aqui o sujeito e I, entao use am. Sem am, a estrutura fica incompleta. Lembre que be muda com o sujeito: am, is, are."
    },
    {
      "errado": "Look at those clouds. It will rain. (Olhe essas nuvens. Vai chover.)",
      "certo": "Look at those clouds. It is going to rain. (Olhe essas nuvens. Vai chover.)",
      "porque": "Use going to para previsoes com evidencia que voce ve agora. As nuvens sao um sinal claro, entao going to e mais natural. Will e melhor para opinioes ou fatos futuros. A evidencia no presente ajuda a escolher going to."
    },
    {
      "errado": "The phone is ringing. I am going to answer it. (O telefone esta tocando. Eu vou atender.)",
      "certo": "The phone is ringing. I will answer it. (O telefone esta tocando. Eu vou atender.)",
      "porque": "Use will para uma decisao feita no momento de falar. Going to soa como algo ja planejado antes. O telefone toca agora, entao a decisao e espontanea. Will mostra que a resposta nasceu na hora."
    },
    {
      "errado": "She will to travel next year. (Ela vai viajar no ano que vem.)",
      "certo": "She will travel next year. (Ela vai viajar no ano que vem.)",
      "porque": "Will e seguido pelo verbo base sem to. A palavra to pertence a going to ou a outros infinitivos. Remova to depois de will para a frase ficar correta. Compare She will travel com She wants to travel."
    },
    {
      "errado": "He is going to goes to school every day. (Ele vai ir para a escola todo dia.)",
      "certo": "He is going to go to school every day. (Ele vai ir para a escola todo dia.)",
      "porque": "Depois de going to, use o verbo base, nao o verbo com s. O presente ja esta em is, entao o proximo verbo fica simples. Esse erro vem dos habitos de conjugacao em portugues. Pense em going to como uma ponte para o verbo simples."
    },
    {
      "errado": "I think it is going to be a great party. (Eu acho que vai ser uma festa otima.)",
      "certo": "I think it will be a great party. (Eu acho que vai ser uma festa otima.)",
      "porque": "Use will para previsoes baseadas em opiniao ou sentimento. Going to e mais forte quando ha evidencia no presente. A frase I think marca uma previsao pessoal, entao will fica melhor. Pense em will como uma aposta pessoal."
    }
  ],
  "contraste": "Use going to para planos feitos antes de falar, como uma viagem na sexta. Use will para decisoes feitas agora, como ajudar alguem neste momento. Use present continuous para arranjos fixos com horario e local, como encontrar as 7 da noite. Se voce ve evidencia agora, use going to para a previsao.",
  "pronuncia": "Na fala rapida, going to soa como GONNA, com estresse no primeiro som. Will e curto e fraco, entao se liga ao verbo seguinte. Nao use WILL forte, a menos que queira destacar uma decisao ou promessa.",
  "resumo": [
    "Use going to para planos e evidencia.",
    "Use will para decisoes agora e opinioes.",
    "Mantenha am, is ou are antes de going to.",
    "Depois de will, use o verbo base sem to."
  ],
  "checklist": [
    "Eu escolho going to quando o plano ja existia antes de falar?",
    "Eu escolho will quando a decisao nasce agora?",
    "Eu lembro de usar am, is ou are antes de going to?",
    "Eu sei tirar to depois de will?",
    "Eu uso going to quando vejo evidencia no presente?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000305';

commit;
