begin;

alter table public.lessons add column if not exists teach_content jsonb;

update public.lessons set teach_content = $aula$
{
  "objetivo": "Dizer quem voce e, como esta e onde esta. Esta e a base de quase toda frase em ingles.",
  "situacao": "Voce conhece alguem num evento. Precisa dizer seu nome, sua profissao, como esta se sentindo e perguntar o mesmo da outra pessoa. Tudo isso usa o verbo to be.",
  "regra": "Em portugues existem dois verbos diferentes: ser e estar. Em ingles existe um so: to be. Ele muda de forma conforme a pessoa: am, is, are. Nao existe I is nem She am. A forma depende apenas do sujeito.",
  "formula": "sujeito + am / is / are + complemento",
  "tabela": {
    "colunas": ["Pessoa", "Forma", "Afirmativa", "Negativa", "Pergunta"],
    "linhas": [
      ["I", "am", "I am happy.", "I am not happy.", "Am I happy?"],
      ["You", "are", "You are ready.", "You are not ready.", "Are you ready?"],
      ["He / She / It", "is", "She is tired.", "She is not tired.", "Is she tired?"],
      ["We", "are", "We are students.", "We are not students.", "Are we students?"],
      ["They", "are", "They are here.", "They are not here.", "Are they here?"]
    ]
  },
  "exemplos": [
    { "en": "I am Brazilian.", "pt": "Eu sou brasileiro." },
    { "en": "She is my sister.", "pt": "Ela e minha irma." },
    { "en": "We are at home.", "pt": "Nos estamos em casa." },
    { "en": "He is a teacher.", "pt": "Ele e professor." },
    { "en": "It is cold today.", "pt": "Esta frio hoje." },
    { "en": "You are very kind.", "pt": "Voce e muito gentil." },
    { "en": "They are from Portugal.", "pt": "Eles sao de Portugal." },
    { "en": "I am not tired.", "pt": "Eu nao estou cansado." },
    { "en": "Is your mother at work?", "pt": "Sua mae esta no trabalho?" },
    { "en": "Are you ready to start?", "pt": "Voce esta pronto para comecar?" }
  ],
  "erros": [
    { "errado": "I have 30 years.", "certo": "I am 30 years old.", "porque": "Idade em ingles usa to be, nunca have." },
    { "errado": "She are my friend.", "certo": "She is my friend.", "porque": "He, She e It sempre usam is." },
    { "errado": "I am agree.", "certo": "I agree.", "porque": "Agree e verbo comum. Nao usa to be." },
    { "errado": "Are you have a car?", "certo": "Do you have a car?", "porque": "Posse usa do, nao to be." },
    { "errado": "He is teacher.", "certo": "He is a teacher.", "porque": "Profissao no singular exige o artigo a." }
  ],
  "diaadia": [
    { "contexto": "Apresentacao", "en": "Hi, I am Marcio. Nice to meet you.", "pt": "Oi, eu sou o Marcio. Prazer em conhecer voce." },
    { "contexto": "Reuniao", "en": "Sorry I am late.", "pt": "Desculpe, estou atrasado." },
    { "contexto": "WhatsApp", "en": "Are you free now?", "pt": "Voce esta livre agora?" },
    { "contexto": "Viagem", "en": "I am from Brazil.", "pt": "Eu sou do Brasil." },
    { "contexto": "Saude", "en": "I am not feeling well.", "pt": "Nao estou me sentindo bem." }
  ],
  "contraste": "Nao confunda ser/estar com ter. Fome, sede, frio, calor e idade usam to be: I am hungry, I am cold, I am 30 years old. Posse usa have: I have a car, I have two brothers.",
  "pronuncia": "am soa como em, is soa como iz, are soa como ar. Na fala rapida I am vira I am contraido e she is vira she is contraido. Aqui escrevemos a forma completa para voce fixar a estrutura.",
  "resumo": [
    "To be significa ser ou estar. Tres formas: am, is, are.",
    "I usa am. He, She, It usa is. You, We, They usa are.",
    "Negativa: acrescente not. Pergunta: coloque o verbo antes do sujeito."
  ]
}
$aula$::jsonb
where id = '20000000-0000-0000-0000-000000000101';

