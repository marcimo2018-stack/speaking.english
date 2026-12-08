function experiencias() {
  const casos = [
    ['visited Portugal', 'visitei Portugal', 'visited Portugal'],
    ['tried sushi', 'experimentei sushi', 'tried sushi'],
    ['seen that film', 'vi esse filme', 'seen that film'],
    ['worked abroad', 'trabalhei no exterior', 'worked abroad'],
    ['been to Japan', 'estive no Japao', 'been to Japan'],
    ['flown in a helicopter', 'voei de helicoptero', 'flown in a helicopter']
  ];
  const lista = [];
  for (const [en, pt] of casos) {
    lista.push({ pt: 'Eu ja ' + pt + '.', en: 'I have ' + en + '.' });
    lista.push({ pt: 'Ela nunca ' + pt + '.', en: 'She has never ' + en + '.' });
    lista.push({ pt: 'Voce ja ' + pt + '?', en: 'Have you ever ' + en + '?' });
    lista.push({ pt: 'Nos ainda nao ' + pt + '.', en: 'We have not ' + en + ' yet.' });
  }
  return lista;
}

function marcadores() {
  const periodos = [['for five years', 'ha cinco anos'], ['for a long time', 'ha muito tempo'], ['since 2019', 'desde 2019'], ['since March', 'desde marco'], ['since Monday', 'desde segunda']];
  const verbos = [['lived here', 'moro aqui'], ['worked here', 'trabalho aqui'], ['known her', 'conheco ela'], ['studied English', 'estudo ingles']];
  const lista = [];
  for (const [vEn, vPt] of verbos) {
    for (const [pEn, pPt] of periodos) {
      lista.push({ pt: 'Eu ' + vPt + ' ' + pPt + '.', en: 'I have ' + vEn + ' ' + pEn + '.' });
    }
  }
  lista.push({ pt: 'Eu ja enviei o email.', en: 'I have already sent the email.' });
  lista.push({ pt: 'Eu acabei de terminar.', en: 'I have just finished.' });
  lista.push({ pt: 'Eu ainda nao terminei.', en: 'I have not finished yet.' });
  lista.push({ pt: 'Eles ja chegaram?', en: 'Have they arrived yet?' });
  return lista;
}

function contraste() {
  const pares = [
    ['I lost my keys yesterday.', 'Eu perdi minhas chaves ontem.', 'I have lost my keys.', 'Eu perdi minhas chaves e ainda estou sem elas.'],
    ['She called me last night.', 'Ela me ligou ontem a noite.', 'She has called me twice.', 'Ela me ligou duas vezes.'],
    ['We finished it last week.', 'Nos terminamos na semana passada.', 'We have already finished it.', 'Nos ja terminamos.'],
    ['He arrived on Monday.', 'Ele chegou na segunda.', 'He has just arrived.', 'Ele acabou de chegar.'],
    ['I saw him two days ago.', 'Eu o vi dois dias atras.', 'I have seen him today.', 'Eu o vi hoje.'],
    ['They moved here in 2010.', 'Eles se mudaram para ca em 2010.', 'They have lived here for years.', 'Eles moram aqui ha anos.']
  ];
  const lista = [];
  for (const [aEn, aPt, bEn, bPt] of pares) {
    lista.push({ pt: aPt, en: aEn });
    lista.push({ pt: bPt, en: bEn });
  }
  return lista;
}

function passadoContinuo() {
  const acoes = [['sleeping', 'dormindo'], ['working', 'trabalhando'], ['cooking', 'cozinhando'], ['reading', 'lendo'], ['driving', 'dirigindo'], ['talking', 'conversando']];
  const suj = [['I', 'Eu', 'was'], ['She', 'Ela', 'was'], ['We', 'Nos', 'were'], ['They', 'Eles', 'were']];
  const lista = [];
  for (const [sEn, sPt, was] of suj) {
    for (const [aEn, aPt] of acoes) {
      lista.push({ pt: sPt + ' estava ' + aPt + ' quando ele chegou.', en: sEn + ' ' + was + ' ' + aEn + ' when he arrived.' });
      lista.push({ pt: sPt + ' nao estava ' + aPt + ' as oito.', en: sEn + ' ' + was + ' not ' + aEn + ' at eight.' });
    }
  }
  return lista;
}

