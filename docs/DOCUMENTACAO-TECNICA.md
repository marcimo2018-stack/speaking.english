# DOCUMENTAÇÃO TÉCNICA — ENGLISH AI

Versão do documento: 1.0
Objetivo: permitir continuar o desenvolvimento exatamente deste ponto,
sem depender de memória ou de conversas antigas.

============================================================
1. VISÃO GERAL DO SISTEMA
============================================================

O English AI é um aplicativo web instalável (PWA) para ensino de inglês.

Funcionalidades centrais:

- Trilhas de Gramática Simplificada e Conversação Prática
- Lições progressivas com explicação curta em português
- Três modos de exercício:
  1) Montagem de frases (arrastar e soltar / toque)
  2) Ditado (áudio em velocidade normal e lenta + digitação)
  3) Pronúncia (microfone + avaliação por IA do Google Gemini)
- Login por e-mail/senha (Supabase Auth) e modo visitante (localStorage)
- Progresso, pontuação, XP, nível e sequência de dias
- Interface mobile-first, gamificada e responsiva

============================================================
2. ARQUITETURA
============================================================

    Navegador / Celular (app instalado ou link)
              |
              v
        VERCEL (arquivos estáticos)
        index.html + bundle React + CSS + service worker + manifest + ícones
              |
              |--- consultas de módulos/lições/exercícios e progresso
              |         v
              |    SUPABASE (Postgres + Auth + Row Level Security)
              |
              |--- áudio gravado para avaliação de pronúncia
              |         v
              |    GOOGLE GEMINI API (@google/genai)
              |
              |--- áudio do ditado e voz de referência
                        v
                   Web Speech API (speechSynthesis) no próprio navegador

Observações:

- Não existe backend próprio. O "backend" é o Supabase.
- A chave da Gemini hoje fica no frontend (variável VITE_).
  Isso é aceitável para testes, mas está no roadmap mover para Edge Function.
- O modo visitante salva progresso apenas no localStorage do dispositivo.

============================================================
3. HOSPEDAGEM, CONTAS E ENDEREÇOS
============================================================

CAMADA: Código-fonte
SERVIÇO: GitHub
ENDEREÇO: https://github.com/marcimo2018-stack/speaking.english
BRANCH OFICIAL: main
OBS: todo push na main gera deploy automático na Vercel

CAMADA: Frontend / PWA
SERVIÇO: Vercel
PROJETO: speaking-english
URL OFICIAL: https://speaking-english-psi.vercel.app
OBS: build = npm run build, saída = dist, framework = Vite

CAMADA: Banco de dados, autenticação e progresso
SERVIÇO: Supabase
PROJETO OFICIAL: supabase-aqua-notebook
IDENTIFICAÇÃO: o ref do projeto é o subdomínio de VITE_SUPABASE_URL
ATENÇÃO: existe um SEGUNDO projeto Supabase antigo (subdomínio
lkaftlnzvehgtgfytawd) que NÃO deve ser usado. Ele ficou como herança
dos primeiros testes. Qualquer SQL deve rodar no projeto oficial.

CAMADA: Inteligência artificial
SERVIÇO: Google Gemini API
MODELO PADRÃO: gemini-2.5-flash (configurável via VITE_GEMINI_MODEL)

============================================================
4. ESTRUTURA LOCAL DE PASTAS E ARQUIVOS
============================================================

Caminho no computador: C:\projetos\english-ai-app

    english-ai-app/
    |- .env                         variáveis locais (NUNCA vai ao GitHub)
    |- .gitignore                   protege .env, node_modules, dist
    |- README.md                    visão rápida do projeto
    |- index.html                   entrada Vite + metas de PWA/iOS
    |- package.json                 dependências e scripts
    |- vite.config.js               React + Tailwind v4 + VitePWA (manifest/workbox)
    |
    |- docs/
    |  |- DOCUMENTACAO-TECNICA.md   este documento
    |
    |- public/
    |  |- icon.svg                  ícone vetorial
    |  |- icon-192.png              ícone PWA 192
    |  |- icon-512.png              ícone PWA 512
    |  |- icon-maskable-512.png     ícone maskable 512
    |  |- apple-touch-icon.png      ícone iOS 180
    |  |- _redirects                fallback SPA p/ Netlify/Cloudflare
    |
    |- scripts/
    |  |- generate-icons.mjs        gerador de PNG sem dependências (node)
    |
    |- supabase/
    |  |- 002-modulos-3-e-4.sql     conteúdo dos módulos 3 e 4
    |  |- TEMPLATE-novo-conteudo.sql modelo oficial p/ novo conteúdo
    |
    |- src/
       |- main.jsx                  bootstrap React + registro do service worker
       |- App.jsx                   estado global, auth, navegação, header
       |- index.css                 Tailwind v4 + tema + animações
       |
       |- lib/
       |  |- supabase.js            cliente Supabase, auth, progresso, visitante
       |  |- googleAI.js            Gemini, speechSynthesis, MediaRecorder
       |  |- utils.js               cn, normalize, shuffle, stats, sons
       |
       |- components/
          |- ui.jsx                 Button, Card, Badge, ProgressBar,
          |                         ProgressRing, Alert
          |- AuthScreen.jsx         login/cadastro/visitante
          |- HomeScreen.jsx         dashboard gamificado + trilhas
          |- LessonScreen.jsx       lição + lista de exercícios
          |- ExercisePlayer.jsx     player com salvamento de progresso
          |
          |- exercises/
             |- DragDropExercise.jsx        @dnd-kit (arrastar + toque)
             |- DictationExercise.jsx       speechSynthesis + validação palavra a palavra
             |- PronunciationExercise.jsx   MediaRecorder + Gemini

