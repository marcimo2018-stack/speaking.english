const sujeitos = [
  { en: 'I', pt: 'Eu', be: 'am', bePt: 'estou', have: 'have', s: false },
  { en: 'You', pt: 'Voce', be: 'are', bePt: 'esta', have: 'have', s: false },
  { en: 'He', pt: 'Ele', be: 'is', bePt: 'esta', have: 'has', s: true },
  { en: 'She', pt: 'Ela', be: 'is', bePt: 'esta', have: 'has', s: true },
  { en: 'We', pt: 'Nos', be: 'are', bePt: 'estamos', have: 'have', s: false },
  { en: 'They', pt: 'Eles', be: 'are', bePt: 'estao', have: 'have', s: false }
];

const adjetivos = [
  ['happy', 'feliz'], ['tired', 'cansado'], ['ready', 'pronto'],
  ['busy', 'ocupado'], ['hungry', 'com fome'], ['at home', 'em casa']
];

function frasesToBe() {
  const lista = [];
  for (const s of sujeitos) {
    for (const [en, pt] of adjetivos) {
      lista.push({ pt: s.pt + ' ' + s.bePt + ' ' + pt + '.', en: s.en + ' ' + s.be + ' ' + en + '.' });
    }
  }
  return lista;
}

function frasesPronomes() {
  const pares = [
    ['my', 'meu', 'name', 'nome'], ['your', 'seu', 'phone', 'telefone'],
    ['his', 'dele', 'car', 'carro'], ['her', 'dela', 'bag', 'bolsa'],
    ['our', 'nosso', 'house', 'casa'], ['their', 'deles', 'dog', 'cachorro']
  ];
  const lista = [];
  for (const [pos, posPt, coisa, coisaPt] of pares) {
    lista.push({ pt: 'Este e ' + posPt + ' ' + coisaPt + '.', en: 'This is ' + pos + ' ' + coisa + '.' });
    lista.push({ pt: 'Eu gosto ' + posPt + ' ' + coisaPt + '.', en: 'I like ' + pos + ' ' + coisa + '.' });
  }
  return lista;
}

function frasesArtigos() {
  const itens = [
    ['a book', 'um livro', 'books', 'livros'],
    ['an apple', 'uma maca', 'apples', 'macas'],
    ['a car', 'um carro', 'cars', 'carros'],
    ['an egg', 'um ovo', 'eggs', 'ovos'],
    ['a chair', 'uma cadeira', 'chairs', 'cadeiras']
  ];
  const lista = [];
  for (const [um, umPt, muitos, muitosPt] of itens) {
    lista.push({ pt: 'Eu tenho ' + umPt + '.', en: 'I have ' + um + '.' });
    lista.push({ pt: 'Eu preciso de ' + umPt + '.', en: 'I need ' + um + '.' });
    lista.push({ pt: 'Ha dois ' + muitosPt + ' aqui.', en: 'There are two ' + muitos + ' here.' });
  }
  return lista;
}

function frasesSimplePresent() {
  const verbos = [
    ['work', 'works', 'trabalhar', 'every day', 'todos os dias'],
    ['study', 'studies', 'estudar', 'at night', 'a noite'],
    ['play', 'plays', 'jogar', 'on Sunday', 'no domingo'],
    ['like', 'likes', 'gostar de', 'coffee', 'cafe'],
    ['eat', 'eats', 'comer', 'rice', 'arroz']
  ];
  const lista = [];
  for (const s of sujeitos) {
    for (const [base, terza, ptVerbo, compl, complPt] of verbos) {
      const forma = s.s ? terza : base;
      lista.push({
        pt: s.pt + ' ' + ptVerbo + ' ' + complPt + '.',
        en: s.en + ' ' + forma + ' ' + compl + '.'
      });
    }
  }
  return lista;
}

function frasesPreposicoes() {
  const casos = [
    ['on the table', 'sobre a mesa', 'the book', 'o livro'],
    ['in the bag', 'dentro da bolsa', 'the phone', 'o telefone'],
    ['at home', 'em casa', 'my mother', 'minha mae'],
    ['in the room', 'na sala', 'the cat', 'o gato'],
    ['at school', 'na escola', 'the children', 'as criancas'],
    ['on the chair', 'sobre a cadeira', 'my coat', 'meu casaco']
  ];
  return casos.map(([local, localPt, coisa, coisaPt]) => ({
    pt: 'O ' + coisaPt + ' esta ' + localPt + '.',
    en: 'The ' + coisa.replace('the ', '') + ' is ' + local + '.'
  })).concat(casos.map(([local, localPt, coisa, coisaPt]) => ({
    pt: coisaPt.charAt(0).toUpperCase() + coisaPt.slice(1) + ' esta ' + localPt + '.',
    en: coisa.charAt(0).toUpperCase() + coisa.slice(1) + ' is ' + local + '.'
  })));
}

function frasesThereIsAre() {
  const singular = [['a bank', 'um banco'], ['a hotel', 'um hotel'], ['a pharmacy', 'uma farmacia'], ['a school', 'uma escola']];
  const plural = [['two restaurants', 'dois restaurantes'], ['three chairs', 'tres cadeiras'], ['many books', 'muitos livros'], ['some hotels', 'alguns hoteis']];
  const lista = [];
  for (const [en, pt] of singular) {
    lista.push({ pt: 'Ha ' + pt + ' perto daqui.', en: 'There is ' + en + ' near here.' });
    lista.push({ pt: 'Nao ha ' + pt + ' aqui.', en: 'There is not ' + en + ' here.' });
  }
  for (const [en, pt] of plural) {
    lista.push({ pt: 'Ha ' + pt + ' nesta rua.', en: 'There are ' + en + ' on this street.' });
    lista.push({ pt: 'Nao ha ' + pt + ' aqui.', en: 'There are not ' + en + ' here.' });
  }
  return lista;
}

