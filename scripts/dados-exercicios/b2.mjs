function perfeitoContinuo() {
  const suj = [['I', 'Eu', 'have'], ['She', 'Ela', 'has'], ['We', 'Nos', 'have'], ['They', 'Eles', 'have']];
  const casos = [
    ['working on this report', 'trabalhando neste relatorio', 'all morning'],
    ['studying English', 'estudando ingles', 'for six years'],
    ['waiting for a reply', 'esperando uma resposta', 'since Monday'],
    ['looking for a job', 'procurando emprego', 'for months'],
    ['living in this city', 'morando nesta cidade', 'since 2018'],
    ['trying to fix the bug', 'tentando corrigir o erro', 'all day']
  ];
  const lista = [];
  for (const [sEn, sPt, have] of suj) {
    for (const [aEn, aPt, tempo] of casos) {
      lista.push({ pt: sPt + ' estou ' + aPt + ' ' + tempo + '.', en: sEn + ' ' + have + ' been ' + aEn + ' ' + tempo + '.' });
    }
  }
  return lista;
}

function passadoPerfeito() {
  const eventos = [
    ['the meeting had already started', 'a reuniao ja tinha comecado'],
    ['she had finished the presentation', 'ela tinha terminado a apresentacao'],
    ['they had left the office', 'eles tinham saido do escritorio'],
    ['we had booked the tickets', 'nos tinhamos reservado os ingressos'],
    ['he had never flown before', 'ele nunca tinha voado antes'],
    ['the film had already begun', 'o filme ja tinha comecado']
  ];
  const gatilhos = [
    ['When I arrived', 'Quando eu cheguei'],
    ['By the time we got there', 'Quando nos chegamos la'],
    ['Before the client called', 'Antes de o cliente ligar']
  ];
  const lista = [];
  for (const [gEn, gPt] of gatilhos) {
    for (const [eEn, ePt] of eventos) {
      lista.push({ pt: gPt + ', ' + ePt + '.', en: gEn + ', ' + eEn + '.' });
    }
  }
  return lista;
}

function terceiraCondicional() {
  const casos = [
    ['checked the map', 'checado o mapa', 'we would not have got lost', 'nao teriamos nos perdido'],
    ['left earlier', 'saido mais cedo', 'we would have caught the train', 'teriamos pegado o trem'],
    ['accepted the offer', 'aceitado a oferta', 'she would have moved abroad', 'ela teria se mudado'],
    ['told me the truth', 'me contado a verdade', 'I would have helped', 'eu teria ajudado'],
    ['studied harder', 'estudado mais', 'he would have passed', 'ele teria passado'],
    ['saved the file', 'salvado o arquivo', 'we would not have lost it', 'nao o teriamos perdido']
  ];
  const lista = [];
  for (const [ifEn, ifPt, resEn, resPt] of casos) {
    lista.push({ pt: 'Se eu tivesse ' + ifPt + ', ' + resPt + '.', en: 'If I had ' + ifEn + ', ' + resEn + '.' });
    lista.push({ pt: 'Se nos tivessemos ' + ifPt + ', ' + resPt + '.', en: 'If we had ' + ifEn + ', ' + resEn + '.' });
  }
  return lista;
}

function condicionaisMistas() {
  const casos = [
    ['studied medicine', 'estudado medicina', 'would be a doctor now', 'seria medico agora'],
    ['taken that job', 'aceitado aquele emprego', 'would live in Berlin now', 'moraria em Berlim agora'],
    ['learned to drive', 'aprendido a dirigir', 'would not need a taxi now', 'nao precisaria de taxi agora'],
    ['saved more money', 'guardado mais dinheiro', 'would own a house now', 'teria uma casa agora'],
    ['listened to you', 'te ouvido', 'would not be in trouble now', 'nao estaria em apuros agora']
  ];
  const lista = [];
  for (const [ifEn, ifPt, resEn, resPt] of casos) {
    lista.push({ pt: 'Se eu tivesse ' + ifPt + ', eu ' + resPt + '.', en: 'If I had ' + ifEn + ', I ' + resEn + '.' });
    lista.push({ pt: 'Se ela tivesse ' + ifPt + ', ela ' + resPt + '.', en: 'If she had ' + ifEn + ', she ' + resEn + '.' });
  }
  lista.push({ pt: 'Se ela fosse mais organizada, teria terminado o projeto.', en: 'If she were more organised, she would have finished the project.' });
  lista.push({ pt: 'Se eu falasse frances, teria me candidatado a vaga.', en: 'If I spoke French, I would have applied for the job.' });
  return lista;
}

