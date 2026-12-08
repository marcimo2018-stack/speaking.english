function futuroContinuo() {
  const suj = [['I', 'Eu'], ['She', 'Ela'], ['We', 'Nos'], ['They', 'Eles']];
  const acoes = [['presenting to the board', 'apresentando ao conselho'], ['flying to Lisbon', 'voando para Lisboa'], ['reviewing the contract', 'revisando o contrato'], ['attending the summit', 'participando da cupula'], ['training the new team', 'treinando a nova equipe']];
  const lista = [];
  for (const [sEn, sPt] of suj) {
    for (const [aEn, aPt] of acoes) {
      lista.push({ pt: 'Amanha a esta hora ' + sPt.toLowerCase() + ' estarei ' + aPt + '.', en: 'This time tomorrow ' + sEn + ' will be ' + aEn + '.' });
    }
  }
  return lista;
}

function futuroPerfeito() {
  const marcos = [['By Friday', 'Ate sexta'], ['By next month', 'Ate o mes que vem'], ['By 2030', 'Ate 2030'], ['By the time you arrive', 'Quando voce chegar']];
  const feitos = [['finished the audit', 'terminado a auditoria'], ['signed the agreement', 'assinado o acordo'], ['reviewed all the files', 'revisado todos os arquivos'], ['trained the whole team', 'treinado toda a equipe']];
  const lista = [];
  for (const [mEn, mPt] of marcos) {
    for (const [fEn, fPt] of feitos) {
      lista.push({ pt: mPt + ' eu terei ' + fPt + '.', en: mEn + ' I will have ' + fEn + '.' });
    }
  }
  lista.push({ pt: 'Ate 2030 eles estarao operando aqui ha vinte anos.', en: 'By 2030 they will have been operating here for twenty years.' });
  lista.push({ pt: 'Ate dezembro eu estarei estudando ingles ha dez anos.', en: 'By December I will have been studying English for ten years.' });
  return lista;
}