============================================================
5. STACK TECNOLÓGICA
============================================================

- React + Vite
- Tailwind CSS v4 via @tailwindcss/vite
- vite-plugin-pwa (Workbox, registerType autoUpdate)
- @supabase/supabase-js
- @google/genai
- @dnd-kit/core, @dnd-kit/sortable, @dnd-kit/utilities
- lucide-react (ícones de interface)
- Web Speech API (speechSynthesis) para o ditado
- MediaRecorder API para captura de microfone

============================================================
6. VARIÁVEIS DE AMBIENTE
============================================================

NOME: VITE_SUPABASE_URL
PAPEL: URL do projeto Supabase oficial
ONDE: .env local e Vercel Environment Variables

NOME: VITE_SUPABASE_ANON_KEY
PAPEL: chave pública (anon/public) do MESMO projeto da URL
ONDE: .env local e Vercel Environment Variables

NOME: VITE_GEMINI_API_KEY
PAPEL: chave da API do Google Gemini
ONDE: .env local e Vercel Environment Variables

NOME: VITE_GEMINI_MODEL
PAPEL: modelo de IA (padrão gemini-2.5-flash)
ONDE: .env local e Vercel Environment Variables

Regras obrigatórias:

- Arquivo .env em UTF-8 SEM BOM (PowerShell 5.1 adiciona BOM com -Encoding UTF8)
- Sem aspas, sem espaços antes/depois do =
- Após alterar .env local, reiniciar npm run dev
- Na Vercel, cada variável deve estar marcada para Production, Preview e Development
- Após mudar variável na Vercel, é obrigatório novo deploy SEM cache de build
- .env nunca é commitado (está no .gitignore)

============================================================
7. BANCO DE DADOS (SUPABASE)
============================================================

TABELA: public.modules
COLUNAS: id uuid pk, slug unique, title, description,
         track (grammar|conversation), position int, published bool,
         created_at, updated_at

TABELA: public.lessons
COLUNAS: id uuid pk, module_id fk modules cascade, slug unique, title,
         description, position int, published bool, created_at, updated_at

TABELA: public.exercises
COLUNAS: id uuid pk, lesson_id fk lessons cascade,
         type (drag_drop|dictation|pronunciation), title, instructions,
         difficulty int 1-5, position int, data jsonb, published bool,
         created_at, updated_at

TABELA: public.user_progress
COLUNAS: id uuid pk, user_id fk auth.users cascade,
         exercise_id fk exercises cascade, completed bool,
         score int 0-100, attempts int, last_result jsonb,
         last_attempt_at timestamptz, created_at, updated_at,
         UNIQUE (user_id, exercise_id)

ROW LEVEL SECURITY:

- modules, lessons, exercises: SELECT público (anon e authenticated)
  apenas para published = true
- user_progress: SELECT/INSERT/UPDATE/DELETE somente para o próprio
  usuário (auth.uid() = user_id)

TRIGGERS:

- set_updated_at() em before update nas 4 tabelas

ÍNDICES:

- modules(track, position), lessons(module_id, position),
  exercises(lesson_id, position), exercises(type),
  user_progress(user_id), user_progress(exercise_id)

SEED ATUAL:

- 4 módulos, 8 lições, 24 exercícios (3 por lição: um de cada tipo)
- Script 001 (schema + módulos 1 e 2): rodado direto no SQL Editor
- Script 002 (módulos 3 e 4): supabase/002-modulos-3-e-4.sql

============================================================
8. FORMATO DOS EXERCÍCIOS (coluna data jsonb)
============================================================

Tipo drag_drop:

    {"prompt":"Frase em português.",
     "answer":"frase em ingles sem ponto final",
     "answerWords":["I","am","happy"],
     "wordBank":["am","I","happy","sad","You"]}

