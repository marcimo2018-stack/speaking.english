begin;

update public.lessons set teach_content = $aula${
  "objetivo": "The lesson teaches C2 writers to organize complex arguments with high-register discourse markers. It explains how to use notwithstanding, albeit, therein and hereby with formal cohesion. Students will practice selecting the right marker for concession, contrast, reference and declaration.",
  "situacao": "A legal team reviews a contract after a supplier reports a delay. The manager wants a memo that sounds formal, precise and calm. The memo must admit a problem, state a limitation and declare a decision. It should use high-register markers instead of informal connectors. The team needs English text with clear cohesion for Brazilian readers.",
  "regra": "Notwithstanding introduces a concession and often means despite something. In Portuguese it can sound like apesar de or nao obstante. Albeit adds a modest contrast and usually follows a statement, like although or though. In Portuguese it can sound like embora, ainda que or se bem que. Therein points inside a text, place or situation, like in that respect or there. In Portuguese it can sound like nesse ponto, ali or nisso. Hereby announces that a formal act happens through this document or statement. In Portuguese it can sound like por meio deste or pelo presente.",
  "formula": "The formula is high-register marker plus a noun phrase, adjective, clause or formal verb, followed by the main statement. Use notwithstanding with a noun phrase or clause to show concession. Use albeit with an adjective, adverb or short clause to add contrast. Use therein to refer inside a text or situation, and hereby to announce a formal act.",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "First decide what relationship the sentence needs. Use notwithstanding for concession, albeit for contrast, therein for reference and hereby for formal declaration. Then choose the word that matches the function, not the word that sounds most impressive."
    },
    {
      "titulo": "afirmativa",
      "texto": "Write an affirmative sentence with the marker before or after the main idea. For example, notwithstanding the delay, the delivery remains possible, and in Portuguese: apesar do atraso, a entrega ainda e possivel. Another example, the plan is sound, albeit expensive, and in Portuguese: o plano e solido, embora caro."
    },
    {
      "titulo": "negativa",
      "texto": "Use the marker with a negative noun phrase or a negative adjective to keep the tone formal. For example, notwithstanding the absence of proof, the committee continues the review, and in Portuguese: apesar da ausencia de prova, o comite continua a revisao. Another example, the offer is acceptable, albeit not profitable, and in Portuguese: a oferta e aceitavel, embora nao lucrativa."
    },
    {
      "titulo": "pergunta",
      "texto": "Form a question when you need to check whether a marker fits the sentence. For example, does the clause contain a limitation, and therein lies the risk, and in Portuguese: a clausula contem uma limitacao, e nesse ponto esta o risco. Another example, does this letter hereby notify the client, and in Portuguese: esta carta notifica por meio desta o cliente."
    },
    {
      "titulo": "resposta curta",
      "texto": "Answer with a short formal reply that repeats the key marker or reference. For example, yes, the risk is noted therein, and in Portuguese: sim, o risco esta ali. Another example, no, the board does not hereby approve the contract, and in Portuguese: nao, o conselho nao aprova por meio deste o contrato."
    }
  ],
  "tabela": {
    "colunas": [
      "marker",
      "function",
      "english example",
      "portuguese translation",
      "common error"
    ],
    "linhas": [
      [
        "notwithstanding",
        "It marks concession. It can mean despite something.",
        "Notwithstanding the delay, the delivery remains possible. The contract is valid notwithstanding its defects.",
        "Apesar do atraso, a entrega ainda e possivel. O contrato e valido apesar dos defeitos.",
        "Do not use it as a verb. Do not confuse it with nevertheless."
      ],
      [
        "albeit",
        "It marks contrast. It often adds a small limitation.",
        "The plan is sound, albeit expensive. The offer is acceptable, albeit not profitable.",
        "O plano e solido, embora caro. A oferta e aceitavel, embora nao lucrativa.",
        "Do not start a sentence with it in casual speech. Do not use it as a full connector."
      ],
      [
        "therein",
        "It refers inside a text or place. It means there or in that respect.",
        "The clause contains a limitation, and therein lies the risk. The report has errors, and therein lies the main concern.",
        "A clausula contem uma limitacao, e nesse ponto esta o risco. O relatorio tem erros, e ali esta a principal preocupacao.",
        "Do not use it for a person. Do not replace it with here."
      ],
      [
        "hereby",
        "It announces a formal act. It means by this document or statement.",
        "The board hereby approves the contract. I hereby notify you of the decision.",
        "O conselho aprova por meio deste o contrato. Eu notifico por meio desta a decisao.",
        "Do not use it in informal messages. Do not confuse it with therefore."
      ],
      [
        "formal cohesion",
        "It links complex ideas without casual connectors. It helps legal and academic texts.",
        "Notwithstanding the delay, the plan is sound, albeit expensive. The risk is noted therein, and the board hereby approves the memo.",
        "Apesar do atraso, o plano e solido, embora caro. O risco esta ali, e o conselho aprova por meio deste o memorando.",
        "Do not stack markers without need. Do not sacrifice clarity for style."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "Notwithstanding means despite. Notwithstanding the heavy rain, the ceremony continued on schedule.",
      "pt": "Notwithstanding significa apesar de. Apesar da chuva forte, a cerimonia continuou no horario."
    },
    {
      "en": "Albeit means although in a formal style. The proposal was accepted, albeit with minor changes.",
      "pt": "Albeit significa embora em estilo formal. A proposta foi aceita, embora com pequenas mudancas."
    },
    {
      "en": "Hereby means by this document or act. I hereby certify that the report is complete and accurate.",
      "pt": "Hereby significa por meio deste documento ou ato. Eu por meio deste certifico que o relatorio esta completo e exato."
    },
    {
      "en": "Therein means in that place or document. The contract contains clauses, and the obligations therein are binding.",
      "pt": "Therein significa nesse lugar ou documento. O contrato contem clausulas, e as obrigacoes nele sao vinculantes."
    },
    {
      "en": "Notwithstanding can begin a formal concession. Notwithstanding the delay, the product launch remains feasible.",
      "pt": "Notwithstanding pode iniciar uma concessao formal. Apesar do atraso, o lancamento do produto ainda e viavel."
    },
    {
      "en": "Albeit usually modifies an adjective or adverb. The software update is useful, albeit slightly complicated.",
      "pt": "Albeit normalmente modifica um adjetivo ou adverbio. A atualizacao do software e util, embora um pouco complicada."
    },
    {
      "en": "Hereby is common in official declarations. I hereby resign from my position, effective at the end of the month.",
      "pt": "Hereby e comum em declaracoes oficiais. Eu por meio deste renuncio ao meu cargo, com efeito no fim do mes."
    },
    {
      "en": "Therein refers to what is inside a text. The policy is clear, and the exceptions therein are limited.",
      "pt": "Therein se refere ao que esta dentro de um texto. A politica e clara, e as excecoes nela sao limitadas."
    },
    {
      "en": "Notwithstanding shows contrast without losing formality. Notwithstanding the budget cut, the research team kept its quality.",
      "pt": "Notwithstanding mostra contraste sem perder formalidade. Apesar do corte no orcamento, a equipe de pesquisa manteve a qualidade."
    },
    {
      "en": "Albeit can make a sentence more concise. The plan is sound, albeit expensive.",
      "pt": "Albeit pode deixar a frase mais concisa. O plano e bom, embora caro."
    },
    {
      "en": "Hereby introduces a performative act. I hereby confirm that the payment has been received.",
      "pt": "Hereby introduz um ato performativo. Eu por meio deste confirmo que o pagamento foi recebido."
    },
    {
      "en": "Therein can replace the phrase in that document. The document explains risks, and the warnings therein are important.",
      "pt": "Therein pode substituir a frase nesse documento. O documento explica riscos, e os avisos nele sao importantes."
    },
    {
      "en": "Notwithstanding is more formal than despite. Notwithstanding the criticism, the director did not change the strategy.",
      "pt": "Notwithstanding e mais formal que despite. Apesar da critica, o diretor nao mudou a estrategia."
    },
    {
      "en": "Albeit often follows a comma. The offer is attractive, albeit short term.",
      "pt": "Albeit normalmente vem depois de uma virgula. A oferta e atraente, embora de curto prazo."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "I hereby submit the final report for your review. The appendix contains raw data, and the errors therein are marked in red.",
      "pt": "Eu por meio deste envio o relatorio final para sua revisao. O anexo contem dados brutos, e os erros nele estao marcados em vermelho."
    },
    {
      "contexto": "viagem",
      "en": "Notwithstanding the flight delay, the hotel reservation remains valid. I attached the itinerary, and the new arrival time therein is 21h.",
      "pt": "Apesar do atraso do voo, a reserva do hotel continua boa. Eu anexei o itinerario, e o novo horario de chegada nele e 21h."
    },
    {
      "contexto": "WhatsApp",
      "en": "Notwithstanding the short message, the legal point is clear. I hereby confirm that we agreed on the price.",
      "pt": "Apesar da mensagem curta, o ponto legal esta claro. Eu por meio deste confirmo que concordamos com o preco."
    },
    {
      "contexto": "reuniao",
      "en": "The proposal was approved, albeit with a condition. I hereby record that the finance team must approve the final cost.",
      "pt": "A proposta foi aprovada, embora com uma condicao. Eu por meio deste registro que a equipe de financas deve aprovar o custo final."
    },
    {
      "contexto": "compras",
      "en": "Notwithstanding the discount, the product still seems expensive. The receipt contains warranty terms, and the limitations therein are important.",
      "pt": "Apesar do desconto, o produto ainda parece caro. O recibo contem termos da garantia, e as limitacoes nele sao importantes."
    },
    {
      "contexto": "saude",
      "en": "I hereby request a medical certificate for my absence. The diagnosis is mild, albeit annoying for the patient.",
      "pt": "Eu por meio deste solicito um atestado medico para minha ausencia. O diagnostico e leve, embora irritante para o paciente."
    },
    {
      "contexto": "estudo",
      "en": "Notwithstanding the difficulty of the topic, the student produced a clear essay. The bibliography is rich, and the citations therein follow the required format.",
      "pt": "Apesar da dificuldade do topico, o aluno produziu um ensaio claro. A bibliografia e rica, e as citacoes nele seguem o formato exigido."
    }
  ],
  "vocabulario": [
    {
      "en": "notwithstanding",
      "pt": "apesar de",
      "exemplo": "Notwithstanding the delay, we finished the task. The client accepted the result."
    },
    {
      "en": "albeit",
      "pt": "embora",
      "exemplo": "The update is useful, albeit slow. We will test it again tomorrow."
    },
    {
      "en": "therein",
      "pt": "nele, nessa questao",
      "exemplo": "The agreement lists fees, and the terms therein are binding. Please read them before signing."
    },
    {
      "en": "hereby",
      "pt": "por meio deste",
      "exemplo": "I hereby approve the purchase. The team may proceed today."
    },
    {
      "en": "nevertheless",
      "pt": "no entanto",
      "exemplo": "The budget is small. Nevertheless, we can deliver a simple version."
    },
    {
      "en": "nonetheless",
      "pt": "mesmo assim",
      "exemplo": "The data are incomplete. Nonetheless, the conclusion is reasonable."
    },
    {
      "en": "furthermore",
      "pt": "alem disso",
      "exemplo": "The plan saves time. Furthermore, it reduces human error."
    },
    {
      "en": "moreover",
      "pt": "mais ainda",
      "exemplo": "The method is safe. Moreover, it is easy to teach."
    },
    {
      "en": "however",
      "pt": "porem",
      "exemplo": "The result is clear. However, we need more evidence."
    },
    {
      "en": "therefore",
      "pt": "portanto",
      "exemplo": "The rule is strict. Therefore, we must follow it."
    },
    {
      "en": "hence",
      "pt": "por isso",
      "exemplo": "The server failed. Hence, the backup was activated."
    },
    {
      "en": "thus",
      "pt": "dessa forma",
      "exemplo": "We reviewed the risk. Thus, we chose a safer option."
    }
  ],
  "erros": [
    {
      "errado": "The deal failed notwithstanding the buyer did not pay. Em portugues, a frase tenta dizer que o negocio falhou apesar de o comprador nao pagar.",
      "certo": "The deal failed notwithstanding the nonpayment of the buyer. Em portugues, a frase significa que o negocio falhou apesar da falta de pagamento.",
      "porque": "Notwithstanding is a preposition or an adverb, not a conjunction. Use it before a noun phrase or after a semicolon."
    },
    {
      "errado": "The report was clear albeit it was late. Em portugues, a frase tenta dizer que o relatorio foi claro, mas estava atrasado.",
      "certo": "The report was clear, albeit late. Em portugues, a frase significa que o relatorio foi claro, embora atrasado.",
      "porque": "Albeit is a formal concessive marker. It usually links an adjective, a noun, or a short phrase, not a full clause."
    },
    {
      "errado": "I hereby am sending the signed document. Em portugues, a frase tenta dizer que eu estou enviando o documento assinado.",
      "certo": "I hereby send the signed document. Em portugues, a frase significa que eu envio o documento assinado.",
      "porque": "Hereby modifies the main action of the sentence. Place it before the base verb or the main verb form."
    },
    {
      "errado": "Rio is a nice city and therein is beautiful. Em portugues, a frase tenta dizer que a cidade do Rio parece bonita.",
      "certo": "The report explains the delay, and therein lies the main problem. Em portugues, a frase significa que o problema central fica no relatorio.",
      "porque": "Therein means in that place, document, or matter. Use it in formal writing to refer to something already named."
    },
    {
      "errado": "The policy was helpful, albeit, costly. Em portugues, a frase tenta dizer que a medida foi boa, mas cara.",
      "certo": "The policy was helpful, albeit costly. Em portugues, a frase significa que a medida foi boa, embora cara.",
      "porque": "Albeit is not a parenthetical marker. Do not place a comma after it."
    },
    {
      "errado": "Hi friend, I hereby want to say that the pizza is good. Em portugues, a frase tenta dizer que a pizza parece boa.",
      "certo": "I hereby notify you that the agreement is ready. Em portugues, a frase significa que o contrato fica pronto.",
      "porque": "High register markers sound stiff in casual speech. Use them in legal, academic, or official texts."
    },
    {
      "errado": "The client refused the terms, therein we lost the deal. Em portugues, a frase tenta dizer que o cliente recusou os termos e por isso perdemos o acordo.",
      "certo": "The client refused the terms, and therein lay the core problem. Em portugues, a frase significa que o problema central estava nos termos.",
      "porque": "Therein does not mean therefore or because. It means in that matter or in that document."
    }
  ],
  "contraste": "Albeit is a formal concessive marker, while although is a common concessive conjunction. Although can introduce a full clause with a subject and a verb. Albeit usually introduces an adjective, a noun, or a compact phrase. Therefore, use although for longer clauses and albeit for brief concessions.",
  "pronuncia": "Notwithstanding has stress on the last syllable, and the final ing sounds like a soft nasal ending. Albeit has two syllables, with a short first sound and a clear final T. Herein and therein use a rising stress pattern, and the H is pronounced in formal speech.",
  "resumo": [
    "Use notwithstanding with a noun phrase. It is formal and written.",
    "Use albeit with a short concession. It is not a full conjunction.",
    "Use hereby before a formal action verb. It sounds official.",
    "Use therein to refer to a document or matter. It is not a casual connector."
  ],
  "checklist": [
    "Did you place notwithstanding before a noun phrase? Check whether it acts as a preposition.",
    "Did you use albeit with a short adjective or noun? Avoid a full clause after it.",
    "Did you put hereby before a formal action verb? Check the register of the sentence.",
    "Did you use therein to refer to a document or matter? Avoid using it to mean therefore.",
    "Did you keep the tone formal and precise? Remove these markers from casual speech."
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000802';

update public.lessons set teach_content = $aula${
  "objetivo": "The student will identify advanced fronting and inversion beyond negative adverbials. The student will compare ordinary word order with marked word order. The student will write sentences that place important information first. The student will use the pattern to control emphasis and rhythm at C2 level.",
  "situacao": "A Brazilian student reads a news article and sees a sentence that begins with a place phrase. The normal sentence would begin with the subject, but the article moves the location first. The student notices that the verb appears before the subject after the fronted element. The student wants to use the same technique in an essay to make a point stronger. The teacher explains that fronting can highlight time, place, condition, or concession. The student practices rewriting neutral sentences with controlled clause structure.",
  "regra": "Advanced fronting moves a non subject element to the beginning of the clause so that it becomes the topic or focus. In English, ordinary order is subject verb object, but fronting creates subject verb inversion when the first element is an adverbial of place, direction, or condition. This structure is common in formal writing, journalism, storytelling, and rhetorical speech. In Portuguese, speakers often use word order and stress for emphasis, but the verb may stay in its normal position. For example, English says Never have I seen such a careful student, and Portuguese says Eu nunca vi um aluno muito cuidadoso. With simple fronting, English says On the table lies the report, and Portuguese says Sobre a mesa fica o documento. The key rule is that the verb comes before the subject only when the fronted element is not the subject and the verb is a linking verb or a verb of position or movement. With negative adverbials, the auxiliary comes before the subject, but advanced fronting often uses the main verb directly for literary effect. Students should avoid inversion when the fronted phrase is only a topic and not an adverbial that triggers inversion.",
  "formula": "Fronted element + verb or auxiliary + subject + rest of clause. For simple topic fronting without inversion: Fronted element + subject + verb + rest.",
  "passos": [
    {
      "titulo": "Choose the form",
      "texto": "Select a fronted element that carries the main information, such as a place, time, condition, or concession. Decide whether the sentence needs simple fronting without inversion or inversion with a verb or auxiliary. Check that the subject is not the element being moved, because subject fronting does not create inversion."
    },
    {
      "titulo": "Affirmative",
      "texto": "Write an affirmative sentence that begins with the fronted element and keeps the verb before the subject when inversion is required. Example: On the wall hung a large map. Translation: Na parede ficava um mapa grande."
    },
    {
      "titulo": "Negative",
      "texto": "Use a negative adverbial to create strong emphasis, then place the auxiliary before the subject. Example: Never have I seen such a careful student. Translation: Eu nunca vi um aluno muito cuidadoso."
    },
    {
      "titulo": "Question",
      "texto": "In questions, the auxiliary already comes before the subject, so fronting must be handled carefully. Example: Never have you seen such a careful student, a form that is rhetorical and very formal. Translation: Voce nunca viu um aluno muito cuidadoso?"
    },
    {
      "titulo": "Short answer",
      "texto": "Answer with a short form that confirms the fronted focus, not with a full repeated clause. Example: Yes, I have, or No, I have not. Translation: Sim, eu vi, ou Nao, eu nao vi."
    }
  ],
  "tabela": {
    "colunas": [
      "forma",
      "exemplo em ingles",
      "traducao em portugues",
      "efeito"
    ],
    "linhas": [
      [
        "This row shows place fronting. It moves a location phrase to the front.",
        "On the table lies the important document. The subject follows the verb after the fronted place. This is advanced fronting with inversion.",
        "Sobre a mesa fica o documento importante. O sujeito vem depois do verbo. Essa forma leva inversao.",
        "This creates a vivid image. It gives the location thematic prominence. It is common in literary and formal English."
      ],
      [
        "This row shows time fronting. It moves a time word to the front.",
        "Then came the final decision. The adverbial of time opens the clause. The verb comes before the subject.",
        "Entao veio a decisao final. O termo de tempo abre a frase. O verbo vem antes do sujeito.",
        "This gives the moment strong focus. It also creates narrative movement. It works well in storytelling and reports."
      ],
      [
        "This row shows condition fronting. It moves a conditional element to the front.",
        "Should you need help, please write to me. This fronted condition replaces if you need help. The auxiliary comes before the subject.",
        "Caso precise de ajuda, escreva para mim. Essa condicao substitui se voce precisa de ajuda. O auxiliar vem antes do sujeito.",
        "This makes the condition formal. It also puts the hypothetical situation first. It is useful in business writing."
      ],
      [
        "This row shows concession fronting. It moves a concessive element to the front.",
        "Much as I admire her work, I cannot agree. This fronted concession sets up contrast. The main clause follows the fronted element.",
        "Embora admire muito o trabalho dela, nao posso concordar. Essa concessao cria contraste. A frase principal vem depois do elemento frontal.",
        "This highlights the unexpected relationship. It also prepares the listener for the contrast. It is common in advanced argument."
      ],
      [
        "This row shows negative fronting. It moves a negative element to the front.",
        "Never have I seen such a careful student. This negative fronting uses auxiliary inversion. It is different from ordinary subject verb order.",
        "Eu nunca vi um aluno muito cuidadoso. A forma em ingles usa inversao com auxiliar. Ela difere da ordem normal do sujeito e verbo.",
        "This gives strong emphasis. It also marks the sentence as formal. It connects advanced fronting with negative inversion."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "Never have I seen such a careful report.",
      "pt": "Nunca vi um relatorio tao cuidadoso."
    },
    {
      "en": "Only after the audit did we find the error.",
      "pt": "Somente depois da auditoria encontramos o erro."
    },
    {
      "en": "On the table lay a sealed envelope.",
      "pt": "Sobre a mesa estava um envelope lacrado."
    },
    {
      "en": "Here comes the revised schedule.",
      "pt": "Aqui vem o cronograma revisado."
    },
    {
      "en": "Hard as he tried, he could not finish the task.",
      "pt": "Por mais que ele tentasse, nao conseguia concluir a tarefa."
    },
    {
      "en": "Had we known earlier, we would have avoided the delay.",
      "pt": "Se soubessemos antes, teriamos evitado o atraso."
    },
    {
      "en": "Were the client to request a refund, we would need approval.",
      "pt": "Caso o cliente pedisse um reembolso, precisariamos de aprovacao."
    },
    {
      "en": "No sooner had the meeting started than the power failed.",
      "pt": "Assim que a reuniao comecou, a energia falhou."
    },
    {
      "en": "So impressive was the proposal that the board approved it.",
      "pt": "A proposta era tao impressionante que o conselho aprovou."
    },
    {
      "en": "Neither did the manager explain the delay.",
      "pt": "O gerente tambem nao explicou o atraso."
    },
    {
      "en": "Down the street ran a lost dog.",
      "pt": "Pela rua correu um cachorro perdido."
    },
    {
      "en": "Difficult as the problem was, we solved it.",
      "pt": "Por mais dificil que o problema fosse, nos o resolvemos."
    },
    {
      "en": "So urgent was the email that I replied at once.",
      "pt": "O email era tao urgente que eu respondi na hora."
    },
    {
      "en": "Not until the invoice arrived did we understand the cost.",
      "pt": "Somente quando a fatura chegou entendemos o custo."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "Not until the client replied did we confirm the deadline.",
      "pt": "Somente quando o cliente respondeu confirmamos o prazo."
    },
    {
      "contexto": "viagem",
      "en": "Never have I missed a connecting flight so close to the gate.",
      "pt": "Nunca perdi uma conexao tao perto do portao."
    },
    {
      "contexto": "WhatsApp",
      "en": "So late was the message that I replied with an apology.",
      "pt": "A mensagem era tao atrasada que eu respondi com um pedido de desculpas."
    },
    {
      "contexto": "reuniao",
      "en": "Only after the presentation did the team discuss the budget.",
      "pt": "Somente depois da apresentacao a equipe discutiu o orcamento."
    },
    {
      "contexto": "compras",
      "en": "No sooner had I paid the bill than I noticed a mistake.",
      "pt": "Assim que paguei a conta, notei um erro."
    },
    {
      "contexto": "saude",
      "en": "Had the doctor warned me earlier, I would have changed my diet.",
      "pt": "Se o medico tivesse me avisado antes, eu teria mudado minha dieta."
    },
    {
      "contexto": "estudo",
      "en": "Hard as she studied, she could not remember every term.",
      "pt": "Por mais que ela estudasse, nao conseguia lembrar de cada termo."
    }
  ],
  "vocabulario": [
    {
      "en": "fronting",
      "pt": "antecipacao",
      "exemplo": "Fronting places a phrase before the subject for emphasis."
    },
    {
      "en": "inversion",
      "pt": "inversao",
      "exemplo": "Inversion changes the normal order of subject and verb."
    },
    {
      "en": "emphasis",
      "pt": "enfase",
      "exemplo": "So strange was the result that we repeated the test."
    },
    {
      "en": "clause",
      "pt": "clausula",
      "exemplo": "Had you asked, we would have helped."
    },
    {
      "en": "adverbial",
      "pt": "adverbio",
      "exemplo": "Never in my life have I seen that."
    },
    {
      "en": "conditional",
      "pt": "condicional",
      "exemplo": "Were it to rain, we would cancel the picnic."
    },
    {
      "en": "concessive",
      "pt": "concessivo",
      "exemplo": "Try as they might, they could not solve it."
    },
    {
      "en": "predicate",
      "pt": "predicado",
      "exemplo": "Difficult as the task was, we completed it."
    },
    {
      "en": "prepositional",
      "pt": "preposicional",
      "exemplo": "Under the chair slept a tired cat."
    },
    {
      "en": "subject",
      "pt": "sujeito",
      "exemplo": "On the wall hung an old map."
    },
    {
      "en": "verb",
      "pt": "verbo",
      "exemplo": "Here stands the final decision."
    },
    {
      "en": "word order",
      "pt": "ordem das palavras",
      "exemplo": "Only then did she understand the truth."
    }
  ],
  "erros": [
    {
      "errado": "Only then he understood the problem. Entao ele entendeu o problema.",
      "certo": "Only then did he understand the problem. Entao ele entendeu o problema.",
      "porque": "Brazilians often place the adverbial first but keep normal word order. In C2 English, fronting only, never, seldom, or not until can require auxiliary inversion. If no auxiliary exists, add do, does, or did."
    },
    {
      "errado": "Then came he after the meeting. Entao ele veio depois da reuniao.",
      "certo": "Then he came after the meeting. Entao ele veio depois da reuniao.",
      "porque": "Brazilians may copy noun inversion and use it with pronouns. Advanced English usually keeps pronoun subjects in normal order after fronted adverbials. Use inversion with noun subjects only when the verb is come, go, remain, or similar."
    },
    {
      "errado": "A gift did I give him last year. Um presente eu dei para ele no ano passado.",
      "certo": "A gift I gave him last year. Um presente eu dei para ele no ano passado.",
      "porque": "Object fronting can mark contrast without auxiliary inversion. Brazilians may add did because they treat any fronting as a trigger for inversion. Keep the subject and verb together after a fronted object unless a negative adverbial forces inversion."
    },
    {
      "errado": "Not only he can help us, but he also can pay the cost. Ele nao so pode ajudar, mas tambem pode pagar.",
      "certo": "Not only can he help us, but he can also pay the cost. Ele nao so pode ajudar, mas tambem pode pagar.",
      "porque": "Brazilians often keep the subject before the modal after not only. Correct C2 structure moves the modal before the subject in the first clause. The second clause usually stays normal, but the focus must remain parallel."
    },
    {
      "errado": "Had I knew the truth, I would not come. Se eu soubesse a verdade, nao viria.",
      "certo": "Had I known the truth, I would not have come. Se eu soubesse a verdade, nao teria vindo.",
      "porque": "Conditional inversion drops if and moves had, were, or should before the subject. Brazilians may keep the wrong verb form after had. Use the past participle known after had, and match the result clause to the time frame."
    },
    {
      "errado": "Here comes the reports for this month. Aqui vem os relatorios deste mes.",
      "certo": "Here come the reports for this month. Aqui chegam os relatorios deste mes.",
      "porque": "Brazilians may match the verb with here or think the verb must stay singular. In here and there inversions, the real subject follows the verb and controls agreement. Use come with plural subjects and comes with singular subjects."
    },
    {
      "errado": "Not until he arrived did he not leave. Ele nao saiu ate que chegou.",
      "certo": "Not until he arrived did he leave. Ele nao saiu ate que chegou.",
      "porque": "The fronted phrase not until already carries the negative meaning. Brazilians may add not after the auxiliary because the original sentence contains not. Once not until is fronted, the main clause uses affirmative auxiliary inversion."
    }
  ],
  "contraste": "Fronting moves an element to the start of a clause for theme or contrast. Inversion changes the order of the subject and the auxiliary. A cleft sentence uses it is or what to create focus without moving a negative adverbial. A simple fronted adverbial without a negative or restrictive trigger keeps normal order.",
  "pronuncia": "Fronted elements often receive strong stress before a short pause. Inversion creates a marked rhythm that helps the listener notice the auxiliary. Speakers should not add extra stress to the subject after the auxiliary.",
  "resumo": [
    "Front the theme first. Invert only when required.",
    "Keep pronouns normal. Use object fronting without inversion.",
    "Check conditional forms. Use had with the past participle.",
    "Match the verb with the real subject. Mark emphasis with stress."
  ],
  "checklist": [
    "Did you choose the fronted element for theme or contrast? Did you avoid fronting ordinary information?",
    "Did you invert the auxiliary after a negative trigger? Did you add do support when no auxiliary existed?",
    "Did you keep pronoun subjects in normal order? Did you use object fronting without unnecessary inversion?",
    "Did you use had with the past participle in conditional inversion? Did you keep the result clause in the correct time frame?",
    "Did you match the verb with the real subject after here or there? Did you stress the fronted element naturally?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000803';

update public.lessons set teach_content = $aula${
  "objetivo": "The goal is to choose words that match the exact argument. The learner will compare near synonyms that change responsibility, strength, or certainty. The learner will practice sentences that show the intended claim.",
  "situacao": "A student reads a paper about online learning. The student writes that the paper proves that grades improve. The teacher says that the paper only suggests a trend. The student needs a word that matches the claim. The word proves is too strong for this paper. The word suggests is safer and more precise.",
  "regra": "Lexical precision means the word must match the claim, not only the topic. In English, verbs such as prove, show, suggest, and imply create different arguments. Prove means strong evidence and a direct conclusion. Show means visible evidence, but it can be less absolute than prove. Suggest means a possible link, and it lowers certainty. Imply means the speaker does not say the claim directly. Portuguese also has differences, such as provar, mostrar, sugerir, and insinuar. However, insinuar can sound negative, so it does not always match imply. Choose the English word according to the evidence and the intended strength.",
  "formula": "The formula is exact verb plus evidence plus intended claim. First decide the strength of the evidence. Then choose a verb that carries that strength. Finally add a noun that names the argument, such as cause, effect, trend, or limit.",
  "passos": [
    {
      "titulo": "escolher forma",
      "texto": "Select the form that matches the claim, such as cause, effect, trend, or limit. Use prove for strong evidence and suggest for weak evidence. Add a clear object, such as a link, a risk, or a pattern."
    },
    {
      "titulo": "afirmativa",
      "texto": "The affirmative sentence names the evidence and the exact verb. The study shows a link between sleep and focus. The translation is o estudo mostra que sono e foco andam juntos."
    },
    {
      "titulo": "negativa",
      "texto": "The negative sentence denies the stronger claim without denying the topic. The data do not prove that one app causes better grades. The translation is os dados nao provam que um aplicativo causa notas melhores."
    },
    {
      "titulo": "pergunta",
      "texto": "The question asks the reader to identify the intended claim. Does the author prove a cause or only suggest a trend? The translation is o autor prova uma causa ou apenas sugere uma tendencia?"
    },
    {
      "titulo": "resposta curta",
      "texto": "The short answer repeats the exact verb and the claim. Yes, the author suggests a trend, not a cause. The translation is sim, o autor sugere uma tendencia, nao uma causa."
    }
  ],
  "tabela": {
    "colunas": [
      "English choice. It names the exact word.",
      "English example. It shows the claim.",
      "Portuguese translation. It gives the meaning.",
      "Argument change. It explains the effect."
    ],
    "linhas": [
      [
        "The choice is prove. It is a strong verb.",
        "The experiment proves the effect. The evidence is direct.",
        "O experimento prova o efeito. A evidencia parece direta.",
        "It states strong certainty. It demands direct evidence."
      ],
      [
        "The choice is show. It is a visible verb.",
        "The chart shows a trend. The chart is clear.",
        "O grafico mostra uma tendencia. A tendencia parece clara.",
        "It presents visible evidence. It is less absolute than prove."
      ],
      [
        "The choice is suggest. It is a cautious verb.",
        "The data suggest a risk. The risk is possible.",
        "Os dados sugerem um risco. O risco parece claro.",
        "It leaves room for doubt. It avoids a final conclusion."
      ],
      [
        "The choice is imply. It is an indirect verb.",
        "The author implies a motive. The motive is not stated.",
        "O autor implica um motivo. O autor nao diz o motivo.",
        "The claim is indirect. The reader must infer the idea."
      ],
      [
        "The choice is attribute. It is a causal verb.",
        "Researchers attribute the rise to policy. The policy is the source.",
        "Pesquisadores atribuem o aumento a politica. A politica parece a fonte.",
        "It assigns cause to a source. It makes responsibility explicit."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "If you assert a point, you present it as true. If you claim a point, you ask the reader to accept it. If you allege a point, you suggest a fault without proof.",
      "pt": "Se voce afirma um ponto, voce o apresenta como verdadeiro. Se voce alega um ponto, voce pede que o leitor aceite. Se voce acusa sem prova, voce sugere uma falta."
    },
    {
      "en": "If you argue a point, you give reasons for it. If you contend a point, you oppose another view. If you maintain a point, you keep the view over time.",
      "pt": "Se voce argumenta um ponto, voce da razoes para ele. Se voce sustenta contra outro ponto, voce enfrenta outra visao. Se voce mantem o ponto, voce guarda a visao ao longo do tempo."
    },
    {
      "en": "If you suggest a reading, you offer it as one option. If you imply a reading, you place it under the surface. If you hint at a reading, you leave it partial.",
      "pt": "Se voce sugere uma leitura, voce oferece como uma opcao. Se voce insinua uma leitura, voce coloca abaixo da superficie. Se voce indica de forma parcial, voce deixa a leitura incompleta."
    },
    {
      "en": "If you infer a meaning, you draw it from evidence. If you deduce a meaning, you follow a strict chain. If you conclude a meaning, you stop the chain with a final claim.",
      "pt": "Se voce infere um sentido, voce extrai da evidencia. Se voce deduz um sentido, voce segue uma cadeia rigida. Se voce conclui um sentido, voce encerra a cadeia com uma afirmacao final."
    },
    {
      "en": "If you assume a fact, you take it without proof. If you posit a fact, you set it for theory. If you presuppose a fact, you hide it before the argument.",
      "pt": "Se voce supoe um fato, voce aceita sem prova. Se voce coloca um fato para teoria, voce define a base. Se voce pressupoe um fato, voce esconde antes do argumento."
    },
    {
      "en": "If you submit an idea, you offer it for review. If you propose an idea, you invite action or choice. If you advance an idea, you push it into debate.",
      "pt": "Se voce apresenta uma ideia para revisao, voce pede avaliacao. Se voce propoe uma ideia, voce convida a acao ou escolha. Se voce avanca uma ideia, voce leva ao debate."
    },
    {
      "en": "If you insist on a point, you repeat it with force. If you contend for a point, you meet resistance. If you maintain a point, you show steady loyalty.",
      "pt": "Se voce insiste em um ponto, voce repete com forca. Se voce sustenta contra resistencia, voce enfrenta outro lado. Se voce mantem um ponto, voce mostra lealdade firme."
    },
    {
      "en": "If you state a result, you report it plainly. If you assert a result, you defend its truth. If you claim a result, you ask others to accept it.",
      "pt": "Se voce relata um resultado, voce apresenta de forma simples. Se voce afirma um resultado, voce defende a verdade dele. Se voce alega um resultado, voce pede que outros aceitem."
    },
    {
      "en": "If you accuse someone, you name the act. If you charge someone, you make the act formal. If you allege someone did it, you keep the proof open.",
      "pt": "Se voce acusa alguem, voce nomeia o ato. Se voce formaliza a acusacao, voce torna o ato oficial. Se voce alega que alguem fez, voce mantem a prova aberta."
    },
    {
      "en": "If you hypothesize a cause, you test a possible cause. If you posit a cause, you set it as a starting frame. If you theorize a cause, you build a wider system.",
      "pt": "Se voce cria uma hipotese de causa, voce testa uma causa possivel. Se voce coloca a causa como base, voce define o quadro inicial. Se voce teoriza uma causa, voce monta um sistema mais amplo."
    },
    {
      "en": "If you defend a view, you answer attacks. If you maintain a view, you keep it stable. If you argue a view, you show its reasons.",
      "pt": "Se voce defende uma visao, voce responde a ataques. Se voce mantem uma visao, voce guarda a estabilidade. Se voce argumenta uma visao, voce mostra as razoes."
    },
    {
      "en": "If you recommend a path, you advise it as best. If you suggest a path, you open a choice. If you propose a path, you ask for agreement.",
      "pt": "Se voce recomenda um caminho, voce aconselha como melhor. Se voce sugere um caminho, voce abre uma escolha. Se voce propoe um caminho, voce pede acordo."
    },
    {
      "en": "If you gather a meaning, you collect clues. If you infer a meaning, you use your mind on the clues. If you understand a meaning, you hold it as clear.",
      "pt": "Se voce junta um sentido, voce coleta pistas. Se voce infere um sentido, voce usa a mente nas pistas. Se voce entende um sentido, voce guarda como claro."
    },
    {
      "en": "If you assert a limit, you present it as fact. If you contend a limit, you place it in dispute. If you posit a limit, you use it as a model.",
      "pt": "Se voce afirma um limite, voce apresenta como fato. Se voce sustenta um limite em disputa, voce coloca contra outro ponto. Se voce coloca um limite como modelo, voce usa como base."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "In a work email, do not say the team failed if the schedule slipped. Say the timeline shifted if you want a neutral claim. Say the plan changed if you want shared responsibility.",
      "pt": "Em um e-mail de trabalho, nao diga que a equipe falhou se o cronograma atrasou. Diga que a linha do tempo mudou se quiser uma afirmacao neutra. Diga que o plano mudou se quiser dividir a responsabilidade."
    },
    {
      "contexto": "viagem",
      "en": "At the airport, say your flight is delayed, not your flight is lost. Delayed gives a temporary problem. Lost suggests the item is gone.",
      "pt": "No aeroporto, diga que o voo esta atrasado, nao que esta perdido. Atrasado mostra um problema temporario. Perdido sugere que o item sumiu."
    },
    {
      "contexto": "WhatsApp",
      "en": "In a quick message, say I am busy now, not I am unavailable forever. Busy leaves room for later. Unavailable sounds like a closed status.",
      "pt": "Em uma mensagem rapida, diga que esta ocupado agora, nao que esta indisponivel para sempre. Ocupado deixa espaco para depois. Indisponivel soa como um status fechado."
    },
    {
      "contexto": "reuniao",
      "en": "In a meeting, say the data is weak, not the data is wrong. Weak invites review. Wrong invites defense.",
      "pt": "Na reuniao, diga que os dados sao fracos, nao que sao errados. Fracos convida a revisao. Errados convida a defesa."
    },
    {
      "contexto": "compras",
      "en": "In shopping, say the item is defective if it does not work. Say the item is damaged if it looks hurt. Say the item is faulty if the cause is unclear.",
      "pt": "Nas compras, diga que o item esta com defeito se nao funciona. Diga que o item esta danificado se parece machucado. Diga que o item esta falho se a causa nao esta clara."
    },
    {
      "contexto": "saude",
      "en": "In health talk, say the pain is sharp for a clear type. Say the pain is strong for high intensity. Say the pain is severe for urgent risk.",
      "pt": "Na conversa de saude, diga que a dor e aguda para um tipo claro. Diga que a dor e forte para alta intensidade. Diga que a dor e grave para risco urgente."
    },
    {
      "contexto": "estudo",
      "en": "In a paper, say the evidence supports the idea, not the evidence proves the idea. Supports allows other views. Proves claims certainty.",
      "pt": "Em um artigo, diga que a evidencia apoia a ideia, nao que a evidencia prova a ideia. Apoia permite outras visoes. Prova afirma certeza."
    }
  ],
  "vocabulario": [
    {
      "en": "assert",
      "pt": "afirmar",
      "exemplo": "The author asserts that the model is sound. This word presents the model as a firm fact."
    },
    {
      "en": "claim",
      "pt": "alegar",
      "exemplo": "The study claims that sleep improves memory. This word asks the reader to accept the result."
    },
    {
      "en": "allege",
      "pt": "alegar sem prova",
      "exemplo": "The report alleges that the firm hid data. This word suggests a fault without final proof."
    },
    {
      "en": "contend",
      "pt": "sustentar contra",
      "exemplo": "The lawyer contends that the rule is unfair. This word marks a position in a dispute."
    },
    {
      "en": "maintain",
      "pt": "manter",
      "exemplo": "The team maintains that the method is valid. This word shows continued defense over time."
    },
    {
      "en": "posit",
      "pt": "supor como base",
      "exemplo": "The model posits that prices follow demand. This word sets a starting assumption for theory."
    },
    {
      "en": "submit",
      "pt": "apresentar",
      "exemplo": "The paper submits that context shapes meaning. This word offers an argument in formal style."
    },
    {
      "en": "suggest",
      "pt": "sugerir",
      "exemplo": "The data suggest a link between cost and quality. This word invites a possible reading."
    },
    {
      "en": "imply",
      "pt": "insinuar",
      "exemplo": "The sentence implies doubt about the plan. This word puts meaning under the surface."
    },
    {
      "en": "infer",
      "pt": "inferir",
      "exemplo": "The reader infers tension from the silence. This word marks a conclusion by the reader."
    },
    {
      "en": "deduce",
      "pt": "deduzir",
      "exemplo": "The analyst deduces risk from the trend. This word marks a step by step conclusion."
    },
    {
      "en": "presuppose",
      "pt": "pressupor",
      "exemplo": "The argument presupposes a stable market. This word hides a prior belief in the claim."
    }
  ],
  "erros": [
    {
      "errado": "The results prove the theory. Os resultados provam a teoria.",
      "certo": "The results support the theory. Os resultados apoiam a teoria.",
      "porque": "The verb prove states certainty. The verb support states evidence."
    },
    {
      "errado": "The reader implies that the data are weak. O leitor implica que os dados sao fracos.",
      "certo": "The reader infers that the data are weak. O leitor infere que os dados sao fracos.",
      "porque": "The verb imply belongs to the text. The verb infer belongs to the reader."
    },
    {
      "errado": "The report claims that the company cheated. O relatorio afirma que a empresa trapaceou.",
      "certo": "The report alleges that the company cheated. O relatorio alega que a empresa trapaceou.",
      "porque": "The verb claim states a position. The verb allege states an accusation without proof."
    },
    {
      "errado": "The graph shows that education causes higher income. O grafico mostra que a educacao causa renda maior.",
      "certo": "The graph shows that education correlates with higher income. O grafico mostra que a educacao se correlaciona com renda maior.",
      "porque": "The verb cause states direction. The verb correlate states association."
    },
    {
      "errado": "The law had a positive affect on health. A lei teve um afeto positivo na saude.",
      "certo": "The law had a positive effect on health. A lei teve um efeito positivo na saude.",
      "porque": "The noun effect names the result. The verb affect means to influence."
    },
    {
      "errado": "The difference is significant, so it matters in practice. A diferenca e significativa, entao importa na pratica.",
      "certo": "The difference is substantial, so it matters in practice. A diferenca e substancial, entao importa na pratica.",
      "porque": "The word significant can refer to statistics only. The word substantial means large enough to matter."
    },
    {
      "errado": "The government actually invests in education. O governo na verdade investe na educacao.",
      "certo": "The government currently invests in education. O governo atualmente investe na educacao.",
      "porque": "The word actually means in fact. The word currently means at the present time."
    }
  ],
  "contraste": "The structure that uses prove makes a certainty claim. The structure that uses support makes an evidence claim. The structure that uses cause makes a mechanism claim. The structure that uses correlate makes an association claim.",
  "pronuncia": "The word prove has a long vowel sound, so do not cut it short. The word support has two syllables, so place stress on the second syllable. The word correlate has four syllables, so keep a steady rhythm and stress the second syllable.",
  "resumo": [
    "Match the strength of the verb to the strength of the evidence.",
    "Use claim for a position and allege for an accusation.",
    "Use cause for direction and correlate for association.",
    "Check whether the reader or the text performs the action."
  ],
  "checklist": [
    "Does my verb match the strength of the evidence?",
    "Does my verb show direction or only association?",
    "Does my verb state a position or an accusation?",
    "Does my choice name a result or describe an action?",
    "Does the text or the reader perform the action?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000801';

update public.lessons set teach_content = $aula${
  "objetivo": "You will learn to use fixed subjunctive formulas for concession, distancing, and resolve. You will distinguish them from ordinary English verbs and from Portuguese subjunctive forms. You will deploy them in formal, literary, and diplomatic speech.",
  "situacao": "A senior diplomat speaks after a controversial decision. She says, Be that as it may, the treaty remains valid, que seja como for, o tratado ainda vale. A journalist asks if the minister will resign. She replies, Far be it from me to predict, longe esteja de mim predizer. The minister adds, Come what may, we will keep our promise, que venha o que vier, manteremos a promessa. Everyone hears a formal tone without aggressive emphasis.",
  "regra": "The formulaic subjunctive keeps old verb forms inside fixed expressions. It is not a normal grammar rule for new sentences. In English, the verb often appears as be, were, come, or a base form. In Portuguese, you can build many subjunctive clauses with que, se, para que, and verb endings. English freezes the form in set phrases. Use be that as it may for concession, far be it from me for distancing, and come what may for resolve. Use were it not for for a hypothetical cause. These formulas sound formal, literary, diplomatic, or archaic. They do not follow modern subject verb agreement.",
  "formula": "Use a frozen subjunctive clause before the main clause. The main clause carries the modern message. Keep the formula unchanged and separate it with a comma.",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "Choose a frozen formula before the main clause. For example, Be that as it may, we must continue, que seja como for, devemos continuar. Do not invent new subjunctive patterns."
    },
    {
      "titulo": "Afirmativa",
      "texto": "Use the formula in a positive statement. For example, Come what may, we will keep our promise, que venha o que vier, manteremos a promessa. The formula does not change for tense or person."
    },
    {
      "titulo": "Negativa",
      "texto": "Add negation after the formula or in the main clause. For example, Be that as it may, we do not accept the delay, que seja como for, nao aceitamos o atraso. The formula itself usually stays unchanged."
    },
    {
      "titulo": "Pergunta",
      "texto": "Turn the main clause into a question while keeping the formula. For example, Be that as it may, do they accept the terms, que seja como for, eles aceitam os termos? The formula still comes first and remains fixed."
    },
    {
      "titulo": "Resposta curta",
      "texto": "Answer with the formula and a short main clause. For example, Come what may, yes, que venha o que vier, sim. Use the full formula only when you want a formal tone."
    }
  ],
  "tabela": {
    "colunas": [
      "Formula",
      "Example",
      "Translation",
      "Function",
      "Caution"
    ],
    "linhas": [
      [
        "Be that as it may. It is a frozen concession formula.",
        "Be that as it may, the decision stands. It sounds formal and fixed.",
        "Que seja como for, a medida permanece. A frase soa formal.",
        "It signals concession. It admits a point without agreeing.",
        "Keep the formula fixed. Do not alter the verb form."
      ],
      [
        "Come what may. It is a frozen resolve formula.",
        "Come what may, we will keep our promise. It sounds strong and final.",
        "Que venha o que vier, manteremos a promessa. A frase soa firme.",
        "It signals resolve. It accepts risk without hesitation.",
        "Use it before the main clause. Do not add a subject after may."
      ],
      [
        "Far be it from me. It is a frozen distancing formula.",
        "Far be it from me to accuse the minister. It sounds polite and indirect.",
        "Longe esteja de mim acusar o ministro. A frase soa educada.",
        "It signals distancing. It denies the desire to blame.",
        "Use an infinitive after me. Do not make it a normal sentence."
      ],
      [
        "Were it not for. It is a frozen hypothetical cause formula.",
        "Were it not for your help, the project would fail. It sounds literary and formal.",
        "Se nao fosse pela sua ajuda, o projeto falharia. A frase soa culta.",
        "It signals a hypothetical cause. It gives credit to a factor.",
        "Use were for all persons. Do not use was in this formula."
      ],
      [
        "So be it. It is a frozen acceptance formula.",
        "So be it, we will accept the result. It sounds final and solemn.",
        "Que seja assim, aceitaremos o resultado. A frase soa solene.",
        "It signals acceptance. It closes a debate with resolve.",
        "Use it as a set phrase. Do not add extra words inside it."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "Formulaic subjunctive uses fixed phrases that preserve older grammar. It is common in formal, legal, and literary English. Learn it as a block, not as a free sentence.",
      "pt": "O subjuntivo formulaico usa frases fixas que preservam gramatica antiga. Ele e comum em ingles formal, juridico e literario. Aprenda como bloco, nao como frase livre."
    },
    {
      "en": "Be that as it may concedes a point while distancing the speaker from it. It is a frozen expression with the subjunctive form be. Example: Be that as it may, the policy still needs review.",
      "pt": "Be that as it may concede um ponto ao mesmo tempo que distancia o falante dele. E uma expressao congelada com a forma subjuntiva be. Exemplo: Be that as it may, a politica ainda precisa de revisao."
    },
    {
      "en": "Come what may expresses resolve and acceptance of any outcome. It is a fixed formula, so it does not change for tense or person. Example: Come what may, I am ready to defend the decision.",
      "pt": "Come what may express resolucao e aceitacao de qualquer resultado. E uma formula fixa, portanto nao muda por tempo ou pessoa. Exemplo: Come what may, estou pronto para defender a decisao."
    },
    {
      "en": "Suffice it to say introduces a brief summary while distancing the speaker from detail. It is formulaic and often appears in formal writing. Example: Suffice it to say, the contract is now void.",
      "pt": "Suffice it to say introduz um resumo curto enquanto distancia o falante do detalhe. E formulaico e aparece frequentemente em texto formal. Exemplo: Suffice it to say, o contrato esta agora nulo."
    },
    {
      "en": "Far be it from me softens an objection and creates polite distance. The verb be stays in the subjunctive form. Example: Far be it from me to question your expertise.",
      "pt": "Far be it from me suaviza uma objecao e cria distancia educada. O verbo be permanece na forma subjuntiva. Exemplo: Far be it from me questionar sua expertise."
    },
    {
      "en": "The formulas God forbid and heaven forbid express a wish that something will not happen. They are frozen optative formulas with older grammar. Example: God forbid that we miss the deadline.",
      "pt": "As formulas God forbid e heaven forbid expressam o desejo de que algo nao aconteca. Elas sao formulas optativas congeladas com gramatica antiga. Exemplo: God forbid que percamos o prazo."
    },
    {
      "en": "As it were signals that a term is approximate or figurative. It uses older subjunctive morphology in a fixed phrase. Example: The department is, as it were, a laboratory.",
      "pt": "As it were sinaliza que um termo e aproximado ou figurativo. Usa morfologia subjuntiva antiga em frase fixa. Exemplo: O departamento e, as it were, um laboratorio."
    },
    {
      "en": "The pattern whether it be rain or snow presents alternatives with formal concession. The phrase is frozen and often appears in speeches. Example: Whether it be rain or snow, the shipment will arrive.",
      "pt": "O padrao whether it be rain or snow apresenta alternativas com concessao formal. A frase e congelada e aparece frequentemente em discursos. Exemplo: Whether it be rain or snow, o envio chegara."
    },
    {
      "en": "The formula I suggest that he be is a mandative subjunctive used in formal requests. The main verb is present, but the subordinate verb remains be. Example: I suggest that he be invited to the meeting.",
      "pt": "A formula I suggest that he be e um subjuntivo mandativo usado em pedidos formais. O verbo principal esta no presente, mas o verbo subordinado permanece be. Exemplo: I suggest that he be convidado para a reuniao."
    },
    {
      "en": "If I were you is a counterfactual subjunctive formula. It distances the speaker from the imagined situation. Example: If I were you, I would review the clause before signing.",
      "pt": "If I were you e uma formula subjuntiva contrafactual. Distancia o falante da situacao imaginada. Exemplo: If I were you, eu revisaria a clausula antes de assinar."
    },
    {
      "en": "Lest means for fear that and often triggers the subjunctive in formal English. It is archaic in everyday speech, but useful in academic writing. Example: Lest the data be misread, add a clear note.",
      "pt": "Lest significa para que nao e frequentemente dispara o subjuntivo em ingles formal. E arcaico na fala cotidiana, mas util em texto academico. Exemplo: Lest the data be misread, adicione uma nota clara."
    },
    {
      "en": "May he rest expresses a wish and preserves the older subjunctive mood. It is fixed in religious or solemn language. Example: May the project succeed despite the risks.",
      "pt": "May he rest expressa um desejo e preserva o modo subjuntivo antigo. E fixo em linguagem religiosa ou solene. Exemplo: May the project succeed despite the risks. Que o projeto tenha sucesso apesar dos riscos."
    },
    {
      "en": "So be it signals acceptance after a decision is final. It is a frozen formula with the subjunctive be. Example: So be it, and we will proceed with the revised plan.",
      "pt": "So be it sinaliza aceitacao depois que a decisao e final. E uma formula congelada com o subjuntivo be. Exemplo: So be it, e seguiremos com o plano revisado."
    },
    {
      "en": "Long live the king is an inverted optative formula. It uses the subjunctive to express a wish for continuation. Example: Long live the partnership, even if it changes form.",
      "pt": "Long live the king e uma formula optativa invertida. Usa o subjuntivo para expressar desejo de continuidade. Exemplo: Long live the partnership, mesmo que ela mude de forma."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "In a performance review, use be that as it may to acknowledge a weakness and still support the promotion. It is a formal concession formula. Example: Be that as it may, I recommend that she lead the project.",
      "pt": "Em uma avaliacao de desempenho, use be that as it may para reconhecer uma fraqueza e ainda apoiar a promocao. E uma formula formal de concessao. Exemplo: Be that as it may, recomendo que ela lidere o projeto."
    },
    {
      "contexto": "viagem",
      "en": "At the airport, use come what may to express resolve after a delay. It is a frozen formula, so it does not need a full clause. Example: Come what may, I am ready to catch the next flight.",
      "pt": "No aeroporto, use come what may para expressar resolucao depois de um atraso. E uma formula congelada, portanto nao precisa de uma frase completa. Exemplo: Come what may, estou pronto para pegar o proximo voo."
    },
    {
      "contexto": "WhatsApp",
      "en": "In a casual message, use suffice it to say to summarize without detail. It sounds witty and slightly formal. Example: Suffice it to say, the plan worked.",
      "pt": "Em uma mensagem casual, use suffice it to say para resumir sem detalhe. Soa espirituoso e um pouco formal. Exemplo: Suffice it to say, o plano funcionou."
    },
    {
      "contexto": "reuniao",
      "en": "In a meeting, use the formula I suggest that he be to make a firm request. It uses the mandative subjunctive. Example: I suggest that he be assigned to the client account.",
      "pt": "Em uma reuniao, use a formula I suggest that he be para fazer um pedido firme. Usa o subjuntivo mandativo. Exemplo: I suggest that he be designado para a conta do cliente."
    },
    {
      "contexto": "compras",
      "en": "In customer service, use far be it from me to soften a complaint response. It creates distance without sounding rude. Example: Far be it from me to refuse a refund, but the policy is clear.",
      "pt": "Em atendimento ao cliente, use far be it from me para suavizar a resposta a uma reclamacao. Cria distancia sem soar rude. Exemplo: Far be it from me recusar um reembolso, mas a politica e clara."
    },
    {
      "contexto": "saude",
      "en": "In a medical note, use lest to warn about a risk in formal language. It is rare in speech, but clear in writing. Example: Lest the allergy be forgotten, list it in bold.",
      "pt": "Em uma nota medica, use lest para alertar sobre um risco em linguagem formal. E raro na fala, mas claro na escrita. Exemplo: Lest the allergy be forgotten, liste em negrito."
    },
    {
      "contexto": "estudo",
      "en": "In academic writing, use whether it be to present alternatives with elegance. It is a fixed concessive formula. Example: Whether it be theory or practice, the argument must be coherent.",
      "pt": "Em escrita academica, use whether it be para apresentar alternativas com elegancia. E uma formula concessiva fixa. Exemplo: Whether it be theory or practice, o argumento deve ser coerente."
    }
  ],
  "vocabulario": [
    {
      "en": "be that as it may",
      "pt": "seja como for",
      "exemplo": "Be that as it may, the policy still needs review. | Be that as it may, a politica ainda precisa de revisao."
    },
    {
      "en": "come what may",
      "pt": "custe o que custar",
      "exemplo": "Come what may, I am ready to defend the decision. | Come what may, estou pronto para defender a decisao."
    },
    {
      "en": "suffice it to say",
      "pt": "basta dizer",
      "exemplo": "Suffice it to say, the contract is now void. | Suffice it to say, o contrato esta agora nulo."
    },
    {
      "en": "far be it from me",
      "pt": "longe de mim",
      "exemplo": "Far be it from me to question your expertise. | Far be it from me questionar sua expertise."
    },
    {
      "en": "God forbid",
      "pt": "Deus me livre",
      "exemplo": "God forbid that we miss the deadline. | God forbid que percamos o prazo."
    },
    {
      "en": "heaven forbid",
      "pt": "livre Deus",
      "exemplo": "Heaven forbid that the flight be canceled. | Heaven forbid que o voo seja cancelado."
    },
    {
      "en": "as it were",
      "pt": "por assim dizer",
      "exemplo": "The department is, as it were, a laboratory. | O departamento e, as it were, um laboratorio."
    },
    {
      "en": "whether it be",
      "pt": "seja... seja",
      "exemplo": "Whether it be rain or snow, the shipment will arrive. | Whether it be rain or snow, o envio chegara."
    },
    {
      "en": "lest",
      "pt": "para que nao",
      "exemplo": "Lest the data be misread, add a clear note. | Lest the data be misread, adicione uma nota clara."
    },
    {
      "en": "so be it",
      "pt": "assim seja",
      "exemplo": "So be it, and we will proceed with the revised plan. | So be it, e seguiremos com o plano revisado."
    },
    {
      "en": "may",
      "pt": "que possa",
      "exemplo": "May the project succeed despite the risks. | Que o projeto tenha sucesso apesar dos riscos."
    },
    {
      "en": "be",
      "pt": "forma subjuntiva",
      "exemplo": "I insist that she be present. | Insisto que ela esteja presente."
    }
  ],
  "erros": [
    {
      "errado": "I suggest that he goes to the meeting | Eu sugiro que ele vai para a reuniao",
      "certo": "I suggest that he go to the meeting | Eu sugiro que ele va para a reuniao",
      "porque": "After verbs like suggest, the that clause can take the base form. Brazilian learners often add s because they see third person present. The formulaic subjunctive sounds formal and fixed."
    },
    {
      "errado": "That be as it may, we must continue | Que seja como for, devemos continuar",
      "certo": "Be that as it may, we must continue | Seja como for, devemos continuar",
      "porque": "The formula begins with be, not that. Learners often reorder the words because modern English prefers that subject. The fixed order is essential for the old concessive meaning."
    },
    {
      "errado": "It is far from me to say that | Eu estou longe de dizer isso",
      "certo": "Far be it from me to say that | Longe de mim dizer isso",
      "porque": "The formula uses be as a subjunctive verb in an inverted structure. Brazilian learners often translate the idea with is and normal word order. The frozen phrase expresses distancing, so it should not be rebuilt."
    },
    {
      "errado": "God saves the king | Deus salva o rei",
      "certo": "God save the king | Deus salve o rei",
      "porque": "This is a fixed optative formula, and it uses the base form. Learners may change it to saves because they describe a fact. The old form expresses a wish, not an assertion."
    },
    {
      "errado": "If it was not for the rain, we would go | Se nao fosse pela chuva, iriamos",
      "certo": "Were it not for the rain, we would go | Se nao fosse pela chuva, iriamos",
      "porque": "The formula uses were with inversion instead of if and was. Brazilian learners often use was because it is common in spoken English. The old structure signals a formal counterfactual condition."
    },
    {
      "errado": "He left early lest he is late | Ele saiu cedo para nao se atrasar",
      "certo": "He left early lest he be late | Ele saiu cedo para nao se atrasar",
      "porque": "After lest, the subjunctive base form is traditional. Learners may use is because they translate it as a normal clause. The formula expresses fear or precaution, so the old form preserves the meaning."
    },
    {
      "errado": "He is a king, as it is | Ele e um rei, por assim dizer",
      "certo": "He is a king, as it were | Ele e um rei, por assim dizer",
      "porque": "The phrase as it were is a fixed hedge, and it uses were. Learners often replace it with is because the sentence is present. The old form marks distancing and makes the statement less literal."
    }
  ],
  "contraste": "The formulaic subjunctive keeps old verb forms inside fixed expressions, and it often sounds formal or literary. The indicative structure uses normal present or past forms, and it sounds direct and everyday. The most confused structure is the ordinary subjunctive after verbs like suggest, because it can look similar but it is not always frozen. In formulaic subjunctive, the phrase itself carries the meaning, while in ordinary subjunctive the main verb controls the clause.",
  "pronuncia": "Formulaic subjunctive expressions often have a short stressed rhythm, and speakers may reduce function words while keeping the verb clear. In be that as it may, the word be can sound weak, but the whole phrase is usually delivered as one unit. In far be it from me, the stress falls on far, be, and me, which creates a careful and formal cadence.",
  "resumo": [
    "Formulaic subjunctive uses frozen older grammar.",
    "It marks concession, distancing, and resolve.",
    "Learners must memorize whole phrases, not build them word by word.",
    "Practice the fixed forms in formal and literary contexts."
  ],
  "checklist": [
    "Can you recognize the fixed formulaic subjunctive in a formal sentence? Can you name the verb form that makes it different from ordinary present tense?",
    "Can you choose be that as it may instead of that be as it may? Can you explain that the whole phrase is frozen?",
    "Can you use far be it from me without changing it to it is far from me? Can you state that it signals distancing?",
    "Can you write were it not for in a counterfactual sentence? Can you avoid if it was not for when the task is formal?",
    "Can you use as it were as a hedge? Can you explain why were appears even when the main clause is present?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000804';

update public.lessons set teach_content = $aula${
  "objetivo": "Write short English responses that avoid repetition while keeping meaning recoverable. Use ellipsis to delete repeated words when context is clear. Use substitution to replace nouns or clauses with one, do, so, and not.",
  "situacao": "Two colleagues talk about a project deadline. One says, The client will send the file tonight, and the translation is O cliente vai enviar o arquivo esta noite. The other replies, I hope so, and the translation is Espero que sim. Later, another person asks whether the client sent the file, and the first says Not yet, and the translation is Ainda nao.",
  "regra": "Ellipsis means leaving words out because the listener can recover them from context. Substitution means replacing a repeated noun, verb, or clause with a small word such as one, do, so, or not. In English, these devices create cohesion by linking new information to old information without repeating the same phrase. In Portuguese, speakers often repeat the noun or use a demonstrative, but English prefers shorter pro-forms when the reference is clear. The key condition is recoverability. If the reader cannot know which item or idea is meant, the deletion creates ambiguity. At C2 level, use ellipsis for style and economy, not for laziness. In formal writing, keep the subject and verb clear when the sentence may be read without prior context. In conversation, short answers are natural, but in academic prose, use substitution only when the antecedent is singular and obvious.",
  "formula": "Use ellipsis by removing repeated material after a clear antecedent. Use substitution by replacing that material with one, do, so, or not. Keep the structure short only when the missing meaning is recoverable.",
  "passos": [
    {
      "titulo": "Escolher forma",
      "texto": "First decide whether the repeated item is a noun, a verb, or a whole clause, for example the report is a noun and the translation is o documento. If it is a noun, use one or ones, for example I need the report and I need one, and the translation is Eu preciso do documento e preciso de um. If it is a verb or clause, use do, so, or not, for example She may come and I hope so, and the translation is Ela pode vir e espero que sim."
    },
    {
      "titulo": "Afirmativa",
      "texto": "In affirmative statements, ellipsis often removes repeated verbs after auxiliaries, for example A is ready and B is too, and the translation is A fica pronto e B tambem. Substitution with one replaces a count noun, for example I bought a laptop and she bought one, and the translation is Eu comprei um computador e ela comprou um. Keep the auxiliary clear so the reader knows the same action is meant."
    },
    {
      "titulo": "Negativa",
      "texto": "In negative clauses, use not to replace a repeated negative idea, for example She will not attend and I expect not, and the translation is Ela nao vai participar e eu espero que nao. With do, the auxiliary carries the negation, for example I do not like it and he does not, and the translation is Eu nao gosto e ele nao gosta. Avoid double negatives because they can change meaning, for example I do not know nothing is wrong in standard English, and the translation is Isso nao e aceito em ingles normal."
    },
    {
      "titulo": "Pergunta",
      "texto": "In questions, ellipsis can remove repeated subjects or verbs after auxiliaries, for example Have you seen the film and the translation is O aluno viu o filme. Substitution with so can refer to a clause, for example Do you think they will sign and the translation is O aluno acha que eles vao assinar. Use short question forms only when the prior context makes the missing words recoverable."
    },
    {
      "titulo": "Resposta curta",
      "texto": "Short answers use ellipsis and substitution to avoid full repetition, for example Did he finish and the translation is Ele terminou. Use yes or no plus the auxiliary, for example Yes, he did and the translation is Sim, ele terminou. Use so and not for opinion clauses, for example I think so and I hope not, and the translation is Eu acho que sim e espero que nao."
    }
  ],
  "tabela": {
    "colunas": [
      "Form",
      "English example",
      "Portuguese translation",
      "Risk"
    ],
    "linhas": [
      [
        "Noun substitution. It replaces a repeated count noun.",
        "I need the report and I need one. The second noun is omitted.",
        "Eu preciso do documento e preciso de um. O leitor entende o antecedente.",
        "Do not use one when the noun is uncountable. Do not use it when there are many possible nouns."
      ],
      [
        "Verb ellipsis. It removes repeated main verbs after auxiliaries.",
        "She has finished the task and he has too. The main verb is omitted.",
        "Ela terminou a tarefa e ele tambem. O verbo principal fica claro.",
        "Keep the auxiliary visible. Do not delete it when the subject changes."
      ],
      [
        "Clause substitution with so. It replaces a whole clause after verbs of thinking or hoping.",
        "They will sign the contract and I think so. The clause is replaced by so.",
        "Eles vao assinar o contrato e eu acho que sim. A ideia inteira fica resumida.",
        "Use so only when the previous clause is clear. Do not use it if the idea is mixed."
      ],
      [
        "Negative short answer with not. It replaces a negative clause.",
        "Will they arrive early and I hope not. The negative clause is omitted.",
        "Eles vao chegar cedo e eu espero que nao. A negacao fica curta.",
        "Do not add another negative word. Keep the answer clear for the reader."
      ],
      [
        "Ellipsis in formal writing. It can reduce repetition but must preserve meaning.",
        "The first study used a small sample and the second did too. The verb phrase is omitted.",
        "O primeiro estudo usou uma amostra pequena e o segundo tambem. O leitor recupera a ideia.",
        "Do not delete essential nouns. Use full forms when the context is distant."
      ]
    ]
  },
  "exemplos": [
    {
      "en": "The manager asked for a report. The team provided one.",
      "pt": "O gerente pediu um relatorio. A equipe forneceu um."
    },
    {
      "en": "She did not finish the proposal. Neither did he.",
      "pt": "Ela nao terminou a proposta. Ele tambem nao."
    },
    {
      "en": "I thought the meeting was canceled. It was not.",
      "pt": "Eu pensei que a reuniao estava cancelada. Nao estava."
    },
    {
      "en": "The first candidate impressed the panel. The second one did not.",
      "pt": "O primeiro candidato impressionou a banca. O segundo nao."
    },
    {
      "en": "He wanted to leave early. He did not do so.",
      "pt": "Ele queria sair cedo. Ele nao fez isso."
    },
    {
      "en": "The software update failed. The support team fixed it.",
      "pt": "A atualizacao do software falhou. A equipe de suporte corrigiu isso."
    },
    {
      "en": "Some employees support the policy. Others oppose it.",
      "pt": "Alguns funcionarios apoiam a politica. Outros se opoem."
    },
    {
      "en": "This project is difficult. That one is easier.",
      "pt": "Este projeto e dificil. Aquele e mais facil."
    },
    {
      "en": "If you do not agree, say so. Do not stay silent.",
      "pt": "Se voce nao concorda, diga isso. Nao fique em silencio."
    },
    {
      "en": "The train to Paris left at seven. The one to Lyon left at eight.",
      "pt": "O trem para Paris saiu as sete. O de Lyon saiu as oito."
    },
    {
      "en": "She has never visited Asia. She wants to.",
      "pt": "Ela nunca visitou a Asia. Ela quer."
    },
    {
      "en": "The report is complete. The appendix is not.",
      "pt": "O relatorio esta completo. O apendice nao esta."
    },
    {
      "en": "The client approved the first option. We will develop that one.",
      "pt": "O cliente aprovou a primeira opcao. Vamos desenvolver essa."
    },
    {
      "en": "The professor explained the rule. The students understood it.",
      "pt": "O professor explicou a regra. Os alunos entenderam."
    }
  ],
  "diaadia": [
    {
      "contexto": "trabalho",
      "en": "The director asked for the budget. The assistant sent it. The director did not need the full report.",
      "pt": "O diretor pediu o orcamento. O assistente enviou isso. O diretor nao precisava do relatorio completo."
    },
    {
      "contexto": "viagem",
      "en": "I booked the flight to Madrid. The hotel near the airport is nice. I did not book the train.",
      "pt": "Eu reservei o voo para Madrid. O hotel perto do aeroporto e bom. Eu nao reservei o trem."
    },
    {
      "contexto": "WhatsApp",
      "en": "A: Are you coming to the party? B: I am. A: Bring your friend too? B: I will.",
      "pt": "A: Voce vai para a festa? B: Eu vou. A: Traga seu amigo tambem? B: Eu vou trazer."
    },
    {
      "contexto": "reuniao",
      "en": "The client approved the first option. The team will develop that one. We did not discuss the second option.",
      "pt": "O cliente aprovou a primeira opcao. A equipe vai desenvolver essa. Nao discutimos a segunda opcao."
    },
    {
      "contexto": "compras",
      "en": "The red jacket is expensive. The blue one is cheaper. I bought the blue one.",
      "pt": "A casaca vermelha e cara. A azul e mais barata. Eu comprei a azul."
    },
    {
      "contexto": "saude",
      "en": "The doctor said I need rest. I did not return to work. The nurse gave me a certificate.",
      "pt": "O medico disse que eu preciso de descanso. Eu nao voltei ao trabalho. A enfermeira me deu um atestado."
    },
    {
      "contexto": "estudo",
      "en": "The student read the article. The professor did not explain it. I still understand the main idea.",
      "pt": "O aluno leu o artigo. O professor nao explicou isso. Eu ainda entendo a ideia principal."
    }
  ],
  "vocabulario": [
    {
      "en": "ellipsis",
      "pt": "elipse",
      "exemplo": "Ellipsis leaves out repeated words. The reader can recover them."
    },
    {
      "en": "substitution",
      "pt": "substituicao",
      "exemplo": "Substitution replaces a phrase with a short word. The text stays clear."
    },
    {
      "en": "cohesion",
      "pt": "coesao",
      "exemplo": "Cohesion links sentences through reference words. The paragraph flows well."
    },
    {
      "en": "recoverable",
      "pt": "recuperavel",
      "exemplo": "The omitted words are recoverable. The reader does not need to guess."
    },
    {
      "en": "ambiguity",
      "pt": "ambiguidade",
      "exemplo": "Ambiguity can arise when a pronoun has two possible referents. The reader may misunderstand."
    },
    {
      "en": "do so",
      "pt": "fazer isso",
      "exemplo": "She wanted to call the client. She did so before noon."
    },
    {
      "en": "so",
      "pt": "assim",
      "exemplo": "He thought the task was easy. It was not so."
    },
    {
      "en": "not",
      "pt": "nao",
      "exemplo": "I did not agree with the plan. Neither did she."
    },
    {
      "en": "one",
      "pt": "um",
      "exemplo": "The first report was long. The second one was short."
    },
    {
      "en": "ones",
      "pt": "uns",
      "exemplo": "These boxes are heavy. Those ones are light."
    },
    {
      "en": "neither",
      "pt": "nem/tampouco",
      "exemplo": "The manager did not reply. Neither did the client."
    },
    {
      "en": "either",
      "pt": "qualquer dos dois",
      "exemplo": "Either option is fine. The red one and the blue one both work."
    }
  ],
  "erros": [
    {
      "errado": "He has left and she too. Ele saiu e ela tambem.",
      "certo": "He has left, and she has too. Ele saiu, e ela tambem.",
      "porque": "English needs an auxiliary before too in this pattern. Leaving it out creates an incomplete clause."
    },
    {
      "errado": "I met Ana and her sister. She was tired. Eu encontrei Ana e a irma dela. Ela estava cansada.",
      "certo": "I met Ana and her sister. Ana was tired. Eu encontrei Ana e a irma dela. Ana estava cansada.",
      "porque": "The pronoun has two possible antecedents. The omitted subject must be recoverable from context."
    },
    {
      "errado": "He likes coffee and she likes too. Ele gosta de cafe e ela gosta tambem.",
      "certo": "He likes coffee, and she likes it too. Ele gosta de cafe, e ela gosta dele tambem.",
      "porque": "Like is a transitive verb and needs an object here. The pronoun it recovers the missing noun phrase."
    },
    {
      "errado": "She loves music more than her brother. Ela ama musica mais que o irmao dela.",
      "certo": "She loves music more than her brother does. Ela ama musica mais que o irmao dela ama.",
      "porque": "Comparative ellipsis can hide whether the brother is the subject or object. Add does or a full clause to recover the meaning."
    },
    {
      "errado": "He wants information and a useful one. Ele quer informacao e uma util.",
      "certo": "He wants information and useful information. Ele quer informacao e informacao util.",
      "porque": "One cannot replace an uncountable noun like information. Use the noun again or a quantifier such as some."
    },
    {
      "errado": "He did not call and she did not too. Ele nao ligou e ela nao tambem.",
      "certo": "He did not call, and she did not either. Ele nao ligou, e ela tambem nao.",
      "porque": "Too is used in affirmative statements. Negative ellipsis needs either or neither."
    },
    {
      "errado": "I am looking at the photo and she is looking. Eu estou olhando a foto e ela esta olhando.",
      "certo": "I am looking at the photo, and she is looking at it. Eu estou olhando a foto, e ela esta olhando para ela.",
      "porque": "The verb phrase includes the preposition and its object. Omitting them leaves the action incomplete."
    }
  ],
  "contraste": "Ellipsis leaves words out and the reader recovers them from context. Substitution uses do, so, or one to replace words. Pronoun reference uses he, she, or it to point back to a noun. These tools differ because they replace different grammatical units.",
  "pronuncia": "In fast speech, do often becomes a weak form with a short vowel. Ellipsis creates pauses where the missing words would have been. Substitution keeps rhythm smooth because the sentence remains shorter.",
  "resumo": [
    "Use ellipsis only when meaning is clear.",
    "Replace verb phrases with do when possible.",
    "Replace count nouns with one or ones.",
    "Keep cohesion without creating ambiguity."
  ],
  "checklist": [
    "Is the omitted word clear from context?",
    "Does the substitution match the verb or noun type?",
    "Are pronoun and ellipsis references unambiguous?",
    "Did you use either in negative ellipsis?",
    "Can the reader recover the full meaning?"
  ]
}$aula$::jsonb where id = '20000000-0000-0000-0000-000000000805';

commit;