function discursoIndireto() {
  const casos = [
    ['she was working from home', 'ela estava trabalhando de casa'],
    ['he had already sent the invoice', 'ele ja tinha enviado a fatura'],
    ['they would call us later', 'eles nos ligariam mais tarde'],
    ['the deadline had changed', 'o prazo tinha mudado'],
    ['she could not attend the meeting', 'ela nao poderia participar da reuniao'],
    ['the results were preliminary', 'os resultados eram preliminares']
  ];
  const lista = [];
  for (const [en, pt] of casos) {
    lista.push({ pt: 'Ela disse que ' + pt + '.', en: 'She said ' + en + '.' });
    lista.push({ pt: 'Ele me disse que ' + pt + '.', en: 'He told me ' + en + '.' });
    lista.push({ pt: 'Eles explicaram que ' + pt + '.', en: 'They explained that ' + en + '.' });
  }
  return lista;
}

function perguntasIndiretas() {
  const casos = [
    ['where I lived', 'onde eu morava'],
    ['what time the meeting started', 'a que horas comecava a reuniao'],
    ['why she had left early', 'por que ela tinha saido cedo'],
    ['how much it cost', 'quanto custava'],
    ['if I could help him', 'se eu poderia ajuda-lo'],
    ['whether we had received the file', 'se nos tinhamos recebido o arquivo']
  ];
  const lista = [];
  for (const [en, pt] of casos) {
    lista.push({ pt: 'Ela me perguntou ' + pt + '.', en: 'She asked me ' + en + '.' });
    lista.push({ pt: 'Ele quis saber ' + pt + '.', en: 'He wanted to know ' + en + '.' });
  }
  lista.push({ pt: 'O gerente nos disse para terminar o relatorio.', en: 'The manager told us to finish the report.' });
  lista.push({ pt: 'Ela pediu para eu nao me atrasar.', en: 'She asked me not to be late.' });
  return lista;
}

function modaisPassado() {
  const casos = [
    ['should have told me earlier', 'deveria ter me contado antes'],
    ['must have forgotten the meeting', 'deve ter esquecido a reuniao'],
    ['might have missed the flight', 'pode ter perdido o voo'],
    ['cannot have seen the message', 'nao pode ter visto a mensagem'],
    ['need not have rewritten the section', 'nao precisava ter reescrito a secao'],
    ['could have asked for help', 'poderia ter pedido ajuda']
  ];
  const lista = [];
  for (const [en, pt] of casos) {
    lista.push({ pt: 'Voce ' + pt + '.', en: 'You ' + en + '.' });
    lista.push({ pt: 'Ela ' + pt + '.', en: 'She ' + en + '.' });
    lista.push({ pt: 'Eles ' + pt + '.', en: 'They ' + en + '.' });
  }
  return lista;
}

