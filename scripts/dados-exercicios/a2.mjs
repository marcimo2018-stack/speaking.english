const suj = [
  { en: 'I', pt: 'Eu', be: 'am', bePt: 'estou', was: 'was' },
  { en: 'You', pt: 'Voce', be: 'are', bePt: 'esta', was: 'were' },
  { en: 'He', pt: 'Ele', be: 'is', bePt: 'esta', was: 'was' },
  { en: 'She', pt: 'Ela', be: 'is', bePt: 'esta', was: 'was' },
  { en: 'We', pt: 'Nos', be: 'are', bePt: 'estamos', was: 'were' },
  { en: 'They', pt: 'Eles', be: 'are', bePt: 'estao', was: 'were' }
];

function continuo() {
  const verbos = [
    ['studying', 'estudando'], ['working', 'trabalhando'], ['reading', 'lendo'],
    ['cooking', 'cozinhando'], ['watching TV', 'assistindo TV'], ['running', 'correndo'],
    ['writing an email', 'escrevendo um email'], ['waiting for the bus', 'esperando o onibus']
  ];
  const lista = [];
  for (const s of suj) {
    for (const [en, pt] of verbos) {
      lista.push({ pt: s.pt + ' ' + s.bePt + ' ' + pt + ' agora.', en: s.en + ' ' + s.be + ' ' + en + ' now.' });
    }
  }
  return lista;
}

function passadoRegular() {
  const verbos = [
    ['worked', 'trabalhou', 'work'], ['studied', 'estudou', 'study'],
    ['played', 'jogou', 'play'], ['watched', 'assistiu', 'watch'],
    ['cleaned', 'limpou', 'clean'], ['visited', 'visitou', 'visit']
  ];
  const lista = [];
  for (const [past, pt, base] of verbos) {
    lista.push({ pt: 'Eu ' + pt + ' ontem.', en: 'I ' + past + ' yesterday.' });
    lista.push({ pt: 'Ela ' + pt + ' ontem a noite.', en: 'She ' + past + ' last night.' });
    lista.push({ pt: 'Nos ' + pt + ' na semana passada.', en: 'We ' + past + ' last week.' });
    lista.push({ pt: 'Eu nao ' + pt + ' ontem.', en: 'I did not ' + base + ' yesterday.' });
  }
  return lista;
}

function passadoIrregular() {
  const casos = [
    ['went to a party', 'fui a uma festa', 'go to a party'],
    ['saw my friends', 'vi meus amigos', 'see my friends'],
    ['ate pizza', 'comi pizza', 'eat pizza'],
    ['had a good trip', 'tive uma boa viagem', 'have a good trip'],
    ['made a cake', 'fiz um bolo', 'make a cake'],
    ['took the train', 'peguei o trem', 'take the train'],
    ['bought a jacket', 'comprei uma jaqueta', 'buy a jacket'],
    ['lost my keys', 'perdi minhas chaves', 'lose my keys']
  ];
  const lista = [];
  for (const [past, pt, base] of casos) {
    lista.push({ pt: 'Eu ' + pt + ' ontem.', en: 'I ' + past + ' yesterday.' });
    lista.push({ pt: 'Ela ' + pt.replace('Eu ', '') + ' ontem.', en: 'She ' + past + ' yesterday.' });
    lista.push({ pt: 'Eu nao ' + pt + '.', en: 'I did not ' + base + '.' });
  }
  return lista;
}

function goingTo() {
  const planos = [
    ['travel', 'viajar'], ['study', 'estudar'], ['buy a car', 'comprar um carro'],
    ['visit our family', 'visitar nossa familia'], ['move house', 'se mudar'],
    ['look for a job', 'procurar um emprego']
  ];
  const lista = [];
  for (const s of suj) {
    for (const [en, pt] of planos) {
      lista.push({ pt: s.pt + ' vou viajar amanha.'.replace('vou viajar', 'vai ' + pt), en: s.en + ' ' + s.be + ' going to ' + en + ' tomorrow.' });
    }
  }
  return lista;
}

function willFuturo() {
  const acoes = [
    ['help you', 'te ajudar'], ['call you later', 'te ligar mais tarde'],
    ['open the window', 'abrir a janela'], ['answer the phone', 'atender o telefone'],
    ['send the report', 'enviar o relatorio']
  ];
  const lista = [];
  for (const [en, pt] of acoes) {
    lista.push({ pt: 'Eu vou ' + pt + '.', en: 'I will ' + en + '.' });
    lista.push({ pt: 'Eu prometo que vou ' + pt + '.', en: 'I promise I will ' + en + '.' });
    lista.push({ pt: 'Eu nao vou ' + pt + '.', en: 'I will not ' + en + '.' });
  }
  lista.push({ pt: 'Eu acho que vai chover.', en: 'I think it will rain.' });
  lista.push({ pt: 'Talvez ele se atrase.', en: 'Maybe he will be late.' });
  return lista;
}

function quantidades() {
  const casos = [
    ['much money', 'muito dinheiro'], ['many books', 'muitos livros'],
    ['a little water', 'um pouco de agua'], ['a few apples', 'algumas macas'],
    ['a lot of coffee', 'muito cafe'], ['any milk', 'leite']
  ];
  const lista = [];
  for (const [en, pt] of casos) {
    lista.push({ pt: 'Eu tenho ' + pt + '.', en: 'I have ' + en + '.' });
    lista.push({ pt: 'Eu nao tenho ' + pt + '.', en: 'I do not have ' + en + '.' });
  }
  lista.push({ pt: 'Quantos livros voce tem?', en: 'How many books do you have?' });
  lista.push({ pt: 'Quanta agua voce bebe?', en: 'How much water do you drink?' });
  return lista;
}

