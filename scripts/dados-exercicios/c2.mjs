function precisao() {
  const casos = [
    ['The report implies a causal link.', 'O relatorio implica um vinculo causal.'],
    ['I infer from your tone that you are unconvinced.', 'Eu infiro pelo seu tom que voce nao esta convencido.'],
    ['She is disinterested in the outcome.', 'Ela e imparcial em relacao ao resultado.'],
    ['He is uninterested in the details.', 'Ele nao se interessa pelos detalhes.'],
    ['There were fewer participants than expected.', 'Houve menos participantes do que o esperado.'],
    ['There was less evidence than we needed.', 'Havia menos evidencia do que precisavamos.'],
    ['The committee comprises five members.', 'O comite e composto por cinco membros.'],
    ['Five members constitute the committee.', 'Cinco membros constituem o comite.'],
    ['The measure was effective in practice.', 'A medida foi eficaz na pratica.'],
    ['The remedy is efficacious under trial conditions.', 'O remedio e eficaz em condicoes de teste.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function marcadoresFormais() {
  const casos = [
    ['Notwithstanding the objections, the motion was carried.', 'Apesar das objecoes, a mocao foi aprovada.'],
    ['The results are promising, albeit preliminary.', 'Os resultados sao promissores, embora preliminares.'],
    ['Therein lies the difficulty.', 'Ai reside a dificuldade.'],
    ['The parties hereby agree to the following terms.', 'As partes por este instrumento concordam com os termos seguintes.'],
    ['Henceforth all requests must be submitted in writing.', 'De agora em diante todos os pedidos devem ser feitos por escrito.'],
    ['Insofar as the data allow, we accept the conclusion.', 'Na medida em que os dados permitem, aceitamos a conclusao.'],
    ['The clause is void inasmuch as it contradicts the statute.', 'A clausula e nula na medida em que contradiz a lei.'],
    ['The two systems differ vis-a-vis latency.', 'Os dois sistemas diferem em relacao a latencia.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function fronting() {
  const casos = [
    ['So rare is this condition that few clinicians recognise it.', 'Tao rara e essa condicao que poucos clinicos a reconhecem.'],
    ['Such was the demand that the server collapsed.', 'Tanta foi a demanda que o servidor colapsou.'],
    ['Down came the rain.', 'E entao veio a chuva.'],
    ['More significant still is the absence of controls.', 'Mais significativa ainda e a ausencia de controles.'],
    ['So convincing was the argument that nobody objected.', 'Tao convincente foi o argumento que ninguem objetou.'],
    ['Such is the scale of the problem that delay is costly.', 'Tal e a escala do problema que atrasar custa caro.'],
    ['Only then did we grasp the implications.', 'So entao compreendemos as implicacoes.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function formulaicos() {
  const casos = [
    ['Be that as it may, we must proceed.', 'Seja como for, devemos prosseguir.'],
    ['Far be it from me to question your judgement.', 'Longe de mim questionar seu julgamento.'],
    ['Suffice it to say the outcome was avoidable.', 'Basta dizer que o resultado era evitavel.'],
    ['Come what may, the deadline stands.', 'Aconteca o que acontecer, o prazo permanece.'],
    ['So be it.', 'Que assim seja.'],
    ['Heaven forbid that we repeat the mistake.', 'Deus nos livre de repetir o erro.'],
    ['Be it noted that the sample was small.', 'Registre-se que a amostra era pequena.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function elipse() {
  const casos = [
    ['Neither did she.', 'Nem ela.'],
    ['So would I.', 'Eu tambem.'],
    ['I would if I could.', 'Eu faria se pudesse.'],
    ['He asked me to send the file, but I did not.', 'Ele me pediu para enviar o arquivo, mas eu nao enviei.'],
    ['The former is cheaper; the latter is faster.', 'O primeiro e mais barato; o segundo e mais rapido.'],
    ['Had I known, I would have acted sooner.', 'Se eu soubesse, teria agido antes.'],
    ['She said she would come, and so she did.', 'Ela disse que viria, e veio.'],
    ['I would have objected, but I did not have the floor.', 'Eu teria objetado, mas nao tinha a palavra.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function nominalizacao() {
  const casos = [
    ['The implementation of the policy led to a reduction in costs.', 'A implementacao da politica levou a uma reducao de custos.'],
    ['There was a marked deterioration in the quality of the evidence.', 'Houve uma deterioracao acentuada na qualidade das evidencias.'],
    ['The committee recommended the suspension of the programme.', 'O comite recomendou a suspensao do programa.'],
    ['The verification of the results took three weeks.', 'A verificacao dos resultados levou tres semanas.'],
    ['The allocation of resources was reviewed by the board.', 'A alocacao de recursos foi revisada pelo conselho.'],
    ['The publication of the findings was delayed.', 'A publicacao dos achados foi adiada.'],
    ['The assessment of risk requires better data.', 'A avaliacao de risco exige dados melhores.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function nuancesModais() {
  const casos = [
    ['You need not have rewritten the whole section.', 'Voce nao precisava ter reescrito a secao inteira.'],
    ['I did not need to rewrite it, but I chose to.', 'Eu nao precisava reescrever, mas escolhi fazer.'],
    ['She dare not challenge the chair.', 'Ela nao ousa desafiar a presidencia.'],
    ['You shall have the report by noon.', 'Voce tera o relatorio ate o meio-dia.'],
    ['He must have left before the announcement.', 'Ele deve ter saido antes do anuncio.'],
    ['He had to leave before the announcement.', 'Ele teve que sair antes do anuncio.'],
    ['We need not have waited so long.', 'Nao precisavamos ter esperado tanto.'],
    ['Dare we assume the data are reliable?', 'Ousamos supor que os dados sao confiaveis?']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function alusoes() {
  const casos = [
    ['The proposal was a Trojan horse for budget cuts.', 'A proposta era um cavalo de Troia para cortes orcamentarios.'],
    ['They crossed the Rubicon when they signed.', 'Eles cruzaram o Rubicao quando assinaram.'],
    ['It is a case of the pot calling the kettle black.', 'E o caso do sujo falando do mal lavado.'],
    ['A stitch in time saves nine.', 'Um ponto a tempo evita nove.'],
    ['The decision opened a Pandora box of complaints.', 'A decisao abriu uma caixa de Pandora de reclamacoes.'],
    ['That argument is a red herring.', 'Esse argumento e uma cortina de fumaca.'],
    ['We are sailing close to the wind.', 'Estamos navegando perto do limite.'],
    ['The exception swallowed the rule.', 'A excecao engoliu a regra.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function ironia() {
  const casos = [
    ['The results were, to put it mildly, underwhelming.', 'Os resultados foram, para dizer o minimo, decepcionantes.'],
    ['I am not entirely convinced by the methodology.', 'Nao estou inteiramente convencido pela metodologia.'],
    ['With the greatest respect, the sample is inadequate.', 'Com todo o respeito, a amostra e inadequada.'],
    ['That is one way of describing a complete failure.', 'Essa e uma forma de descrever um fracasso total.'],
    ['The proposal is somewhat ambitious.', 'A proposta e um tanto ambiciosa.'],
    ['I would gently question that assumption.', 'Eu questionaria suavemente essa suposicao.'],
    ['The report is not without its shortcomings.', 'O relatorio nao esta isento de falhas.'],
    ['One might describe the timeline as optimistic.', 'Poder-se-ia descrever o cronograma como otimista.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function retorica() {
  const casos = [
    ['The question is not whether we can, but whether we should.', 'A questao nao e se podemos, mas se devemos.'],
    ['We asked for evidence; we received assertion.', 'Pedimos evidencia; recebemos afirmacao.'],
    ['We asked for method; we received opinion.', 'Pedimos metodo; recebemos opiniao.'],
    ['Granted the costs, the benefit remains decisive.', 'Mesmo com os custos, o beneficio continua decisivo.'],
    ['Not because it is easy, but because it is right.', 'Nao porque seja facil, mas porque seja certo.'],
    ['The plan promises much and delivers little.', 'O plano promete muito e entrega pouco.'],
    ['Concede the premise and the conclusion collapses.', 'Conceda a premissa e a conclusao desmorona.'],
    ['What we gained in speed we lost in accuracy.', 'O que ganhamos em velocidade perdemos em precisao.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

export default {
  level: 'c2',
  lessons: [
    { lessonId: '20000000-0000-0000-0000-000000000801', sentences: precisao() },
    { lessonId: '20000000-0000-0000-0000-000000000802', sentences: marcadoresFormais() },
    { lessonId: '20000000-0000-0000-0000-000000000803', sentences: fronting() },
    { lessonId: '20000000-0000-0000-0000-000000000804', sentences: formulaicos() },
    { lessonId: '20000000-0000-0000-0000-000000000805', sentences: elipse() },
    { lessonId: '20000000-0000-0000-0000-000000000806', sentences: nominalizacao() },
    { lessonId: '20000000-0000-0000-0000-000000000807', sentences: nuancesModais() },
    { lessonId: '20000000-0000-0000-0000-000000000808', sentences: alusoes() },
    { lessonId: '20000000-0000-0000-0000-000000000809', sentences: ironia() },
    { lessonId: '20000000-0000-0000-0000-000000000810', sentences: retorica() }
  ]
};