function gerundioInfinitivo() {
  const casos = [
    ['I remember locking the door.', 'Eu me lembro de trancar a porta.'],
    ['Please remember to lock the door.', 'Por favor, lembre-se de trancar a porta.'],
    ['He stopped smoking last year.', 'Ele parou de fumar no ano passado.'],
    ['He stopped to smoke a cigarette.', 'Ele parou para fumar um cigarro.'],
    ['Try adding more salt.', 'Experimente adicionar mais sal.'],
    ['Try to finish before noon.', 'Tente terminar antes do meio-dia.'],
    ['I regret telling her the news.', 'Eu me arrependo de ter contado a noticia a ela.'],
    ['We regret to inform you of the delay.', 'Lamentamos informar sobre o atraso.'],
    ['She went on working after the call.', 'Ela continuou trabalhando depois da ligacao.'],
    ['He went on to explain the results.', 'Ele passou a explicar os resultados.']
  ];
  return casos.map(([en, pt]) => ({ pt, en }));
}

function causativa() {
  const casos = [
    ['my car repaired', 'meu carro consertado'],
    ['her hair cut', 'o cabelo dela cortado'],
    ['the documents translated', 'os documentos traduzidos'],
    ['the roof fixed', 'o telhado consertado'],
    ['my passport renewed', 'meu passaporte renovado'],
    ['the kitchen painted', 'a cozinha pintada']
  ];
  const lista = [];
  for (const [en, pt] of casos) {
    lista.push({ pt: 'Eu mandei fazer ' + pt + ' ontem.', en: 'I had ' + en + ' yesterday.' });
    lista.push({ pt: 'Ela vai mandar fazer ' + pt + ' amanha.', en: 'She is getting ' + en + ' tomorrow.' });
    lista.push({ pt: 'Precisamos mandar fazer ' + pt + '.', en: 'We need to get ' + en + '.' });
  }
  return lista;
}

function desejos() {
  const presentes = [
    ['had more time to travel', 'tivesse mais tempo para viajar'],
    ['spoke better English', 'falasse ingles melhor'],
    ['lived near the beach', 'morasse perto da praia'],
    ['knew the answer', 'soubesse a resposta'],
    ['were taller', 'fosse mais alto']
  ];
  const passados = [
    ['had studied harder', 'tivesse estudado mais'],
    ['had listened to your advice', 'tivesse ouvido seu conselho'],
    ['had accepted the offer', 'tivesse aceitado a oferta'],
    ['had saved more money', 'tivesse guardado mais dinheiro']
  ];
  const lista = [];
  for (const [en, pt] of presentes) {
    lista.push({ pt: 'Eu queria ' + pt + '.', en: 'I wish I ' + en + '.' });
    lista.push({ pt: 'Se ao menos eu ' + pt + '.', en: 'If only I ' + en + '.' });
  }
  for (const [en, pt] of passados) {
    lista.push({ pt: 'Eu queria ' + pt + '.', en: 'I wish I ' + en + '.' });
    lista.push({ pt: 'Se ao menos eu ' + pt + '.', en: 'If only I ' + en + '.' });
  }
  lista.push({ pt: 'Eu queria que voce parasse de me interromper.', en: 'I wish you would stop interrupting me.' });
  return lista;
}

export default {
  level: 'b2',
  lessons: [
    { lessonId: '20000000-0000-0000-0000-000000000601', sentences: perfeitoContinuo() },
    { lessonId: '20000000-0000-0000-0000-000000000602', sentences: passadoPerfeito() },
    { lessonId: '20000000-0000-0000-0000-000000000603', sentences: terceiraCondicional() },
    { lessonId: '20000000-0000-0000-0000-000000000604', sentences: condicionaisMistas() },
    { lessonId: '20000000-0000-0000-0000-000000000605', sentences: discursoIndireto() },
    { lessonId: '20000000-0000-0000-0000-000000000606', sentences: perguntasIndiretas() },
    { lessonId: '20000000-0000-0000-0000-000000000607', sentences: modaisPassado() },
    { lessonId: '20000000-0000-0000-0000-000000000608', sentences: gerundioInfinitivo() },
    { lessonId: '20000000-0000-0000-0000-000000000609', sentences: causativa() },
    { lessonId: '20000000-0000-0000-0000-000000000610', sentences: desejos() }
  ]
};