function comparativos() {
  const casos = [
    ['taller', 'mais alto', 'tall'], ['cheaper', 'mais barato', 'cheap'],
    ['hotter', 'mais quente', 'hot'], ['more expensive', 'mais caro', 'expensive'],
    ['better', 'melhor', 'good'], ['worse', 'pior', 'bad'],
    ['faster', 'mais rapido', 'fast'], ['more interesting', 'mais interessante', 'interesting']
  ];
  const pares = [['This city', 'Esta cidade', 'my town', 'minha cidade'], ['My car', 'Meu carro', 'yours', 'o seu'], ['Today', 'Hoje', 'yesterday', 'ontem']];
  const lista = [];
  for (const [comp, ptComp] of casos) {
    for (const [aEn, aPt, bEn, bPt] of pares) {
      lista.push({ pt: aPt + ' e ' + ptComp + ' que ' + bPt + '.', en: aEn + ' is ' + comp + ' than ' + bEn + '.' });
    }
  }
  return lista;
}

function superlativos() {
  const casos = [
    ['the tallest', 'o mais alto', 'building', 'predio'],
    ['the cheapest', 'o mais barato', 'option', 'opcao'],
    ['the hottest', 'o mais quente', 'day', 'dia'],
    ['the most expensive', 'o mais caro', 'hotel', 'hotel'],
    ['the best', 'o melhor', 'student', 'aluno'],
    ['the worst', 'o pior', 'result', 'resultado'],
    ['the oldest', 'o mais antigo', 'church', 'igreja']
  ];
  return casos.map(([sup, ptSup, noun, ptNoun]) => ({
    pt: 'Este e ' + ptSup + ' ' + ptNoun + '.',
    en: 'This is ' + sup + ' ' + noun + '.'
  })).concat(casos.map(([sup, ptSup, noun, ptNoun]) => ({
    pt: 'Ela e ' + ptSup + ' ' + ptNoun + ' da turma.',
    en: 'She is ' + sup + ' ' + noun + ' in the class.'
  })));
}

function modais() {
  const casos = [
    ['can', 'pode', 'swim', 'nadar'], ['should', 'deveria', 'rest', 'descansar'],
    ['must', 'deve', 'wear a helmet', 'usar capacete'], ['could', 'poderia', 'open the door', 'abrir a porta'],
    ['cannot', 'nao pode', 'drive', 'dirigir']
  ];
  const lista = [];
  for (const [modal, ptModal, verbo, ptVerbo] of casos) {
    lista.push({ pt: 'Voce ' + ptModal + ' ' + ptVerbo + '.', en: 'You ' + modal + ' ' + verbo + '.' });
    lista.push({ pt: 'Ela ' + ptModal + ' ' + ptVerbo + '.', en: 'She ' + modal + ' ' + verbo + '.' });
  }
  lista.push({ pt: 'Eu tenho que acordar cedo.', en: 'I have to get up early.' });
  lista.push({ pt: 'Nos nao precisamos ir.', en: 'We do not have to go.' });
  lista.push({ pt: 'Voce pode me ajudar?', en: 'Can you help me?' });
  return lista;
}

function pronomesObjeto() {
  const objs = [['me', 'me'], ['him', 'o'], ['her', 'a'], ['us', 'nos'], ['them', 'os']];
  const verbos = [['called', 'ligou para'], ['saw', 'viu'], ['helped', 'ajudou'], ['knows', 'conhece']];
  const lista = [];
  for (const s of suj.slice(0, 4)) {
    for (const [obj, ptObj] of objs) {
      const v = verbos[lista.length % verbos.length];
      lista.push({ pt: s.pt + ' ' + v[1] + ' ' + ptObj + '.', en: s.en + ' ' + v[0] + ' ' + obj + '.' });
    }
  }
  lista.push({ pt: 'Eu gosto deles.', en: 'I like them.' });
  lista.push({ pt: 'Por favor, nos ligue amanha.', en: 'Please call us tomorrow.' });
  return lista;
}

export default {
  level: 'a2',
  lessons: [
    { lessonId: '20000000-0000-0000-0000-000000000303', sentences: continuo() },
    { lessonId: '20000000-0000-0000-0000-000000000301', sentences: passadoRegular() },
    { lessonId: '20000000-0000-0000-0000-000000000304', sentences: passadoIrregular() },
    { lessonId: '20000000-0000-0000-0000-000000000302', sentences: goingTo() },
    { lessonId: '20000000-0000-0000-0000-000000000305', sentences: willFuturo() },
    { lessonId: '20000000-0000-0000-0000-000000000306', sentences: quantidades() },
    { lessonId: '20000000-0000-0000-0000-000000000307', sentences: comparativos() },
    { lessonId: '20000000-0000-0000-0000-000000000308', sentences: superlativos() },
    { lessonId: '20000000-0000-0000-0000-000000000309', sentences: modais() },
    { lessonId: '20000000-0000-0000-0000-000000000310', sentences: pronomesObjeto() }
  ]
};