function frasesImperativos() {
  const ordens = [
    ['Open the door', 'Abra a porta'], ['Close the window', 'Feche a janela'],
    ['Sit down', 'Sente-se'], ['Stand up', 'Levante-se'],
    ['Listen to me', 'Ouça-me'], ['Repeat the word', 'Repita a palavra'],
    ['Write your name', 'Escreva seu nome'], ['Read the text', 'Leia o texto']
  ];
  const lista = [];
  for (const [en, pt] of ordens) {
    lista.push({ pt: pt + '.', en: en + '.' });
    lista.push({ pt: 'Por favor, ' + pt.toLowerCase() + '.', en: 'Please ' + en.charAt(0).toLowerCase() + en.slice(1) + '.' });
    lista.push({ pt: 'Nao ' + pt.toLowerCase() + '.', en: 'Do not ' + en.charAt(0).toLowerCase() + en.slice(1) + '.' });
  }
  return lista;
}

function frasesFrequencia() {
  const adv = [
    ['always', 'sempre'], ['usually', 'geralmente'], ['sometimes', 'as vezes'],
    ['rarely', 'raramente'], ['never', 'nunca']
  ];
  const acoes = [
    ['drink coffee', 'bebo cafe', 'drinks coffee'],
    ['watch TV', 'assisto TV', 'watches TV'],
    ['study English', 'estudo ingles', 'studies English'],
    ['walk to work', 'vou a pe ao trabalho', 'walks to work']
  ];
  const lista = [];
  for (const [aEn, aPt] of adv) {
    for (const [vEn, vPt, vS] of acoes) {
      lista.push({ pt: 'Eu ' + aPt + ' ' + vPt + '.', en: 'I ' + aEn + ' ' + vEn + '.' });
      lista.push({ pt: 'Ela ' + aPt + ' ' + vPt + '.', en: 'She ' + aEn + ' ' + vS + '.' });
    }
  }
  return lista;
}

function frasesNumeros() {
  const horas = [
    ['seven fifteen', 'sete e quinze'], ['nine thirty', 'nove e meia'],
    ['ten forty five', 'dez e quarenta e cinco'], ['eight oclock', 'oito em ponto'],
    ['two twenty', 'duas e vinte']
  ];
  const dias = [['Monday', 'segunda-feira'], ['Tuesday', 'terca-feira'], ['Friday', 'sexta-feira'], ['Sunday', 'domingo']];
  const lista = horas.map(([en, pt]) => ({ pt: 'Sao ' + pt + '.', en: 'It is ' + en + '.' }));
  for (const [en, pt] of dias) {
    lista.push({ pt: 'A aula e na ' + pt + '.', en: 'The class is on ' + en + '.' });
    lista.push({ pt: 'Eu trabalho na ' + pt + '.', en: 'I work on ' + en + '.' });
  }
  lista.push({ pt: 'Eu tenho vinte anos.', en: 'I am twenty years old.' });
  lista.push({ pt: 'Eu tenho quatro irmas.', en: 'I have four sisters.' });
  lista.push({ pt: 'Meu aniversario e em maio.', en: 'My birthday is in May.' });
  return lista;
}

function frasesFamilia() {
  const pessoas = [
    ['my mother', 'minha mae'], ['my father', 'meu pai'],
    ['my sister', 'minha irma'], ['my brother', 'meu irmao']
  ];
  const comidas = [['rice and beans', 'arroz e feijao'], ['fish', 'peixe'], ['water', 'agua'], ['coffee', 'cafe'], ['bread', 'pao']];
  const lista = [];
  for (const [en, pt] of pessoas) {
    lista.push({ pt: 'Esta e ' + pt + '.', en: 'This is ' + en + '.' });
    lista.push({ pt: 'Eu moro com ' + pt + '.', en: 'I live with ' + en + '.' });
  }
  for (const [en, pt] of comidas) {
    lista.push({ pt: 'Eu gosto de ' + pt + '.', en: 'I like ' + en + '.' });
    lista.push({ pt: 'Nos comemos ' + pt + '.', en: 'We eat ' + en + '.' });
  }
  return lista;
}

export default {
  level: 'a1',
  lessons: [
    { lessonId: '20000000-0000-0000-0000-000000000103', sentences: frasesPronomes() },
    { lessonId: '20000000-0000-0000-0000-000000000101', sentences: frasesToBe() },
    { lessonId: '20000000-0000-0000-0000-000000000104', sentences: frasesArtigos() },
    { lessonId: '20000000-0000-0000-0000-000000000102', sentences: frasesSimplePresent() },
    { lessonId: '20000000-0000-0000-0000-000000000105', sentences: frasesPreposicoes() },
    { lessonId: '20000000-0000-0000-0000-000000000106', sentences: frasesThereIsAre() },
    { lessonId: '20000000-0000-0000-0000-000000000107', sentences: frasesImperativos() },
    { lessonId: '20000000-0000-0000-0000-000000000108', sentences: frasesFrequencia() },
    { lessonId: '20000000-0000-0000-0000-000000000109', sentences: frasesNumeros() },
    { lessonId: '20000000-0000-0000-0000-000000000110', sentences: frasesFamilia() }
  ]
};