function condicionaisReais() {
  const casos = [
    ['heat ice', 'aquecer gelo', 'it melts', 'ele derrete'],
    ['study hard', 'estudar muito', 'you pass', 'voce passa'],
    ['eat too much', 'comer demais', 'you feel sick', 'voce se sente mal'],
    ['leave now', 'sair agora', 'we arrive on time', 'chegamos na hora'],
    ['save money', 'economizar dinheiro', 'you can travel', 'voce pode viajar'],
    ['call her', 'ligar para ela', 'she will help', 'ela vai ajudar']
  ];
  const lista = [];
  for (const [ifEn, ifPt, resEn, resPt] of casos) {
    lista.push({ pt: 'Se voce ' + ifPt + ', ' + resPt + '.', en: 'If you ' + ifEn + ', ' + resEn + '.' });
    lista.push({ pt: 'Se eu ' + ifPt + ', ' + resPt + '.', en: 'If I ' + ifEn + ', ' + resEn + '.' });
  }
  lista.push({ pt: 'Se chover amanha, eu vou ficar em casa.', en: 'If it rains tomorrow, I will stay home.' });
  lista.push({ pt: 'Se nao chover, vamos sair.', en: 'If it does not rain, we will go out.' });
  return lista;
}

function condicionaisHipoteticas() {
  const casos = [
    ['had more time', 'tivesse mais tempo', 'would learn piano', 'aprenderia piano'],
    ['had a car', 'tivesse carro', 'would drive to work', 'iria dirigir ao trabalho'],
    ['spoke English', 'falasse ingles', 'would apply for the job', 'se candidataria a vaga'],
    ['were here', 'estivesse aqui', 'would help us', 'nos ajudaria'],
    ['won the lottery', 'ganhasse na loteria', 'would travel the world', 'viajaria o mundo'],
    ['knew the answer', 'soubesse a resposta', 'would tell you', 'te contaria']
  ];
  const lista = [];
  for (const [ifEn, ifPt, resEn, resPt] of casos) {
    lista.push({ pt: 'Se eu ' + ifPt + ', eu ' + resPt + '.', en: 'If I ' + ifEn + ', I ' + resEn + '.' });
    lista.push({ pt: 'Se ela ' + ifPt + ', ela ' + resPt + '.', en: 'If she ' + ifEn + ', she ' + resEn + '.' });
  }
  lista.push({ pt: 'Se eu fosse voce, eu aceitaria.', en: 'If I were you, I would accept.' });
  lista.push({ pt: 'O que voce faria?', en: 'What would you do?' });
  return lista;
}

function passiva() {
  const casos = [
    ['the car', 'o carro', 'repaired', 'consertado'],
    ['the window', 'a janela', 'broken', 'quebrada'],
    ['the report', 'o relatorio', 'reviewed', 'revisado'],
    ['the letters', 'as cartas', 'sent', 'enviadas'],
    ['the house', 'a casa', 'painted', 'pintada'],
    ['the documents', 'os documentos', 'translated', 'traduzidos']
  ];
  const lista = [];
  for (const [sEn, sPt, pp, ptPP] of casos) {
    const plural = sEn.startsWith('the letters') || sEn.startsWith('the documents');
    const was = plural ? 'were' : 'was';
    const is = plural ? 'are' : 'is';
    lista.push({ pt: sPt.charAt(0).toUpperCase() + sPt.slice(1) + ' foi ' + ptPP + ' ontem.', en: sEn.charAt(0).toUpperCase() + sEn.slice(1) + ' ' + was + ' ' + pp + ' yesterday.' });
    lista.push({ pt: sPt.charAt(0).toUpperCase() + sPt.slice(1) + ' e ' + ptPP + ' aqui.', en: sEn.charAt(0).toUpperCase() + sEn.slice(1) + ' ' + is + ' ' + pp + ' here.' });
    lista.push({ pt: sPt.charAt(0).toUpperCase() + sPt.slice(1) + ' sera ' + ptPP + ' amanha.', en: sEn.charAt(0).toUpperCase() + sEn.slice(1) + ' will be ' + pp + ' tomorrow.' });
  }
  return lista;
}