Tipo dictation:

    {"prompt":"Ouça e escreva exatamente em ingles.",
     "text":"I am happy.",
     "translation":"Eu estou feliz."}

Tipo pronunciation:

    {"phrase":"I am happy.",
     "translation":"Eu estou feliz.",
     "hint":"Pronuncie: ai ém ré-pi."}

Regras de conteúdo:

- Nunca usar apóstrofo simples ( ' ) dentro dos textos
- Dentro do JSON usar apenas aspas duplas
- wordBank contém as palavras corretas + distrações embaralháveis
- answerWords define a ordem correta esperada

============================================================
9. GAMIFICAÇÃO
============================================================

XP: soma de todas as pontuações salvas em user_progress
    (ou no localStorage, no modo visitante)
NÍVEL: floor(XP / 500) + 1
SEQUÊNCIA (streak): dias consecutivos com pelo menos uma tentativa,
    contando a partir de hoje ou de ontem
PROGRESSO GERAL: exercícios concluídos / total de exercícios

Implementação: src/lib/utils.js
    computeStats(progressMap, modules)
    getContinueLesson(modules, progressMap)
    getLessonProgress(lesson, progressMap)

Modo visitante:
    localStorage english_ai_guest_profile
    localStorage english_ai_guest_progress

============================================================
10. PWA (PROGRESSIVE WEB APP)
============================================================

Configuração em vite.config.js:

- registerType: autoUpdate
- injectRegister: auto
- manifest: id /, start_url /, scope /, display standalone,
  orientation portrait, background_color #0f172a, theme_color #2563eb
- ícones: icon-192.png, icon-512.png, icon-maskable-512.png, icon.svg
- workbox: globPatterns js/css/html/svg/png/woff/woff2,
  navigateFallback /index.html, skipWaiting, clientsClaim,
  cleanupOutdatedCaches

Registro do service worker: src/main.jsx
    import { registerSW } from 'virtual:pwa-register'
    registerSW({ immediate: true })

Ícones PNG: gerados por scripts/generate-icons.mjs (Node puro, sem libs).
Para regerar: node scripts/generate-icons.mjs e commitar public/.

Instalação pelo usuário:

- Android/Chrome: menu Instalar aplicativo
- iOS/Safari: Compartilhar > Adicionar à Tela de Início
- Desktop Chrome/Edge: ícone de instalar na barra de endereço

============================================================
11. FLUXOS DE ATUALIZAÇÃO DO SISTEMA
============================================================

11.1 CÓDIGO E INTERFACE

    npm run dev                      (testar local)
    git add .
    git commit -m "descrição"
    git push                         (Vercel publica sozinho)

11.2 CONTEÚDO PEDAGÓGICO (módulos, lições, exercícios)

    1) copiar supabase/TEMPLATE-novo-conteudo.sql
    2) gerar UUIDs:
       1..9 | ForEach-Object { [guid]::NewGuid().ToString() }
    3) substituir UUID_MODULO, UUID_LICAO, UUID_EXERCICIO_* e textos
    4) rodar no SQL Editor do PROJETO OFICIAL do Supabase
    5) NÃO precisa deploy: o app lê o Supabase em tempo de execução
    Convenção: salvar cada novo conteúdo como supabase/NNN-nome.sql
    e commitar no repositório para manter histórico versionado.

11.3 VARIÁVEIS DE AMBIENTE

    Local: editar .env e reiniciar npm run dev

    Vercel via CLI (recomendado, foi assim que funcionou):
        npx vercel link
        (responder: Y, scope marcimo2018-stack, Y, speaking-english)
        para cada variável e cada ambiente (production, preview, development):
            npx vercel env rm NOME AMBIENTE --yes
            VALOR | npx vercel env add NOME AMBIENTE
        npx vercel --prod --yes

    Vercel via painel: Settings > Environment Variables,
    marcar Production/Preview/Development, salvar,
    e Redeploy SEM marcar Use existing Build Cache.

11.4 ÍCONES

    node scripts/generate-icons.mjs
    git add public
    git commit -m "icons"
    git push

============================================================
12. CONVENÇÕES INTERNAS DO PROJETO
============================================================

- Componentes de tela em src/components
- Exercícios em src/components/exercises
- UI base centralizada em src/components/ui.jsx
- Integrações e utilitários em src/lib
- Seeds com UUIDs fixos padronizados:
  módulos 10000000-..., lições 20000000-..., exercícios 30000000-...
  Conteúdo NOVO deve usar UUIDs aleatórios.
- Arquivos .env e .sql/.json escritos SEM BOM
- Não existe vercel.json no repositório (foi removido: BOM invalidava).
  O fallback SPA vem do workbox navigateFallback e de public/_redirects.