update public.lessons set teach_content = $aula$
{
  "objetivo": "Falar de rotinas, habitos, fatos e preferencias. E o tempo verbal mais usado no dia a dia.",
  "situacao": "Voce quer dizer que trabalha todos os dias, que gosta de cafe, que sua irma estuda a noite e perguntar se alguem joga futebol. Tudo isso e Simple Present.",
  "regra": "Use a forma base do verbo. A unica mudanca importante: com he, she e it o verbo ganha s. Para negar e perguntar use do ou does e volte o verbo a forma base. O s nunca aparece junto com does.",
  "formula": "I / You / We / They + verbo base    |    He / She / It + verbo + s",
  "tabela": {
    "colunas": ["Forma", "I / You / We / They", "He / She / It"],
    "linhas": [
      ["Afirmativa", "I work every day.", "She works every day."],
      ["Negativa", "I do not work.", "She does not work."],
      ["Pergunta", "Do you work?", "Does she work?"],
      ["Resposta curta", "Yes, I do. / No, I do not.", "Yes, she does. / No, she does not."]
    ]
  },
  "exemplos": [
    { "en": "I drink coffee every morning.", "pt": "Eu bebo cafe toda manha." },
    { "en": "She studies English at night.", "pt": "Ela estuda ingles a noite." },
    { "en": "We live in Sao Paulo.", "pt": "Nos moramos em Sao Paulo." },
    { "en": "He plays soccer on Sunday.", "pt": "Ele joga futebol no domingo." },
    { "en": "They eat rice and beans.", "pt": "Eles comem arroz e feijao." },
    { "en": "My father works in a bank.", "pt": "Meu pai trabalha em um banco." },
    { "en": "Do you like tea?", "pt": "Voce gosta de cha?" },
    { "en": "Does she speak English?", "pt": "Ela fala ingles?" },
    { "en": "I do not smoke.", "pt": "Eu nao fumo." },
    { "en": "It rains a lot here.", "pt": "Chove muito aqui." }
  ],
  "erros": [
    { "errado": "She like coffee.", "certo": "She likes coffee.", "porque": "Com he, she e it o verbo precisa do s." },
    { "errado": "Does she likes coffee?", "certo": "Does she like coffee?", "porque": "Depois de does o verbo volta a forma base." },
    { "errado": "I no like coffee.", "certo": "I do not like coffee.", "porque": "A negativa precisa de do not." },
    { "errado": "Are you like coffee?", "certo": "Do you like coffee?", "porque": "A pergunta usa do, nao o verbo to be." },
    { "errado": "He work here.", "certo": "He works here.", "porque": "Terceira pessoa do singular exige s." }
  ],
  "diaadia": [
    { "contexto": "Rotina", "en": "I get up at six and go to work.", "pt": "Eu acordo as seis e vou trabalhar." },
    { "contexto": "Preferencia", "en": "I like coffee, but I do not drink it at night.", "pt": "Eu gosto de cafe, mas nao bebo a noite." },
    { "contexto": "Trabalho", "en": "She manages the sales team.", "pt": "Ela gerencia a equipe de vendas." },
    { "contexto": "Estudo", "en": "We study English twice a week.", "pt": "Nos estudamos ingles duas vezes por semana." },
    { "contexto": "Fato", "en": "Water boils at one hundred degrees.", "pt": "A agua ferve a cem graus." }
  ],
  "contraste": "Simple Present e para habitos e fatos. Se a ação esta acontecendo agora, use Present Continuous. Compare: I work every day (rotina) com I am working now (agora).",
  "pronuncia": "O s final tem tres sons: s em works, z em plays, iz em watches. Nao acrescente uma silaba extra em works.",
  "resumo": [
    "Rotina e fatos usam a forma base do verbo.",
    "He, She, It: acrescente s ao verbo.",
    "Negativa e pergunta usam do ou does com o verbo na forma base."
  ]
}
$aula$::jsonb
where id = '20000000-0000-0000-0000-000000000102';

notify pgrst, 'reload schema';

commit;