function phrasal() {
  const casos = [
    ['look up this word', 'procurar esta palavra'],
    ['turn off the light', 'apagar a luz'],
    ['turn on the air conditioning', 'ligar o ar condicionado'],
    ['give up the plan', 'desistir do plano'],
    ['run out of sugar', 'ficar sem acucar'],
    ['put off the meeting', 'adiar a reuniao'],
    ['get along with my boss', 'me dar bem com meu chefe'],
    ['take off at six', 'decolar as seis'],
    ['carry out a review', 'realizar uma revisao'],
    ['draw up a plan', 'elaborar um plano']
  ];
  const lista = [];
  for (const [en, pt] of casos) {
    lista.push({ pt: 'Eu preciso ' + pt + '.', en: 'I need to ' + en + '.' });
    lista.push({ pt: 'Nos vamos ' + pt + '.', en: 'We are going to ' + en + '.' });
    lista.push({ pt: 'Por favor, ' + pt + '.', en: 'Please ' + en + '.' });
  }
  return lista;
}

function relativos() {
  const casos = [
    ['the man who called', 'o homem que ligou', 'is my boss', 'e meu chefe'],
    ['the woman who lives here', 'a mulher que mora aqui', 'is a doctor', 'e medica'],
    ['the book that I bought', 'o livro que comprei', 'is very good', 'e muito bom'],
    ['the city where I was born', 'a cidade onde nasci', 'is small', 'e pequena'],
    ['the people who helped us', 'as pessoas que nos ajudaram', 'were kind', 'foram gentis'],
    ['the app that you sent', 'o app que voce enviou', 'is useful', 'e util']
  ];
  const lista = [];
  for (const [sEn, sPt, resEn, resPt] of casos) {
    lista.push({ pt: sPt.charAt(0).toUpperCase() + sPt.slice(1) + ' ' + resPt + '.', en: sEn.charAt(0).toUpperCase() + sEn.slice(1) + ' ' + resEn + '.' });
    lista.push({ pt: 'Eu conheco ' + sPt + '.', en: 'I know ' + sEn + '.' });
  }
  return lista;
}

function usedTo() {
  const verbos = [
    ['work in a bank', 'trabalhar em um banco'],
    ['live in Rio', 'morar no Rio'],
    ['play the guitar', 'tocar violao'],
    ['smoke', 'fumar'],
    ['drink coffee', 'beber cafe'],
    ['get up late', 'acordar tarde']
  ];
  const lista = [];
  for (const [en, pt] of verbos) {
    lista.push({ pt: 'Eu costumava ' + pt + '.', en: 'I used to ' + en + '.' });
    lista.push({ pt: 'Eu nao costumava ' + pt + '.', en: 'I did not use to ' + en + '.' });
    lista.push({ pt: 'Voce costumava ' + pt + '?', en: 'Did you use to ' + en + '?' });
  }
  lista.push({ pt: 'Na minha opiniao, o preco esta alto.', en: 'In my opinion, the price is high.' });
  lista.push({ pt: 'Eu acho melhor porque economiza tempo.', en: 'I think it is better because it saves time.' });
  return lista;
}

export default {
  level: 'b1',
  lessons: [
    { lessonId: '20000000-0000-0000-0000-000000000501', sentences: experiencias() },
    { lessonId: '20000000-0000-0000-0000-000000000502', sentences: marcadores() },
    { lessonId: '20000000-0000-0000-0000-000000000503', sentences: contraste() },
    { lessonId: '20000000-0000-0000-0000-000000000504', sentences: passadoContinuo() },
    { lessonId: '20000000-0000-0000-0000-000000000505', sentences: condicionaisReais() },
    { lessonId: '20000000-0000-0000-0000-000000000506', sentences: condicionaisHipoteticas() },
    { lessonId: '20000000-0000-0000-0000-000000000507', sentences: passiva() },
    { lessonId: '20000000-0000-0000-0000-000000000508', sentences: phrasal() },
    { lessonId: '20000000-0000-0000-0000-000000000509', sentences: relativos() },
    { lessonId: '20000000-0000-0000-0000-000000000510', sentences: usedTo() }
  ]
};