============================================================
13. TROUBLESHOOTING (CASOS REAIS JÁ ENFRENTADOS)
============================================================

SINTOMA: Found another Vite dev process (PID ...)
CAUSA: dois servidores dev na porta 5173
SOLUÇÃO: matar processo da porta 5173 ou npm run dev -- --bypass-lock

SINTOMA: variáveis de ambiente ignoradas / JSON invalid
CAUSA: UTF-8 com BOM gerado pelo PowerShell 5.1
SOLUÇÃO: gravar com New-Object System.Text.UTF8Encoding $false

SINTOMA: Invalid vercel.json file provided
CAUSA: vercel.json com BOM
SOLUÇÃO: arquivo removido do projeto (não era necessário)

SINTOMA: src refspec main does not match any
CAUSA: commit nunca foi criado (identidade git ausente)
SOLUÇÃO: git config user.name / user.email e commitar de novo

SINTOMA: relation public.modules does not exist
CAUSA: SQL executado no projeto Supabase errado
SOLUÇÃO: executar no projeto oficial (subdomínio de VITE_SUPABASE_URL)

SINTOMA: aviso Configure o Supabase... apenas no site online
CAUSA: build da Vercel sem as variáveis (faltou Production ou Save,
       ou redeploy com cache)
SOLUÇÃO: env add nos 3 ambientes + redeploy sem Use existing Build Cache

SINTOMA: site preso em versão antiga
CAUSA: service worker / cache do navegador
SOLUÇÃO: janela anônima, ou F12 > Application > Unregister + Clear site data

SINTOMA: erro de sintaxe ao colar bloco no Supabase
CAUSA: script de PowerShell colado no SQL Editor
SOLUÇÃO: PowerShell roda só no Windows; no Supabase entra apenas SQL

============================================================
14. HISTÓRICO DE ENTREGAS
============================================================

SQL 001  schema + RLS + seed módulos 1 e 2 (Supabase SQL Editor)
Bloco 1  vite.config.js, index.css, icon.svg, .env, lib/supabase.js,
         lib/googleAI.js
Bloco 2  index.html, main.jsx, utils.js, ui.jsx, App.jsx, AuthScreen,
         HomeScreen, LessonScreen, ExercisePlayer e os 3 exercícios
Bloco 3  ícones PNG (scripts/generate-icons.mjs) + manifest atualizado
Bloco 4  supabase/002-modulos-3-e-4.sql + TEMPLATE-novo-conteudo.sql
Bloco 5  UI gamificada: dashboard, anéis, XP, streak, ícones por tipo
Bloco 6  README.md + docs/DOCUMENTACAO-TECNICA.md (este documento)

Commits de referência no GitHub:
    PWA: icones PNG 192/512/180 e manifest atualizado
    Conteudo: modulos 3 e 4 + template de crescimento
    UI gamificada: dashboard, aneis de progresso e visual novo

============================================================
15. ROADMAP — CONTINUAR DESTE PONTO
============================================================

1) Bloco 6 de código: tela de estatísticas e conquistas
   (aproveitar computeStats e user_progress)
2) Proteger a chave da Gemini: criar Supabase Edge Function
   que recebe o áudio e chama o Gemini; o frontend passa a chamar
   a função em vez da API direta
3) Domínio próprio: Vercel > Domains + ajustar Supabase Auth
   (Site URL e Redirect URLs)
4) Crescer conteúdo: módulos 5+ usando o TEMPLATE,
   e futuramente revisão espaçada dos exercícios errados
5) Painel administrativo de conteúdo (opcional)
6) Testes automatizados (Vitest / Playwright)
7) Analytics de uso (Vercel Analytics ou consultas no Supabase)

============================================================
16. CHEAT SHEET DE COMANDOS
============================================================

    cd C:\projetos\english-ai-app
    npm run dev
    npm run build
    npm run preview
    node scripts/generate-icons.mjs
    git add .
    git commit -m "mensagem"
    git push
    npx vercel --prod --yes
    1..9 | ForEach-Object { [guid]::NewGuid().ToString() }
    Get-Content supabase\002-modulos-3-e-4.sql -Raw | Set-Clipboard

============================================================
17. CHECKLIST IMEDIATO PARA CONTINUAR O DESENVOLVIMENTO
============================================================

- [ ] Ler seções 3 e 4 (hospedagem e estrutura)
- [ ] Confirmar no .env o projeto Supabase oficial
- [ ] npm install e npm run dev para ver o estado atual
- [ ] Abrir o README.md e este documento no editor
- [ ] Escolher o próximo item do roadmap (seção 15)

Fim da documentação.