function inversao() {
  const casos = [
    ['Never have I seen such a detailed analysis.', 'Nunca vi uma analise tao detalhada.'],
    ['Rarely does a startup grow this fast.', 'Raramente uma startup cresce tao rapido.'],
    ['Seldom do we receive such clear feedback.', 'Raramente recebemos um retorno tao claro.'],
    ['Hardly had we launched when demand exploded.', 'Mal tinhamos lancado quando a demanda explodiu.'],
    ['Not only did she rewrite the proposal, but she also renegotiated the contract.', 'Ela nao apenas reescreveu a proposta, mas tambem renegociou o contrato.'],
    ['Only after the audit did we understand the risk.', 'So depois da auditoria entendemos o risco.'],
    ['Under no circumstances should you share the password.', 'Em nenhuma circunstancia voce deve compartilhar a senha.'],
    ['Little did they know about the changes.', 'Eles mal sabiam das mudancas.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function cleft() {
  const focos = [['a clear deadline', 'um prazo claro'], ['more evidence', 'mais evidencias'], ['a straight answer', 'uma resposta direta'], ['better data', 'dados melhores'], ['your support', 'seu apoio']];
  const agentes = [['the finance team', 'a equipe financeira'], ['the auditor', 'o auditor'], ['my colleague', 'meu colega'], ['the client', 'o cliente']];
  const lista = [];
  for (const [fEn, fPt] of focos) {
    lista.push({ pt: 'O que eu preciso e ' + fPt + '.', en: 'What I need is ' + fEn + '.' });
    lista.push({ pt: 'Tudo o que eu quero e ' + fPt + '.', en: 'All I want is ' + fEn + '.' });
  }
  for (const [aEn, aPt] of agentes) {
    lista.push({ pt: 'Foi ' + aPt + ' que encontrou o erro.', en: 'It was ' + aEn + ' who found the error.' });
  }
  lista.push({ pt: 'O que me surpreendeu foi a velocidade da resposta.', en: 'What surprised me was the speed of the response.' });
  return lista;
}

function subjuntivo() {
  const gatilhos = [['I suggest that he be promoted', 'Eu sugiro que ele seja promovido'], ['The board insisted that the report be revised', 'O conselho insistiu que o relatorio fosse revisado'], ['They requested that the clause be removed', 'Eles pediram que a clausula fosse removida'], ['It is essential that every candidate submit a portfolio', 'E essencial que cada candidato envie um portfolio'], ['The policy requires that each manager attend the training', 'A politica exige que cada gerente participe do treinamento'], ['I recommend that she review the figures', 'Eu recomendo que ela revise os numeros']];
  const lista = [];
  for (const [en, pt] of gatilhos) {
    lista.push({ pt: pt + '.', en: en + '.' });
  }
  lista.push({ pt: 'E vital que o prazo nao seja adiado.', en: 'It is vital that the deadline not be postponed.' });
  lista.push({ pt: 'E importante que ele esteja presente.', en: 'It is important that he be present.' });
  return lista;
}

function participio() {
  const casos = [
    ['Having reviewed the data, we changed the forecast.', 'Tendo revisado os dados, mudamos a previsao.'],
    ['Written in plain language, the policy is easier to follow.', 'Escrita em linguagem simples, a politica e mais facil de seguir.'],
    ['Being under pressure, she delegated the task.', 'Estando sob pressao, ela delegou a tarefa.'],
    ['Having finished the audit, the team took a break.', 'Tendo terminado a auditoria, a equipe descansou.'],
    ['Designed for beginners, the course avoids jargon.', 'Projetado para iniciantes, o curso evita jargao.'],
    ['Not knowing the rules, he asked for guidance.', 'Nao conhecendo as regras, ele pediu orientacao.'],
    ['Having been warned, they proceeded anyway.', 'Tendo sido avisados, eles prosseguiram mesmo assim.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function conectivos() {
  const casos = [
    ['The costs rose; nevertheless, margins improved.', 'Os custos subiram; no entanto, as margens melhoraram.'],
    ['Although the launch was delayed, demand remained strong.', 'Embora o lancamento tenha atrasado, a demanda permaneceu forte.'],
    ['We cut travel; consequently, the budget stabilised.', 'Cortamos viagens; consequentemente, o orcamento estabilizou.'],
    ['The plan is sound, albeit expensive.', 'O plano e solido, embora caro.'],
    ['Despite the objections, the motion was carried.', 'Apesar das objecoes, a mocao foi aprovada.'],
    ['The results are promising, albeit preliminary.', 'Os resultados sao promissores, embora preliminares.'],
    ['Whereas the first trial failed, the second succeeded.', 'Enquanto o primeiro teste falhou, o segundo teve sucesso.'],
    ['Admittedly the sample is small; the effect is still clear.', 'Reconhecidamente a amostra e pequena; o efeito ainda e claro.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function hedging() {
  const casos = [
    ['The results suggest that the model may be overfitted.', 'Os resultados sugerem que o modelo pode estar superajustado.'],
    ['It is widely believed that remote work improves retention.', 'Acredita-se amplamente que o trabalho remoto melhora a retencao.'],
    ['This tends to occur in larger samples.', 'Isso tende a ocorrer em amostras maiores.'],
    ['It has been argued that the effect is overstated.', 'Argumenta-se que o efeito esta exagerado.'],
    ['The findings appear to support the hypothesis.', 'Os achados parecem apoiar a hipotese.'],
    ['To some extent, the criticism is justified.', 'Ate certo ponto, a critica e justificada.'],
    ['It is likely that demand will stabilise next quarter.', 'E provavel que a demanda se estabilize no proximo trimestre.'],
    ['The data seem to indicate a seasonal pattern.', 'Os dados parecem indicar um padrao sazonal.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function idioms() {
  const casos = [
    ['We need to touch base before the launch.', 'Precisamos nos falar antes do lancamento.'],
    ['Let us park that idea and circle back next week.', 'Vamos deixar essa ideia de lado e retomar na semana que vem.'],
    ['This change will not move the needle.', 'Essa mudanca nao vai fazer diferenca real.'],
    ['We need to get buy-in from the board.', 'Precisamos obter apoio do conselho.'],
    ['Start with the low-hanging fruit.', 'Comece pelo que e mais facil.'],
    ['The project is behind schedule.', 'O projeto esta atrasado.'],
    ['There is still room for improvement.', 'Ainda ha espaco para melhoria.'],
    ['Let us take this offline.', 'Vamos tratar disso em separado.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function collocacoes() {
  const casos = [
    ['The deal fell through at the last minute.', 'O acordo fracassou no ultimo minuto.'],
    ['She brought up a serious concern.', 'Ela levantou uma preocupacao seria.'],
    ['We must carry out a review.', 'Precisamos realizar uma revisao.'],
    ['They drew up a detailed plan.', 'Eles elaboraram um plano detalhado.'],
    ['We took on three consultants.', 'Nos contratamos tres consultores.'],
    ['He put forward a new proposal.', 'Ele apresentou uma nova proposta.'],
    ['We need to reach a consensus.', 'Precisamos chegar a um consenso.'],
    ['They met the deadline.', 'Eles cumpriram o prazo.'],
    ['She raised an objection.', 'Ela levantou uma objecao.'],
    ['This poses a serious risk.', 'Isso representa um risco serio.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

export default {
  level: 'c1',
  lessons: [
    { lessonId: '20000000-0000-0000-0000-000000000701', sentences: futuroContinuo() },
    { lessonId: '20000000-0000-0000-0000-000000000702', sentences: futuroPerfeito() },
    { lessonId: '20000000-0000-0000-0000-000000000703', sentences: inversao() },
    { lessonId: '20000000-0000-0000-0000-000000000704', sentences: cleft() },
    { lessonId: '20000000-0000-0000-0000-000000000705', sentences: subjuntivo() },
    { lessonId: '20000000-0000-0000-0000-000000000706', sentences: participio() },
    { lessonId: '20000000-0000-0000-0000-000000000707', sentences: conectivos() },
    { lessonId: '20000000-0000-0000-0000-000000000708', sentences: hedging() },
    { lessonId: '20000000-0000-0000-0000-000000000709', sentences: idioms() },
    { lessonId: '20000000-0000-0000-0000-000000000710', sentences: collocacoes() }
  ]
};