begin;

update public.lessons set teach_content = $aula${
  "objetivo": "This lesson helps you pack many actions into noun forms. You will make texts denser while showing who acts. You will compare verb style with noun style and choose the right cost.",
  "situacao": "A company sends an email after a meeting. The manager writes that the team reviewed the data and proposed a new budget. The client reads it and asks who made the decision. You can make the message shorter by using noun forms. Example: The team made a review of the data and a proposal for a new budget. Traducao: A equipe fez uma revisao dos dados e uma proposta para um novo orcamento.",
  "regra": "Nominalisation means turning a verb or adjective into a noun. In English, you often add suffixes like ment, tion, ance, or ity. In Portuguese, you do the same with mento, cao, ancia, or idade. A verb sentence names the action clearly, but a noun sentence packs the action into a concept. This increases density because one noun can replace a whole clause. It can hide agency, so you must keep the actor visible with of or by phrases. For example, the review by the team is dense and still shows the actor. Compare it with the verb sentence The team reviewed the data, which is clear but less packed. Use noun forms in formal writing, reports, and academic texts. Do not use them everywhere, because too many nouns make writing heavy.",
  "formula": "Formula: [Actor] [verb] [object] becomes [Noun form of action] [of/by] [Actor] [object].",
  "passos": [
    {
      "titulo": "Choose the form",
      "texto": "First decide if you need a verb clause or a noun phrase. Use a verb clause when the action and time matter. Use a noun phrase when the concept and actor matter more."
    },
    {
      "titulo": "Affirmative",
      "texto": "Affirmative: The team made a review of the data. Traducao: A equipe fez uma revisao dos dados. This keeps the actor visible with the team."
    },
    {
      "titulo": "Negative",
      "texto": "Negative: The team did not make a proposal for a new budget. Traducao: A equipe nao fez uma proposta para um novo orcamento. This shows that the noun form still works with do not."
    },
    {
      "titulo": "Question",
      "texto": "Question: Did the team make a decision after the meeting? Traducao: A equipe fez uma decisao depois da reuniao? This asks for the noun form as the focus."
    },
    {
      "titulo": "Short answer",
      "texto": "Short answer: Yes, the review was complete. Traducao: Sim, a revisao foi completa. This uses a noun form in a concise reply."
    }
  ],
  "tabela": {
    "colunas": [
      "English",
      "Traducao",
      "Note"
    ],
    "linhas": [
      [
        "The team made a review of the data.",
        "A equipe fez uma revisao dos dados.",
        "Noun form packs action."
      ],
      [
        "The decision by the manager was quick.",
        "A decisao do gerente foi rapida.",
        "Agency stays visible with by."
      ],
      [
        "There was no proposal for a new budget.",
        "Nao houve proposta para um novo orcamento.",
        "Negative noun form is dense."
      ],
      [
        "Did the review of the plan happen on time?",
        "A revisao do plano aconteceu no prazo?",
        "Question uses noun focus."
      ],
      [
        "Yes, the completion was confirmed by the team.",
        "Sim, a conclusao foi confirmada pela equipe.",
        "Short answer keeps actor."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "Nominalisation turns a verb into a noun. The firm made a payment instead of the firm paid.",
      "pt": "A nominalizacao transforma um verbo em substantivo. A firma fez um pagamento em vez de a firma pagou."
    },
    {
      "en": "Dense writing can keep the actor clear. The board made a formal rejection of the plan.",
      "pt": "Escrita densa pode manter o agente claro. O grupo fez uma recusa formal do plano."
    },
    {
      "en": "Adjectives can become nouns as well. The new rule caused a sharp drop in cost.",
      "pt": "Adjetivos podem virar substantivos tambem. A nova regra causou uma queda forte no custo."
    },
    {
      "en": "A clause can become a noun phrase. The team delivered the task and the client smiled. The task delivery made the client smile.",
      "pt": "Uma frase pode virar grupo nominal. A equipe entregou a tarefa e o cliente sorriu. A entrega da tarefa fez o cliente sorrir."
    },
    {
      "en": "Nominal phrases pack more data per line. The company issued a new rule notice. The notice caused a strong response among the workers.",
      "pt": "Frases nominais juntam mais dados por linha. A empresa deu um novo aviso de regra. O aviso causou uma resposta forte entre os trabalhadores."
    },
    {
      "en": "Agency can stay visible in dense text. The minister made a quick change in the law.",
      "pt": "A capacidade de agir pode ficar clara em texto denso. O ministro fez uma troca breve na lei."
    },
    {
      "en": "A noun can hide the process but not the source. The police made a careful search and found the suspect.",
      "pt": "Um substantivo pode esconder o processo mas nao a fonte. A guarda fez uma busca cuidadosa e achou o suspeito."
    },
    {
      "en": "Formal reports often use nominalisation to sound compact. The manager made a request for more time.",
      "pt": "Textos formais usam nominalizacao para soar compactos. O gerente fez um pedido de mais tempo."
    },
    {
      "en": "A good nominal phrase can replace two short sentences. The client paid the bill and the account closed. The payment of the bill closed the account.",
      "pt": "Uma boa frase nominal pode substituir duas frases curtas. O cliente pagou a conta e o cadastro fechou. O pagamento da conta fechou o cadastro."
    },
    {
      "en": "Density should not remove the human agent. The nurse made a brief check of the patient.",
      "pt": "A densidade nao deve tirar o agente humano. A enfermeira fez uma breve olhada no paciente."
    },
    {
      "en": "Nominalisation can make a verb feel like an object. The government made a new decision on taxes.",
      "pt": "A nominalizacao pode fazer um verbo parecer um objeto. O governo fez uma nova escolha sobre impostos."
    },
    {
      "en": "Too many nouns can make text heavy. The team made a detailed record of the problem.",
      "pt": "Muitos substantivos podem deixar o texto pesado. A equipe fez um registro detalhado do problema."
    },
    {
      "en": "Agency stays clear when the noun has a doer. The group made a sudden stop of the project.",
      "pt": "A capacidade de agir fica clara quando o substantivo tem um agente. O grupo fez uma parada forte do projeto."
    },
    {
      "en": "A nominal style can sound academic without hiding blame. The director accepted full responsibility for the delay.",
      "pt": "Um estilo nominal pode soar culto sem esconder a culpa. O diretor aceitou a responsabilidade total pelo atraso."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "In work email, a noun can make a request compact. Please send a written proof of the order.",
      "pt": "No email de trabalho, um substantivo pode fazer um pedido compacto. Por favor envie um comprovante escrito do pedido."
    },
    {
      "contexto": "viagem",
      "en": "A travel notice can pack many details into one noun. The company sent a booking confirmation for the flight.",
      "pt": "Um aviso de viagem pode juntar muitos dados em um substantivo. A empresa enviou um comprovante de reserva para o voo."
    },
    {
      "contexto": "WhatsApp",
      "en": "In short messages, a noun phrase can save time while keeping the source clear. Your manager gave a brief yes to the plan.",
      "pt": "Em mensagens curtas, um grupo nominal pode poupar tempo e manter a origem clara. Seu gerente deu um sim breve ao plano."
    },
    {
      "contexto": "reuniao",
      "en": "Meeting notes use dense nouns to record actions. The team made a final choice about the budget.",
      "pt": "As notas do encontro usam substantivos densos para registrar os fatos. A equipe fez uma escolha final sobre o dinheiro."
    },
    {
      "contexto": "compras",
      "en": "A store can turn a process into a noun for a sign. Please wait for delivery of the product.",
      "pt": "Uma loja pode transformar um processo em substantivo em um aviso. Por favor aguarde a entrega do produto."
    },
    {
      "contexto": "saude",
      "en": "A care center can use a dense noun to keep the record clear. The nurse made a brief check of the patient.",
      "pt": "Um local de cuidados pode usar um substantivo denso para deixar o registro claro. A enfermeira fez uma breve olhada no paciente."
    },
    {
      "contexto": "estudo",
      "en": "A student can make notes denser with nouns. The essay included a careful analysis of the data.",
      "pt": "Um aluno pode deixar as notas mais densas com substantivos. O texto fez um exame cuidadoso dos dados."
    }
  ],
  "vocabulario": [
    {
      "en": "nominalisation",
      "pt": "nominalizacao",
      "exemplo": "Nominalisation turns actions into things. A nominalizacao transforma atos em coisas."
    },
    {
      "en": "density",
      "pt": "densidade",
      "exemplo": "Density packs many ideas into a short text. A densidade junta muitas ideias em pouco texto."
    },
    {
      "en": "agency",
      "pt": "capacidade de agir",
      "exemplo": "Agency keeps the agent visible. A capacidade de agir deixa o agente claro."
    },
    {
      "en": "noun phrase",
      "pt": "grupo nominal",
      "exemplo": "A noun phrase can replace a clause. Um grupo nominal pode substituir uma frase."
    },
    {
      "en": "clause",
      "pt": "frase",
      "exemplo": "A clause has a subject and a verb. Uma frase tem um sujeito e um verbo."
    },
    {
      "en": "process",
      "pt": "processo",
      "exemplo": "A process can become a noun in formal writing. Um processo pode virar substantivo em texto formal."
    },
    {
      "en": "actor",
      "pt": "agente",
      "exemplo": "The actor is the one who does the action. O agente e quem faz o ato."
    },
    {
      "en": "compression",
      "pt": "resumo",
      "exemplo": "Compression saves space in a report. O resumo poupa lugar em um texto."
    },
    {
      "en": "compact",
      "pt": "compacto",
      "exemplo": "A compact style uses fewer words. Um estilo compacto usa menos palavras."
    },
    {
      "en": "record",
      "pt": "registro",
      "exemplo": "A record can store a past action. Um registro pode guardar um ato passado."
    },
    {
      "en": "responsibility",
      "pt": "responsabilidade",
      "exemplo": "Responsibility names the person who must answer. A responsabilidade nomeia quem deve responder."
    },
    {
      "en": "formal",
      "pt": "formal",
      "exemplo": "Formal writing often uses dense nouns. A escrita formal usa substantivos densos."
    }
  ],
  "erros": [
    {
      "errado": "The evaluation of the proposal was made by the team. A avaliacao da proposta foi feita pela equipe.",
      "certo": "The team evaluated the proposal. A equipe avaliou a proposta.",
      "porque": "Nominalisation can hide who acts. C2 writers keep agency visible when the agent matters."
    },
    {
      "errado": "Customer satisfaction survey results analysis needs revision. Analise dos resultados da pesquisa de satisfacao do cliente precisa de revisao.",
      "certo": "An analysis of the customer satisfaction survey results needs revision. Uma analise dos resultados da pesquisa de satisfacao do cliente precisa de revisao.",
      "porque": "A long noun string can become hard to parse. Use of prepositions to show relationships between nouns."
    },
    {
      "errado": "The implemention of the plan was fast. A implementacao do plano foi rapida.",
      "certo": "The implementation of the plan was fast. A implementacao do plano foi rapida.",
      "porque": "Some nouns need standard suffixes. Brazilians often transfer verb endings directly into English."
    },
    {
      "errado": "The researches show that informations are useful. As pesquisas mostram que informacoes sao uteis.",
      "certo": "The research shows that information is useful. A pesquisa mostra que a informacao e util.",
      "porque": "Research and information are usually uncountable. Adding an s to these nouns makes the text unidiomatic."
    },
    {
      "errado": "Her contribution for the project was important. A contribuicao dela para o projeto foi importante.",
      "certo": "Her contribution to the project was important. A contribuicao dela ao projeto foi importante.",
      "porque": "Contribution normally takes to, not for. Portuguese para can mislead learners."
    },
    {
      "errado": "The knowledge of history helps students. O conhecimento de historia ajuda os estudantes.",
      "certo": "Knowledge of history helps students. O conhecimento de historia ajuda os estudantes.",
      "porque": "Abstract nouns often do not need the article. Portuguese o conhecimento can create this error."
    },
    {
      "errado": "The need of improving the system is clear. A necessidade de melhorar o sistema esta clara.",
      "certo": "The need to improve the system is clear. A necessidade de melhorar o sistema esta clara.",
      "porque": "Some nominalisations take to plus infinitive, not of plus gerund. Learners often translate de plus infinitive directly."
    }
  ],
  "contraste": "Nominalisation turns a verb into a noun, while passive voice keeps the verb form. Nominalisation packs an action into a dense noun phrase. Passive voice makes the patient the subject and can hide the agent. C2 writers use nominalisation for abstract focus and passive voice for patient focus.",
  "pronuncia": "The suffix tion often sounds like shun in action and decision. The suffix ment ends with a clear m in movement and implementation. Nominal phrases feel heavy when stress falls on every word.",
  "resumo": [
    "Nominalisation turns verbs into nouns.",
    "Density can improve academic style.",
    "Hidden agents can reduce clarity.",
    "Use nominalisation with control."
  ],
  "checklist": [
    "Did I keep the agent visible in each nominal phrase?",
    "Does my text avoid long noun piles?",
    "Did I use the right preposition after each noun?",
    "Did I check countable and uncountable nouns?",
    "Does my nominalisation improve clarity or just add weight?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000806';

update public.lessons set teach_content = $aula${
  "objetivo": "Students learn to signal obligation, permission, and epistemic force with precision. They distinguish unnecessary action from absent obligation. They practice forms that avoid overstatement and confusion.",
  "situacao": "At work, a manager says that employees need not submit the report today. The employees hear that submission is not required, but they are not forbidden. One employee submits it anyway because it is optional. Another employee waits because there is no obligation. The difference is between unnecessary action and absent obligation.",
  "regra": "Modal verbs express force, permission, obligation, and possibility. In English, need not signals that an action is not necessary. This form is close to Portuguese nao precisa. It does not mean that the action is forbidden. Must not signals prohibition, which is close to nao pode or esta proibido. Have to signals obligation, which is close to precisa or tem que. When the action was already done, need not have done signals that it was unnecessary. When the obligation was absent in the past, did not need to signals that there was no requirement. Portuguese often uses nao precisou or nao foi preciso for both ideas. English separates the completed unnecessary action from the absent obligation.",
  "formula": "Use subject + modal + base verb for present nuance. Use modal + have + past participle for past nuance. Use need not have + past participle for unnecessary completed action. Use did not need to + base verb for absent past obligation.",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "Choose need not for absent obligation and must not for prohibition. Compare them with Portuguese nao precisa and nao pode. Select the form that matches the real force."
    },
    {
      "titulo": "Afirmativa",
      "texto": "The affirmative sentence states the action without a modal of necessity. Example: He may enter the room. Exemplo: Ele pode entrar na sala."
    },
    {
      "titulo": "Negativa",
      "texto": "The negative form changes the force of the modal. Example: He need not enter the room. Exemplo: Ele nao precisa entrar na sala."
    },
    {
      "titulo": "Pergunta",
      "texto": "The question form checks permission or obligation. Example: May he enter the room? Exemplo: Ele pode entrar na sala?"
    },
    {
      "titulo": "Resposta curta",
      "texto": "The short answer repeats the modal or auxiliary. Example: Yes, he may. Exemplo: Sim, ele pode."
    }
  ],
  "tabela": {
    "colunas": [
      "Form",
      "Nuance",
      "English example",
      "Portuguese translation"
    ],
    "linhas": [
      [
        "need not + base verb",
        "This form signals absent obligation. It is not prohibition.",
        "You need not attend the meeting. It is optional.",
        "Voce nao precisa participar da reuniao. Isso e opcional."
      ],
      [
        "must not + base verb",
        "This form signals prohibition. It is not absence of obligation.",
        "You must not attend the meeting. Entry is forbidden.",
        "Voce nao pode participar da reuniao. A entrada esta proibida."
      ],
      [
        "need not have + past participle",
        "This form signals that an action was unnecessary. The action happened.",
        "You need not have sent the email. The manager already knew.",
        "Voce nao precisava ter enviado o email. O gerente ja sabia."
      ],
      [
        "did not need to + base verb",
        "This form signals that obligation was absent. The action may or may not have happened.",
        "You did not need to send the email. The meeting was canceled.",
        "Voce nao precisou enviar o email. A reuniao foi cancelada."
      ],
      [
        "may/might/could + base verb",
        "This form signals permission or epistemic possibility. Context shows the force.",
        "He may leave now. It is possible or permitted.",
        "Ele pode sair agora. Isso e permitido ou possivel."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "You need not finish the report today. The deadline is tomorrow, so there is no present obligation.",
      "pt": "Voce nao precisa terminar o relatorio hoje. O prazo e amanha, entao nao ha obrigacao no presente."
    },
    {
      "en": "You do not have to attend the optional workshop. Your presence is permitted, but it is not required.",
      "pt": "Voce nao precisa participar da oficina opcional. Sua presenca e permitida, mas nao e obrigatoria."
    },
    {
      "en": "You must submit the visa form before Friday. This is a strong obligation from the consulate.",
      "pt": "Voce deve enviar o formulario de visto antes de sexta. Esta e uma obrigacao forte do consulado."
    },
    {
      "en": "You must not use the emergency exit during normal hours. It is prohibited by law.",
      "pt": "Voce nao deve usar a saida de emergencia em horarios normais. E proibido por lei."
    },
    {
      "en": "You need not apologize for a minor delay. The action is unnecessary, and there is no fault.",
      "pt": "Voce nao precisa pedir desculpas por um atraso pequeno. A acao e desnecessaria e nao ha culpa."
    },
    {
      "en": "You may leave the meeting if you have another task. The manager gives permission, not a command.",
      "pt": "Voce pode sair da reuniao se tiver outra tarefa. O gerente da permissao, nao uma ordem."
    },
    {
      "en": "The flight might be delayed by weather. It is possible, but not certain.",
      "pt": "O voo pode atrasar por causa do clima. E possivel, mas nao e certo."
    },
    {
      "en": "You could ask for a refund if the item is damaged. It is a possible course of action, not an obligation.",
      "pt": "Voce pode pedir reembolso se o item estiver danificado. E um curso de acao possivel, nao uma obrigacao."
    },
    {
      "en": "You should check the blood pressure after the meal. It is advisable, not mandatory.",
      "pt": "Voce deve verificar a pressao arterial depois da refeicao. E aconselhavel, nao obrigatorio."
    },
    {
      "en": "You ought to return the library book on time. It is a social obligation, not a legal penalty.",
      "pt": "Voce deve devolver o livro da biblioteca no prazo. E uma obrigacao social, nao uma penalidade legal."
    },
    {
      "en": "You have to pay the import tax at the border. It is an external requirement.",
      "pt": "Voce precisa pagar o imposto de importacao na fronteira. E um requisito externo."
    },
    {
      "en": "You cannot enter the server room without clearance. It is not permitted.",
      "pt": "Voce nao pode entrar na sala do servidor sem autorizacao. Nao e permitido."
    },
    {
      "en": "You are allowed to park in the visitor space for two hours. Permission exists, but the action is optional.",
      "pt": "Voce pode estacionar no espaco de visitantes por duas horas. A permissao existe, mas a acao e opcional."
    },
    {
      "en": "The evidence need not prove total guilt. It only suggests a likely outcome.",
      "pt": "A evidencia nao precisa provar culpa total. Ela apenas sugere um resultado provavel."
    }
  ],
  "diaadia": [
    {
      "contexto": "No trabalho, um gestor precisa orientar a equipe sobre prazos. A equipe deve entender o que e obrigatorio e o que e opcional.",
      "en": "You do not need to reply after business hours. The message is informational, not an order.",
      "pt": "Voce nao precisa responder apos o horario de trabalho. A mensagem e informativa, nao uma ordem."
    },
    {
      "contexto": "Na viagem, o passageiro recebe instrucoes no aeroporto. Ele precisa saber o que deve fazer e o que pode escolher.",
      "en": "You must keep your boarding pass until you exit the airport. This is a required action for security.",
      "pt": "Voce deve guardar seu passe de embarque ate sair do aeroporto. Esta e uma acao obrigatoria para seguranca."
    },
    {
      "contexto": "No WhatsApp, um colega manda uma mensagem fora do expediente. A pessoa precisa decidir se deve responder ou nao.",
      "en": "You need not send a voice message. A short text is enough, and the action is optional.",
      "pt": "Voce nao precisa mandar uma mensagem de voz. Um texto curto basta e a acao e opcional."
    },
    {
      "contexto": "Na reuniao, o participante pode propor um assunto novo. O coordenador precisa deixar claro se isso e permitido ou exigido.",
      "en": "You may propose a new topic at the end. Permission is given, but it is not compulsory.",
      "pt": "Voce pode propor um assunto novo no final. A permissao e dada, mas nao e obrigatoria."
    },
    {
      "contexto": "Nas compras, o vendedor oferece uma garantia extra. O cliente precisa entender se a compra e obrigatoria ou opcional.",
      "en": "You do not have to buy the extended warranty. It is an optional purchase, not an obligation.",
      "pt": "Voce nao precisa comprar a garantia estendida. E uma compra opcional, nao uma obrigacao."
    },
    {
      "contexto": "Na saude, o medico da uma orientacao ao paciente. O paciente precisa distinguir conselho de ordem.",
      "en": "You should rest if the fever continues. Advice is strong, but the patient is not forced.",
      "pt": "Voce deve descansar se a febre continuar. O conselho e forte, mas o paciente nao e forcado."
    },
    {
      "contexto": "No estudo, o professor pede revisao antes da prova. O aluno precisa saber se a tarefa e recomendada ou obrigatoria.",
      "en": "You ought to review the modal verbs before the exam. It is a recommended action, not a legal duty.",
      "pt": "Voce deve revisar os verbos modais antes da prova. E uma acao recomendada, nao um dever legal."
    }
  ],
  "vocabulario": [
    {
      "en": "need not",
      "pt": "nao precisar",
      "exemplo": "You need not sign the waiver today. It is unnecessary action, not a prohibition. / Voce nao precisa assinar a renuncia hoje. E uma acao desnecessaria, nao uma proibicao."
    },
    {
      "en": "do not have to",
      "pt": "nao ter de",
      "exemplo": "You do not have to attend the optional call. It is absent obligation, not permission to ignore a rule. / Voce nao tem de participar da conversa opcional. E ausencia de obrigacao, nao permissao para ignorar uma regra."
    },
    {
      "en": "have to",
      "pt": "ter de",
      "exemplo": "You have to pay the fee before the session. It is an external obligation from the system. / Voce tem de pagar a taxa antes da sessao. E uma obrigacao externa do sistema."
    },
    {
      "en": "must",
      "pt": "dever",
      "exemplo": "You must complete the security form before travel. It is a strong obligation with high certainty. / Voce deve preencher o formulario de seguranca antes da viagem. E uma obrigacao forte com certeza alta."
    },
    {
      "en": "must not",
      "pt": "nao dever",
      "exemplo": "You must not share the password with anyone. It is a strict prohibition, not just advice. / Voce nao deve compartilhar a senha com ninguem. E uma proibicao rigida, nao apenas um conselho."
    },
    {
      "en": "may",
      "pt": "poder",
      "exemplo": "You may leave early if the task is finished. It gives permission, not a command. / Voce pode sair mais cedo se a tarefa estiver pronta. Da permissao, nao uma ordem."
    },
    {
      "en": "might",
      "pt": "poder",
      "exemplo": "The result might change after the audit. It is low to medium epistemic force, not certainty. / O resultado pode mudar depois da auditoria. E forca epistemica baixa ou media, nao certeza."
    },
    {
      "en": "could",
      "pt": "poderia",
      "exemplo": "You could ask for a different date. It is a possible option, not a required action. / Voce poderia pedir uma data diferente. E uma opcao possivel, nao uma acao obrigatoria."
    },
    {
      "en": "should",
      "pt": "dever",
      "exemplo": "You should take the medicine with water. It is advice with moderate obligation. / Voce deve tomar o remedio com agua. E conselho com obrigacao moderada."
    },
    {
      "en": "ought to",
      "pt": "dever",
      "exemplo": "You ought to respect the quiet zone in the library. It is a moral expectation, not a legal rule. / Voce deve respeitar a area silenciosa da biblioteca. E uma expectativa moral, nao uma regra legal."
    },
    {
      "en": "be allowed to",
      "pt": "ser permitido",
      "exemplo": "You are allowed to use the break room for lunch. Permission is present, but the action is optional. / Voce pode usar a sala de descanso para o almoco. A permissao existe, mas a acao e opcional."
    },
    {
      "en": "cannot",
      "pt": "nao poder",
      "exemplo": "You cannot enter the lab without a badge. It is a lack of permission, not a suggestion. / Voce nao pode entrar no laboratorio sem cracha. E falta de permissao, nao sugestao."
    }
  ],
  "erros": [
    {
      "errado": "You must not pay now. (Voce nao precisa pagar agora)",
      "certo": "You do not have to pay now. (Voce nao precisa pagar agora)",
      "porque": "Must not signals prohibition. It says the action is forbidden, not unnecessary."
    },
    {
      "errado": "You need not to submit it. (Voce nao precisa enviar)",
      "certo": "You do not need to submit it. (Voce nao precisa enviar)",
      "porque": "Need as a modal takes a bare infinitive. In ordinary speech, do not need to is clearer."
    },
    {
      "errado": "Can I leave the room? (Posso sair da sala)",
      "certo": "May I leave the room? (Posso sair da sala)",
      "porque": "Can asks about ability or informal permission. May asks for permission in formal contexts."
    },
    {
      "errado": "I must finish the report because the boss demands it. (Eu preciso terminar o relatorio porque o chefe exige)",
      "certo": "I have to finish the report because the boss demands it. (Eu preciso terminar o relatorio porque o chefe exige)",
      "porque": "Must often shows speaker obligation or personal necessity. Have to often shows external rule or demand."
    },
    {
      "errado": "He must not be at work. (Ele com certeza nao esta no trabalho)",
      "certo": "He cannot be at work. (Ele nao pode estar no trabalho)",
      "porque": "Must not usually signals prohibition, not negative certainty. Cannot signals logical impossibility."
    },
    {
      "errado": "You did not have to call me. (Voce nao precisava ligar, mas ligou)",
      "certo": "You need not have called me. (Voce nao precisava ter ligado)",
      "porque": "Did not have to can describe an unneeded action that was not done. Need not have done says the action happened but was unnecessary."
    },
    {
      "errado": "You should wear a helmet because it is the law. (Voce deve usar capacete porque e lei)",
      "certo": "You must wear a helmet because it is the law. (Voce deve usar capacete porque e lei)",
      "porque": "Should gives advice. Must gives obligation or rule."
    }
  ],
  "contraste": "Must not describes a prohibition. (Veda uma acao) Do not have to describes an absent obligation. (Nao ha obrigacao) You must not park there means parking is forbidden. (Voce nao pode estacionar ali) You do not have to park there means parking is not required. (Voce nao precisa estacionar ali)",
  "pronuncia": "Stress not in must not to signal prohibition. Stress have in do not have to to signal absent obligation. Say cannot as one word with a short vowel.",
  "resumo": [
    "Must not forbids.",
    "Do not have to signals no duty.",
    "Need not have says it happened.",
    "Cannot says impossibility."
  ],
  "checklist": [
    "Did you use must not for prohibition? Did you avoid it for absent obligation?",
    "Did you use do not have to for absent obligation? Did you avoid it for forbidden action?",
    "Did you use cannot for logical impossibility? Did you avoid must not for negative certainty?",
    "Did you use need not have for unnecessary past action? Did you avoid did not have to when the action happened?",
    "Did you separate should from must? Did you choose may for formal permission?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000807';

update public.lessons set teach_content = $aula${
  "objetivo": "The student learns to choose idioms, proverbs and allusions with clear communicative purpose. They learn to match cultural references to audience, register and context. They learn to avoid obscure or exclusive references. They learn to compress shared knowledge without losing meaning.",
  "situacao": "In a business meeting, a Brazilian manager says that the new software is a Trojan horse. The foreign team understands the reference and asks if the tool hides security risks. Later, a student uses the proverb every cloud has a silver lining after a failed test. The teacher notices that the idiom is correct but too casual for an academic essay. The class compares how Portuguese and English use shared cultural knowledge.",
  "regra": "An idiom is a fixed phrase whose meaning is not fully literal. A proverb is a complete sentence that gives practical wisdom. An allusion refers to a story, person, event or work that the reader may recognize. In Portuguese, similar forms exist, such as ditados populares and cultural references. English often assumes the reader knows biblical, classical, literary and popular references. A good writer uses these forms only when the audience can understand them. If the reference is too obscure, add a short explanation after it. In academic texts, proverbs and allusions should be used with caution. In creative or persuasive texts, they can compress shared cultural knowledge. The key is to avoid excluding the reader while enriching the sentence.",
  "formula": "Idiom = fixed phrase + non literal meaning. Proverb = complete sentence + shared wisdom. Allusion = known reference + context clue. Use = audience + tone + purpose.",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "First decide whether you need an idiom, a proverb or an allusion. Use the idiom a piece of cake when the task is very easy. Isso significa que a tarefa e muito facil."
    },
    {
      "titulo": "afirmativa",
      "texto": "Use the affirmative form to state the reference directly. The sentence Her new job is a square peg in a round hole is clear and natural. Ela esta no emprego errado para seu perfil."
    },
    {
      "titulo": "negativa",
      "texto": "Use the negative form to reject a misleading or overly dramatic reference. The sentence The problem is not a Trojan horse is polite and precise. O problema nao parece um cavalo de Troia."
    },
    {
      "titulo": "pergunta",
      "texto": "Use a question to invite the reader to recognize the cultural reference. The sentence Is this situation a Catch 22 is useful in a discussion. Essa situacao e uma armadilha sem saida?"
    },
    {
      "titulo": "resposta curta",
      "texto": "Use a short answer to confirm or clarify the reference without expanding too much. The answer Yes, it is a Catch 22 gives a clear response. Sim, e uma situacao sem saida."
    }
  ],
  "tabela": {
    "colunas": [
      "type",
      "function",
      "example",
      "translation",
      "register"
    ],
    "linhas": [
      [
        "idiom",
        "expresses a non literal idea",
        "a piece of cake",
        "isso e muito facil",
        "informal"
      ],
      [
        "proverb",
        "gives shared advice",
        "every cloud has a silver lining",
        "toda situacao ruim tem algo bom",
        "neutral"
      ],
      [
        "allusion",
        "evokes a known story or person",
        "he met his Waterloo",
        "ele encontrou sua derrota final",
        "formal"
      ],
      [
        "allusion",
        "evokes a literary reference",
        "that is a Catch 22",
        "isso e uma situacao sem saida",
        "informal"
      ],
      [
        "idiom",
        "describes a mismatch",
        "a square peg in a round hole",
        "a pessoa errada no lugar errado",
        "neutral"
      ]
    ]
  },
  "exemplos": [
    {
      "en": "The team kept the ball rolling after the first meeting. They set clear next steps and assigned owners.",
      "pt": "A equipe manteve o projeto em andamento apos a primeira reuniao. Eles definiram proximos passos e atribuiram responsaveis."
    },
    {
      "en": "The new policy has a silver lining for remote workers. It gives them more control over their daily routine.",
      "pt": "A nova politica tem um lado bom para trabalhadores remotos. Ela da mais controle sobre a rotina diaria."
    },
    {
      "en": "He saw the small startup as a David and Goliath case. It challenged a giant firm with a simple service.",
      "pt": "Ele viu a startup pequena como um caso David e Golias. Ela desafiou uma empresa gigante com um servico simples."
    },
    {
      "en": "The contract has a Catch 22 clause. You cannot leave without approval, but approval depends on staying.",
      "pt": "O contrato tem uma clausula Catch 22. Voce nao pode sair sem aprovacao, mas a aprovacao depende de ficar."
    },
    {
      "en": "Her public speaking skill is an Achilles heel. She writes well, but she freezes on stage.",
      "pt": "A habilidade dela de falar em publico e um calcanhar de Aquiles. Ela escreve bem, mas congela no palco."
    },
    {
      "en": "The old printer became a white elephant. It costs too much to fix and nobody wants to use it.",
      "pt": "A impressora antiga virou um elefante branco. Ela custa muito para consertar e ninguem quer usar."
    },
    {
      "en": "Do not open that archived folder now. It is a Pandora-like box of old complaints and legal risks.",
      "pt": "Nao abra essa pasta arquivada agora. Ela e uma caixa tipo Pandora de reclamacoes antigas e riscos legais."
    },
    {
      "en": "The manager read between the lines and asked for more data. He knew the report hid a bigger budget issue.",
      "pt": "O gerente leu nas entrelinhas e pediu mais dados. Ele sabia que o relatorio escondia um problema maior de orcamento."
    },
    {
      "en": "This negotiation is a Trojan horse for new software fees. They say the upgrade is free, but support will cost extra.",
      "pt": "Essa negociacao e um cavalo de Troia para novas taxas de software. Eles dizem que a atualizacao e gratis, mas o suporte tera custo extra."
    },
    {
      "en": "She took the delay as a blessing in disguise. The extra month let her test the product with real users.",
      "pt": "Ela viu o atraso como uma bencao disfarcada. O mes extra permitiu testar o produto com usuarios reais."
    },
    {
      "en": "They burned their bridges with the supplier. Now they must find a new vendor in a difficult market.",
      "pt": "Eles queimaram as pontes com o fornecedor. Agora precisam achar um novo fornecedor em um mercado dificil."
    },
    {
      "en": "The team cut corners during the audit. They missed a small error that later became a serious problem.",
      "pt": "A equipe cortou caminho durante a auditoria. Eles deixaram passar um erro pequeno que depois virou um problema serio."
    },
    {
      "en": "He tried to win the client with a sour grapes excuse. He said the project was bad after he lost the bid.",
      "pt": "Ele tentou ganhar o cliente com uma desculpa de uvas azedas. Ele disse que o projeto era ruim depois de perder a licitacao."
    },
    {
      "en": "The boss said actions speak louder than words. He gave a bonus to the team that delivered on time.",
      "pt": "O chefe disse que acoes falam mais alto que palavras. Ele deu um bonus a equipe que entregou no prazo."
    }
  ],
  "diaadia": [
    {
      "contexto": "You work in a project team. Your manager wants updates without long meetings.",
      "en": "Let us keep the ball rolling with a short daily check. Please share blockers and owners in the chat.",
      "pt": "Vamos manter o projeto em andamento com uma checagem diaria curta. Compartilhem bloqueios e responsaveis no chat."
    },
    {
      "contexto": "You are at an airport. Your connection is late and your luggage is missing.",
      "en": "I am in a real Catch 22 here. I cannot change the hotel without proof, but the airline has not given it yet.",
      "pt": "Estou em um verdadeiro Catch 22 aqui. Nao consigo trocar o hotel sem prova, mas a companhia ainda nao deu o documento."
    },
    {
      "contexto": "A friend sends a meme about Monday morning. You want to answer with a cultural reference.",
      "en": "This Monday is a real trial by fire. I am already tired, but I will keep the ball rolling.",
      "pt": "Esta segunda e um verdadeiro teste de fogo. Ja estou cansada, mas vou manter o projeto em andamento."
    },
    {
      "contexto": "You present a proposal. Someone says it is too simple.",
      "en": "Do not judge a book by its cover. The simple design hides a strong process and clear data.",
      "pt": "Nao julgue um livro pela capa. O design simples esconde um processo forte e dados claros."
    },
    {
      "contexto": "You see a very cheap used car. The seller wants cash and no warranty.",
      "en": "That deal sounds too good, but it may be a white elephant. It is cheap now, and it can cost a lot later.",
      "pt": "Aquela oferta parece boa demais, mas pode ser um elefante branco. Ela e barata agora e pode custar muito depois."
    },
    {
      "contexto": "You feel pain after work. You need a doctor but your schedule is tight.",
      "en": "I will not ignore my Achilles heel. I will book a checkup and reduce overtime for two weeks.",
      "pt": "Nao vou ignorar meu calcanhar de Aquiles. Vou marcar um checkup e reduzir a hora extra por duas semanas."
    },
    {
      "contexto": "You study English alone. You feel slow progress.",
      "en": "Every cloud has a silver lining. If I practice daily, the boring grammar will become easier.",
      "pt": "Toda nuvem tem um lado bom. Se eu praticar todos os dias, a gramatica chata vai ficar mais facil."
    }
  ],
  "vocabulario": [
    {
      "en": "idiom",
      "pt": "expressao idiomatica",
      "exemplo": "An idiom has a meaning that is not literal. The phrase keep the ball rolling means continue progress. | Uma expressao idiomatica tem sentido que nao e literal. A frase keep the ball rolling significa manter o progresso."
    },
    {
      "en": "proverb",
      "pt": "proverbio",
      "exemplo": "A proverb gives shared advice. Actions speak louder than words means behavior matters more than promises. | Um proverbio da conselho compartilhado. Acoes falam mais alto que palavras significa que o comportamento importa mais que promessas."
    },
    {
      "en": "allusion",
      "pt": "alusao",
      "exemplo": "An allusion points to a known story or figure. Calling a small team a David and Goliath case shows a power gap. | Uma alusao aponta para uma historia ou figura conhecida. Chamar uma equipe pequena de caso David e Golias mostra uma diferenca de poder."
    },
    {
      "en": "cultural reference",
      "pt": "referencia cultural",
      "exemplo": "A cultural reference relies on common knowledge. Mentioning a Trojan horse warns that a gift may hide a cost. | Uma referencia cultural depende de conhecimento comum. Mencionar um cavalo de Troia avisa que um presente pode esconder um custo."
    },
    {
      "en": "metaphor",
      "pt": "metafora",
      "exemplo": "A metaphor compares two ideas without using like or as. Saying time is money suggests that time has value. | Uma metafora compara duas ideias sem usar like ou as. Dizer que tempo e dinheiro sugere que o tempo tem valor."
    },
    {
      "en": "connotation",
      "pt": "conotacao",
      "exemplo": "Connotation is the feeling a word adds. Calling a plan a silver lining makes it sound hopeful. | A conotacao e o sentimento que uma palavra adiciona. Chamar um plano de silver lining faz isso soar com esperanca."
    },
    {
      "en": "nuance",
      "pt": "nuance",
      "exemplo": "Nuance is a slight difference in meaning. A blessing in disguise can sound positive or ironic depending on tone. | A nuance e uma pequena diferenca de sentido. Uma bencao disfarcada pode soar positiva ou ironica dependendo do tom."
    },
    {
      "en": "context",
      "pt": "contexto",
      "exemplo": "Context tells the reader how to interpret a reference. In a business email, keep the ball rolling means maintain momentum. | O contexto diz ao leitor como interpretar uma referencia. Em um email de trabalho, keep the ball rolling significa manter o ritmo."
    },
    {
      "en": "implication",
      "pt": "implicacao",
      "exemplo": "Implication is a meaning that is suggested. Saying you cut corners implies that quality was reduced. | A implicacao e um sentido que e sugerido. Dizer que cortaram caminho implica que a qualidade foi reduzida."
    },
    {
      "en": "subtext",
      "pt": "subtexto",
      "exemplo": "Subtext is the hidden message under the words. If a boss says read between the lines, the real point is not explicit. | O subtexto e a mensagem oculta sob as palavras. Se um chefe diz read between the lines, o ponto real nao e explicito."
    },
    {
      "en": "register",
      "pt": "registro",
      "exemplo": "Register is the level of formality. In a formal report, avoid slang and use precise terms. | O registro e o nivel de formalidade. Em um relatorio formal, evite giras e use termos precisos."
    },
    {
      "en": "audience",
      "pt": "publico",
      "exemplo": "Audience determines which references are safe. A general reader may not know a Catch 22 without context. | O publico determina quais referencias sao seguras. Um leitor geral pode nao conhecer Catch 22 sem contexto."
    }
  ],
  "erros": [
    {
      "errado": "Wrong: He kicked the bucket after losing his job. Traducao: Ele desistiu depois de perder o emprego.",
      "certo": "Right: He threw in the towel after losing his job. Traducao: Ele desistiu depois de perder o emprego.",
      "porque": "The English idiom kick the bucket means to die. A Brazilian literal translation can confuse the reader and change the intended meaning."
    },
    {
      "errado": "Wrong: The manager pulled the report leg. Traducao: O gerente brincou com o documento.",
      "certo": "Right: The manager pulled my leg about the bonus. Traducao: O gerente brincou comigo sobre o bonus.",
      "porque": "Pull my leg means to joke with a person. It cannot be used with an object such as a report."
    },
    {
      "errado": "Wrong: The company bit the dust after the audit. Traducao: A empresa faliu depois da auditoria.",
      "certo": "Right: The company closed after the audit. Traducao: A empresa fechou depois da auditoria.",
      "porque": "Bit the dust is informal and can sound disrespectful. Formal business writing should use neutral words."
    },
    {
      "errado": "Wrong: Our budget problem is a Gordian knot. Traducao: Nosso problema de orcamento e um no muito dificil.",
      "certo": "Right: Our budget problem is a tangled knot that needs a bold cut. Traducao: Nosso problema de orcamento e um no complicado que precisa de uma decisao ousada.",
      "porque": "The Gordian knot is a classical allusion. Add a short explanation so the reader does not feel excluded."
    },
    {
      "errado": "Wrong: Many hands make light. Traducao: Muitas maos fazem o trabalho leve.",
      "certo": "Right: Many hands make light work. Traducao: Muitas maos tornam o trabalho mais leve.",
      "porque": "The full proverb includes the word work. Leaving it out can make the saying sound incomplete."
    },
    {
      "errado": "Wrong: Be careful with the contract, and strike while the iron is hot. Traducao: Seja cuidadoso com o contrato e aja na hora certa.",
      "certo": "Right: Review the contract carefully, and do not sign before the facts are clear. Traducao: Revise o contrato com cuidado e nao assine antes que os fatos estejam claros.",
      "porque": "Strike while the iron is hot means to act quickly at a good opportunity. It does not tell a person to be slow or cautious."
    },
    {
      "errado": "Wrong: Who does not have dog hunts with cat. Traducao: Quem nao tem cachorro usa gato.",
      "certo": "Right: When you do not have the best tool, use what is available. Traducao: Quando nao tem a melhor ferramenta, use o que estiver disponivel.",
      "porque": "Portuguese proverbs often use fixed animal imagery. English readers need the practical idea, not a literal translation."
    }
  ],
  "contraste": "Idioms use figurative phrases that are common in everyday speech. Proverbs give advice about life and behavior. Allusions refer to stories, history, literature, or culture. Use idioms for natural expression, proverbs for guidance, and allusions for compact cultural meaning.",
  "pronuncia": "Many English idioms have stress on the first noun or verb in the phrase. Proverbs often have a balanced rhythm, with two equal halves. Allusions may be longer, so keep your voice steady and do not rush the reference.",
  "resumo": [
    "Idioms are fixed figurative phrases.",
    "Proverbs give advice in a compact form.",
    "Allusions refer to shared cultural stories.",
    "Use references to include the reader."
  ],
  "checklist": [
    "Do you know the exact meaning of each idiom?",
    "Do you choose proverbs that fit the situation?",
    "Do you explain allusions when the reader may not know them?",
    "Do you match the register of the text?",
    "Do you test whether a cultural reference includes or excludes the reader?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000808';

update public.lessons set teach_content = $aula${
  "objetivo": "Learn how to shift register from direct criticism to controlled understatement in professional English. Practice managing face while still conveying a clear evaluation. Develop the ability to read implied criticism behind mild wording.",
  "situacao": "You are in a project meeting and a colleague submits a late file with several errors / Voce esta em uma reuniao de projeto e um colega envia um arquivo atrasado com erros. You want to give feedback without making the person lose face in front of others / Voce quer dar feedback sem expor a pessoa na frente dos outros. Instead of saying the work is bad, you choose a softer register / Em vez de dizer que o trabalho esta ruim, voce escolhe um registro mais suave. You say the file could use more attention before the next version / Voce diz que o arquivo precisa de mais atencao antes da proxima versao. This keeps the tone professional while signaling that the result is not acceptable / Isso mantem o tom profissional e mostra que o resultado nao e aceitavel.",
  "regra": "Understatement in English often lowers the surface force of a criticism while keeping the evaluation clear to a listener. The speaker chooses a mild lexical frame such as not great / nao esta bom, could be better / poderia melhorar, or a bit of a problem / um pequeno problema. In Portuguese, a direct phrase like esta errado can feel normal in some contexts, but English professional culture often protects face by using less blunt wording. The listener reads the gap between the mild form and the serious situation. This gap is the implied evaluation. Register shifting means moving from a neutral factual style to a softened evaluative style. The speaker may add hedges like perhaps, it seems, or I would say. The criticism becomes diplomatic because the face of the person is preserved. However, the message still works because the listener knows that a strong issue is being mentioned in weak terms.",
  "formula": "Formula: soften the direct negative claim + add a hedging frame + keep the target action clear. The structure is It seems + that the item + is not quite + ready + but it would help + to revise + before + the deadline. Example: It seems that the file is not quite ready, but it would help to revise it before the deadline / Parece que o arquivo nao esta pronto, mas ajudaria revisar antes do prazo.",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "Choose a softened negative frame before you speak or write. The base pattern is not quite acceptable or could use more attention. Example: The draft is not quite ready / O rascunho nao esta pronto."
    },
    {
      "titulo": "Afirmativa",
      "texto": "Use an affirmative sentence that still signals a problem through a mild adjective. The pattern is The item + is + a bit or somewhat + negative quality. Example: The proposal is a bit thin / A proposta esta um pouco fraca."
    },
    {
      "titulo": "Negativa",
      "texto": "Use a negative form to soften the criticism with not quite or not really. This avoids a blunt judgment and protects the person from losing face. Example: The data is not quite clear / Os dados nao estao bem claros."
    },
    {
      "titulo": "Pergunta",
      "texto": "Use a question to invite the listener to evaluate the issue without direct accusation. The pattern is Could this + be improved, revised, or checked + before the deadline. Example: Could this be revised before the meeting / Isso pode ser revisado antes da reuniao."
    },
    {
      "titulo": "Resposta curta",
      "texto": "Answer with a short understated confirmation that keeps the tone neutral. The pattern is Yes or No + it seems + mild evaluation. Example: Yes, it seems a bit risky / Sim, parece um pouco arriscado."
    }
  ],
  "tabela": {
    "colunas": [
      "Forma",
      "English example",
      "Portuguese translation",
      "Implied evaluation"
    ],
    "linhas": [
      [
        "Escolher forma. The speaker selects a softened frame before criticism.",
        "The draft is not quite ready. This sounds milder than saying the draft is wrong.",
        "O rascunho nao esta pronto. A frase parece mais suave do que dizer que o rascunho esta errado.",
        "The work needs revision. The tone protects the person."
      ],
      [
        "Afirmativa. The sentence uses a mild adjective instead of a direct accusation.",
        "The proposal is a bit thin. This signals weakness without attacking the author.",
        "A proposta esta um pouco fraca. Isso mostra fraqueza sem atacar o autor.",
        "The content is weak. The criticism is indirect."
      ],
      [
        "Negativa. The form uses not quite or not really to lower force.",
        "The data is not quite clear. The speaker avoids a blunt negative judgment.",
        "Os dados nao estao bem claros. O falante evita um julgamento direto.",
        "The result is confusing. The wording is careful."
      ],
      [
        "Pergunta. The speaker asks for improvement instead of assigning blame.",
        "Could this be revised before the meeting? This invites cooperation and reduces defensiveness.",
        "Isso pode ser revisado antes da reuniao? Isso convida a cooperacao e reduz a defesa.",
        "The issue is serious. The request is framed as a choice."
      ],
      [
        "Resposta curta. The answer confirms the point with minimal emphasis.",
        "Yes, it seems a bit risky. This keeps the evaluation understated.",
        "Sim, parece um pouco arriscado. Isso mantem a avaliacao discreta.",
        "The risk is real. The response does not exaggerate."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "The report is not quite what we expected.",
      "pt": "O relatorio nao e bem o que esperavamos."
    },
    {
      "en": "There are a few points we may want to review.",
      "pt": "Ha alguns pontos que talvez queiramos revisar."
    },
    {
      "en": "I would say the tone is less than ideal.",
      "pt": "Eu diria que o tom e menos que ideal."
    },
    {
      "en": "It might be helpful to adjust the deadline.",
      "pt": "Pode ser util ajustar o prazo."
    },
    {
      "en": "This option is not the best fit for the current stage.",
      "pt": "Esta opcao nao e a melhor para o estagio atual."
    },
    {
      "en": "We may need to rethink the approach.",
      "pt": "Talvez precisemos repensar a abordagem."
    },
    {
      "en": "The service was not exactly memorable.",
      "pt": "O servico nao foi exatamente memoravel."
    },
    {
      "en": "I am not fully convinced by the explanation.",
      "pt": "Eu nao estou totalmente convencido pela explicacao."
    },
    {
      "en": "The result is a little below our usual standard.",
      "pt": "O resultado esta um pouco abaixo do nosso padrao usual."
    },
    {
      "en": "It may not be the right time to push the issue.",
      "pt": "Talvez nao seja a hora certa de pressionar a questao."
    },
    {
      "en": "The proposal has some interesting elements, though a few areas feel underdeveloped.",
      "pt": "A proposta tem alguns elementos interessantes, mas algumas areas parecem pouco desenvolvidas."
    },
    {
      "en": "I would prefer a clearer statement of the risks.",
      "pt": "Eu preferiria uma declaracao mais clara dos riscos."
    },
    {
      "en": "The app is not quite ready for a wider audience.",
      "pt": "O aplicativo nao esta bem pronto para um publico mais amplo."
    },
    {
      "en": "It is worth considering a more careful version of the message.",
      "pt": "Vale considerar uma versao mais cuidadosa da mensagem."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "The client feedback is not quite aligned with the brief we agreed.",
      "pt": "O feedback do cliente nao esta bem alinhado com o resumo que combinamos."
    },
    {
      "contexto": "viagem",
      "en": "The hotel room was not exactly as advertised.",
      "pt": "O quarto do hotel nao foi exatamente como anunciado."
    },
    {
      "contexto": "WhatsApp",
      "en": "I may be a little late, but I am still coming.",
      "pt": "Talvez eu esteja um pouco atrasado, mas ainda vou chegar."
    },
    {
      "contexto": "reuniao",
      "en": "We may need to slow down before approving the next phase.",
      "pt": "Talvez precisemos desacelerar antes de aprovar a proxima fase."
    },
    {
      "contexto": "compras",
      "en": "The item arrived, though the quality feels a little different from the photo.",
      "pt": "O item chegou, mas a qualidade parece um pouco diferente da foto."
    },
    {
      "contexto": "saude",
      "en": "The symptom is not urgent, but it is worth checking.",
      "pt": "O sintoma nao e urgente, mas vale a pena verificar."
    },
    {
      "contexto": "estudo",
      "en": "The argument is promising, yet it needs more support.",
      "pt": "O argumento e promissor, mas precisa de mais apoio."
    }
  ],
  "vocabulario": [
    {
      "en": "understatement",
      "pt": "atenuacao",
      "exemplo": "An understatement can make criticism sound less direct. | Uma atenuacao pode tornar a critica menos direta."
    },
    {
      "en": "register",
      "pt": "registro",
      "exemplo": "Shifting register helps match the social situation. | Mudar o registro ajuda a combinar com a situacao social."
    },
    {
      "en": "diplomacy",
      "pt": "diplomacia",
      "exemplo": "Diplomacy protects the relationship while delivering feedback. | A diplomacia protege a relacao ao dar retorno."
    },
    {
      "en": "face",
      "pt": "face",
      "exemplo": "Face refers to the public image a person wants to maintain. | Face e a imagem publica que uma pessoa quer manter."
    },
    {
      "en": "criticism",
      "pt": "critica",
      "exemplo": "Soft criticism can be easier to accept than blunt blame. | Critica suave pode ser mais facil de aceitar do que culpa direta."
    },
    {
      "en": "implication",
      "pt": "implicacao",
      "exemplo": "The implication is often stronger than the literal words. | A implicacao costuma ser mais forte do que as palavras literais."
    },
    {
      "en": "soften",
      "pt": "suavizar",
      "exemplo": "We use hedges to soften a difficult message. | Usamos atenuadores para suavizar uma mensagem dificil."
    },
    {
      "en": "hedge",
      "pt": "hedging",
      "exemplo": "A hedge shows doubt and lowers the force of a claim. | Um hedging mostra duvida e reduz a forca de uma afirmacao."
    },
    {
      "en": "tactful",
      "pt": "habil",
      "exemplo": "A tactful comment avoids insulting the person. | Um comentario habil evita insultar a pessoa."
    },
    {
      "en": "nuanced",
      "pt": "com nuances",
      "exemplo": "A nuanced message leaves room for interpretation. | Uma mensagem com nuances deixa espaco para interpretacao."
    },
    {
      "en": "indirect",
      "pt": "indireto",
      "exemplo": "Indirect language can preserve face in a disagreement. | Linguagem indireta pode preservar a face em um desacordo."
    },
    {
      "en": "tone",
      "pt": "tom",
      "exemplo": "The tone can turn a neutral statement into a polite warning. | O tom pode transformar uma frase neutra em um aviso educado."
    }
  ],
  "erros": [
    {
      "errado": "Your report is terrible. (Portuguese: Seu relatorio esta muito ruim.)",
      "certo": "Your report is not quite up to standard. (Portuguese: Seu relatorio nao esta exatamente no nivel esperado.)",
      "porque": "This replaces a blunt attack with controlled understatement. It preserves the face of the writer while still signalling a problem."
    },
    {
      "errado": "Oh, great, another useless meeting. (Portuguese: Ah, que bom, outra reuniao sem utilidade.)",
      "certo": "The meeting was not particularly productive. (Portuguese: A reuniao nao foi particularmente produtiva.)",
      "porque": "Sarcasm can humiliate the organizer. Understatement states reservation without mocking the person."
    },
    {
      "errado": "The coffee is not entirely satisfactory, dear colleague. (Portuguese: O cafe nao esta totalmente bom, colega.)",
      "certo": "The coffee is not great. (Portuguese: O cafe nao esta bom.)",
      "porque": "High formal understatement can sound cold in casual talk. Register shifting should match the relationship and the setting."
    },
    {
      "errado": "We had to let him go because he is a problem. (Portuguese: Precisamos deixar ele sair porque ele e um problema.)",
      "certo": "His work was not quite suitable. (Portuguese: Seu trabalho nao era exatamente adequado.)",
      "porque": "This confuses euphemism with understatement. The corrected form evaluates the work instead of hiding the reason."
    },
    {
      "errado": "You are wrong. (Portuguese: Voce esta errado.)",
      "certo": "I am not sure this is right. (Portuguese: Nao tenho certeza de que isto esta certo.)",
      "porque": "A direct accusation triggers defensiveness. An indirect evaluation keeps the dialogue open."
    },
    {
      "errado": "It is not not good. (Portuguese: Isto nao nao esta bom.)",
      "certo": "It is not bad. (Portuguese: Nao esta ruim.)",
      "porque": "Double negation can obscure the intended judgment. Controlled understatement uses one clear negative to guide the listener."
    },
    {
      "errado": "You always miss deadlines. (Portuguese: Voce sempre perde prazos.)",
      "certo": "Some deadlines have been missed. (Portuguese: Algumas datas foram perdidas.)",
      "porque": "Absolute accusations attack the identity of the person. General evaluation focuses on the work and reduces face threat."
    }
  ],
  "contraste": "Understatement says less than the truth to soften criticism, while euphemism replaces a harsh word with a milder label. Understatement often uses negation, such as not bad, to imply a positive or negative judgment. Euphemism avoids the topic itself, such as let go instead of fired. In face management, understatement protects the listener, while euphemism protects the speaker from bluntness.",
  "pronuncia": "Understatement often falls in pitch at the end of the clause, which signals reservation. The word not may carry weak stress, so the main adjective receives the real emphasis. Slow rhythm and pauses let the listener infer the hidden criticism.",
  "resumo": [
    "Use understatement to soften criticism. It protects face and keeps dialogue open.",
    "Shift register to match the relationship. Formal reserve can sound cold in casual talk.",
    "Read implied evaluation from tone and words. A weak positive may signal a strong negative.",
    "Keep clarity when risk is high. Understatement should not hide urgent problems."
  ],
  "checklist": [
    "Can I identify when a speaker uses understatement to protect face and to imply a negative evaluation without saying it directly?",
    "Can I soften a blunt criticism by shifting register and choosing a controlled negative form?",
    "Can I distinguish understatement from euphemism when I read implied evaluation?",
    "Can I use tone and stress to signal reservation without sounding sarcastic?",
    "Can I keep clarity in urgent situations while still using diplomatic language?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000809';

update public.lessons set teach_content = $aula${
  "objetivo": "Rhetorical synthesis combines anaphora, antithesis, and concessive framing. This structure builds rhythm, contrast, and trust in one argument. It helps a C2 speaker persuade with control and clarity.",
  "situacao": "Imagine a city council meeting about a new public park. One speaker wants trees, benches, and safe paths. Another speaker worries about cost and maintenance. The audience wants a fair decision, not just noise. The best speaker uses rhythm and contrast to guide attention. The best speaker admits limits and then returns to public good.",
  "regra": "Anaphora repeats the same opening phrase to create momentum. In Portuguese, anaphora also works through repeated starts, but English rhythm often needs parallel grammar. Antithesis places two opposite ideas in balanced structure. Portuguese can show contrast with mas or porem, but English benefits from symmetrical clauses. Concessive framing admits a point before rejecting its conclusion. This pattern uses although or while in English, and embora or ainda que in Portuguese. The synthesis uses all three moves in one paragraph. The repeated start gives sound, the contrast gives logic, and the concession gives fairness. The listener feels guided, not attacked. This makes the argument persuasive at C2 level.",
  "formula": "Use a repeated opening phrase to create rhythm. Pair two opposite ideas in a balanced sentence. Admit a limitation, then return to your main claim.",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "Choose anaphora, antithesis, and concession as your three moves. Decide the repeated opening phrase before you write the paragraph. Plan one balanced contrast and one honest limitation."
    },
    {
      "titulo": "Afirmativa",
      "texto": "Affirmative synthesis starts with a strong positive claim. Example: We will protect the river. Translation: Vamos proteger o rio."
    },
    {
      "titulo": "Negativa",
      "texto": "Negative synthesis rejects a weak path while keeping respect. Example: We will not ignore the cost. Translation: Vamos nao ignorar o custo."
    },
    {
      "titulo": "Pergunta",
      "texto": "Question synthesis invites the audience to think together. Example: Can we afford to wait? Translation: Podemos esperar?"
    },
    {
      "titulo": "Resposta curta",
      "texto": "Short answer synthesis closes with a controlled decision. Example: Yes, we can do it with clear limits. Translation: Sim, podemos fazer isso com limites claros."
    }
  ],
  "tabela": {
    "colunas": [
      "Forma. This names the move.",
      "Exemplo em ingles. This gives the model.",
      "Traducao em portugues. This shows meaning.",
      "Funcao. This explains the effect."
    ],
    "linhas": [
      [
        "This is anaphora. It repeats the opening phrase.",
        "We will protect the river. We will protect the park. We will protect the future.",
        "Vamos proteger o rio. Vamos proteger o parque. Vamos proteger o futuro.",
        "This creates rhythm. It guides attention."
      ],
      [
        "This is antithesis. It balances opposites.",
        "Short cost can save long lives. Cheap neglect can end them.",
        "Custo curto pode salvar vidas longas. Negligencia barata pode acaba-las.",
        "This shows priority. It gives logical balance."
      ],
      [
        "This is concession. It admits a limit.",
        "Although the plan has limits, it protects people. This concession redirects the argument.",
        "Embora o plano tenha limites, ele protege pessoas. Essa concessao redireciona o argumento.",
        "This builds trust. It makes the claim fair."
      ],
      [
        "This is synthesis. It combines the moves.",
        "We will protect the river. Short cost can save long lives. Although the plan has limits, it protects people.",
        "Vamos proteger o rio. Custo curto pode salvar vidas longas. Embora o plano tenha limites, ele protege pessoas.",
        "This builds one paragraph. It persuades with control."
      ],
      [
        "This is control. It keeps tone measured.",
        "We will protect the river, not ignore it. We will act, not wait.",
        "Vamos proteger o rio, nao vamos ignorar. Vamos agir, nao vamos esperar.",
        "This avoids shouting. It sounds confident."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "We demand fairness, we demand truth, we demand change; although the road is hard, the alternative is silence.",
      "pt": "Exigimos justica, exigimos verdade, exigimos mudanca; embora o caminho seja dificil, a alternativa e o silencio."
    },
    {
      "en": "The plan may fail, the cost may rise, the time may run out; yet we proceed not because we are blind, but because we are responsible.",
      "pt": "O plano pode falhar, o custo pode subir, o tempo pode acabar; porem seguimos nao porque estamos cegos, mas porque somos responsaveis."
    },
    {
      "en": "Some call it risk, some call it waste, some call it folly; while critics point to the past, builders point to the future.",
      "pt": "Alguns chamam de risco, alguns chamam de desperdicio, alguns chamam de loucura; enquanto criticos apontam para o passado, construtores apontam para o futuro."
    },
    {
      "en": "We do not promise comfort, we do not promise speed, we do not promise ease; we promise dignity, and that promise is stronger than fear.",
      "pt": "Nao prometemos conforto, nao prometemos velocidade, nao prometemos facilidade; prometemos dignidade, e essa promessa e mais forte que o medo."
    },
    {
      "en": "The old system protected the few; the new system should protect the many; although transition is painful, stagnation is fatal.",
      "pt": "O sistema antigo protegia poucos; o novo sistema deve proteger muitos; embora a transicao seja dolorosa, a estagnacao e fatal."
    },
    {
      "en": "If we accept delay, we lose trust; if we accept silence, we lose hope; if we accept fear, we lose ourselves.",
      "pt": "Se aceitarmos atraso, perderemos confianca; se aceitarmos silencio, perderemos esperanca; se aceitarmos medo, perderemos a nos mesmos."
    },
    {
      "en": "They promised jobs, they promised growth, they promised security; the result is doubt, the result is decline, the result is distrust.",
      "pt": "Eles prometeram empregos, prometeram crescimento, prometeram seguranca; o resultado e duvida, o resultado e queda, o resultado e desconfianca."
    },
    {
      "en": "The question is not whether we can pay, the question is not whether we can wait, the question is whether we can live without justice.",
      "pt": "A questao nao e se podemos pagar, a questao nao e se podemos esperar, a questao e se podemos viver sem justica."
    },
    {
      "en": "We honor the past, we question the present, we shape the future; although progress brings tension, injustice brings ruin.",
      "pt": "Honramos o passado, questionamos o presente, moldamos o futuro; embora o progresso traga tensao, a injustica traz ruina."
    },
    {
      "en": "A leader who listens may be slow; a leader who ignores may be swift; a leader who serves is worthy.",
      "pt": "Um lider que ouve pode ser lento; um lider que ignora pode ser rapido; um lider que serve e digno."
    },
    {
      "en": "We reject fear, we reject division, we reject despair; we choose courage, we choose unity, we choose action.",
      "pt": "Rejeitamos o medo, rejeitamos a divisao, rejeitamos o desespero; escolhemos a coragem, escolhemos a unidade, escolhemos a acao."
    },
    {
      "en": "The evidence is strong, the need is urgent, the delay is unacceptable; although reform is difficult, refusal is dangerous.",
      "pt": "A evidencia e forte, a necessidade e urgente, o atraso e inaceitavel; embora a reforma seja dificil, a recusa e perigosa."
    },
    {
      "en": "Not with anger, not with revenge, not with panic; with reason, with restraint, with resolve.",
      "pt": "Nao com raiva, nao com vinganca, nao com panico; com razao, com controle, com determinacao."
    },
    {
      "en": "The market may correct, the public may protest, the opposition may attack; the commitment to safety must not waver.",
      "pt": "O mercado pode corrigir, o publico pode protestar, a oposicao pode atacar; o compromisso com a seguranca nao deve vacilar."
    }
  ],
  "diaadia": [
    {
      "contexto": "No trabalho, voce precisa justificar uma decisao impopular.",
      "en": "We do not choose this path lightly, we do not choose this path blindly, we choose this path responsibly; although the cost is real, the cost of inaction is higher.",
      "pt": "Nao escolhemos esse caminho de forma leve, nao escolhemos esse caminho de forma cega, escolhemos esse caminho de forma responsavel; embora o custo seja real, o custo da inacao e maior."
    },
    {
      "contexto": "Na viagem, voce convence o grupo a mudar o roteiro.",
      "en": "The old plan is safe, the new plan is bold, the final plan is better; while comfort matters, opportunity matters more.",
      "pt": "O plano antigo e seguro, o novo plano e ousado, o plano final e melhor; enquanto o conforto importa, a oportunidade importa mais."
    },
    {
      "contexto": "No WhatsApp, voce responde a uma critica com calma.",
      "en": "I hear the concern, I respect the doubt, I answer the question; although speed is important, clarity is essential.",
      "pt": "Eu ouco a preocupacao, eu respeito a duvida, eu respondo a pergunta; embora a velocidade seja importante, a clareza e essencial."
    },
    {
      "contexto": "Na reuniao, voce fecha um acordo com um cliente.",
      "en": "We offer service, we offer value, we offer trust; while price is a factor, partnership is the foundation.",
      "pt": "Oferecemos servico, oferecemos valor, oferecemos confianca; enquanto o preco e um fator, a parceria e a base."
    },
    {
      "contexto": "Nas compras, voce defende um investimento maior.",
      "en": "The cheaper option saves money, the better option saves time, the best option saves risk; although the price is higher, the total cost is lower.",
      "pt": "A opcao mais barata economiza dinheiro, a melhor opcao economiza tempo, a melhor opcao economiza risco; embora o preco seja maior, o custo total e menor."
    },
    {
      "contexto": "Na area de saude, voce explica por que a mudanca de protocolo e necessaria.",
      "en": "We do not change without reason, we do not change without data, we do not change without care; although the old protocol was familiar, the new protocol is safer.",
      "pt": "Nao mudamos sem razao, nao mudamos sem dados, nao mudamos sem cuidado; embora o protocolo antigo fosse familiar, o novo protocolo e mais seguro."
    },
    {
      "contexto": "No estudo, voce defende uma tese contra um argumento comum.",
      "en": "The common view is simple, the common view is popular, the common view is wrong; while familiarity feels true, evidence feels better.",
      "pt": "A visao comum e simples, a visao comum e popular, a visao comum e errada; enquanto a familiaridade parece verdadeira, a evidencia parece melhor."
    }
  ],
  "vocabulario": [
    {
      "en": "anaphora",
      "pt": "repeticao no inicio da frase",
      "exemplo": "We demand fairness, we demand truth, we demand change."
    },
    {
      "en": "antithesis",
      "pt": "contraste entre duas ideias",
      "exemplo": "The old system protected the few; the new system should protect the many."
    },
    {
      "en": "concessive framing",
      "pt": "enquadramento que admite um ponto contrario",
      "exemplo": "Although reform is difficult, refusal is dangerous."
    },
    {
      "en": "persuasion",
      "pt": "acao de convencer",
      "exemplo": "Strong rhetoric supports calm persuasion."
    },
    {
      "en": "argument",
      "pt": "conjunto de razoes",
      "exemplo": "A controlled argument needs evidence and balance."
    },
    {
      "en": "synthesis",
      "pt": "uniao de partes em uma ideia",
      "exemplo": "Rhetorical synthesis combines rhythm, contrast, and concession."
    },
    {
      "en": "evidence",
      "pt": "prova ou base",
      "exemplo": "The evidence is strong, the need is urgent."
    },
    {
      "en": "counterargument",
      "pt": "argumento contrario",
      "exemplo": "A good speaker answers a counterargument with respect."
    },
    {
      "en": "dignity",
      "pt": "valor humano",
      "exemplo": "We promise dignity, and that promise is stronger than fear."
    },
    {
      "en": "responsibility",
      "pt": "dever de agir com cuidado",
      "exemplo": "We choose this path responsibly."
    },
    {
      "en": "urgency",
      "pt": "sensacao de que algo precisa ser feito agora",
      "exemplo": "The need is urgent, but panic is not the answer."
    },
    {
      "en": "restraint",
      "pt": "controle ao falar",
      "exemplo": "With reason, with restraint, with resolve."
    }
  ],
  "erros": [
    {
      "errado": "We must build trust, we must speak clearly, we must act now, although doubt exists, we will win. (Precisamos construir credibilidade, falar com clareza, agir agora, embora exista medo, venceremos.)",
      "certo": "We must build trust, we must speak clearly, and we must act now. Although doubt exists, we will win. (Precisamos construir credibilidade, falar com clareza e agir agora. Embora exista medo, venceremos.)",
      "porque": "Too many devices in one sentence make the argument feel crowded. A controlled synthesis gives each device a clear place and a clear purpose."
    },
    {
      "errado": "We must build trust, we need clear communication, and we are acting now. (Precisamos construir credibilidade, precisamos de linguagem clara e estamos agindo agora.)",
      "certo": "We must build trust, we must clarify communication, and we must act now. (Precisamos construir credibilidade, precisamos esclarecer a linguagem e precisamos agir agora.)",
      "porque": "Anaphora depends on parallel grammar. If the repeated structure changes, the rhythm loses force."
    },
    {
      "errado": "We must choose integrity, not money. (Precisamos escolher integridade, nao dinheiro.)",
      "certo": "We must choose integrity, not convenience. (Precisamos escolher integridade, nao facilidade.)",
      "porque": "Antithesis needs a real opposition between the two terms. A weak contrast creates a false choice and sounds illogical."
    },
    {
      "errado": "Despite we lack data, the plan is strong. (Apesar de nao termos dados, o plano e forte.)",
      "certo": "Although we lack data, the plan is strong. (Embora nao tenhamos dados, o plano e forte.)",
      "porque": "Despite requires a noun or a gerund, not a full clause. Although introduces a subject and verb clause correctly."
    },
    {
      "errado": "We must act because trust is important, although some risks are high. (Precisamos agir porque a credibilidade e importante, embora alguns riscos sejam altos.)",
      "certo": "Although some risks are high, we must act because trust is important. (Embora alguns riscos sejam altos, precisamos agir porque a credibilidade e importante.)",
      "porque": "If the concession ends the sentence, the listener remembers the limitation. A strong synthesis places the main claim at the end or repeats it after the concession."
    },
    {
      "errado": "We must speak, we must speak, we must speak. (Precisamos falar, precisamos falar, precisamos falar.)",
      "certo": "We must speak to inform, we must speak to persuade, and we must speak to protect. (Precisamos falar para informar, precisamos falar para persuadir e precisamos falar para proteger.)",
      "porque": "Anaphora becomes persuasive only when each repetition adds a new step. If the repeated phrase says the same idea, the audience loses interest."
    },
    {
      "errado": "Not only we must speak, but also we must act. (Nao apenas precisamos falar, mas precisamos agir.)",
      "certo": "Not only must we speak, but we must also act. (Nao apenas devemos falar, mas devemos agir.)",
      "porque": "Portuguese word order can produce an English sentence that sounds flat. Advanced rhetorical English often moves the auxiliary verb after not only for emphasis."
    }
  ],
  "contraste": "Rhetorical synthesis uses anaphora to build momentum, antithesis to sharpen choice, and concession to show fairness. Antithesis alone only presents a contrast. Concession alone only admits a limitation. Synthesis combines these moves so the final claim sounds stronger.",
  "pronuncia": "Anaphora creates rhythm by repeating the same stress pattern at the start of each clause. Antithesis needs a short pause between opposite ideas to make the contrast audible. Concessive framing should use a softer tone on the concession and a firm tone on the main claim.",
  "resumo": [
    "Repeat the opening phrase with parallel grammar.",
    "Oppose two clear ideas with antithesis.",
    "Admit a limitation with a concessive clause.",
    "Return to the main claim with stronger stress."
  ],
  "checklist": [
    "Is the repeated phrase grammatically parallel in every clause?",
    "Does the antithesis compare ideas that are truly opposite?",
    "Is the concession short enough to support the main claim?",
    "Does the final statement return to the strongest point?",
    "Does the sentence sound controlled when you read it aloud?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000810';

commit;
