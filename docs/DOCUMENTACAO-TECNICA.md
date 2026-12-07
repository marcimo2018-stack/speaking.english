# DOCUMENTAÇÃO TÉCNICA — ENGLISH AI

Versão: 1.0
Objetivo: permitir continuar o desenvolvimento exatamente deste ponto.

============================================================
1. VISÃO GERAL
============================================================

PWA instalável de ensino de inglês com:

- Trilhas de Gramática Simplificada e Conversação Prática
- Lições progressivas com explicação curta em português
- 3 tipos de exercício:
  1) drag_drop: montagem de frases (arrastar/tocar, @dnd-kit)
  2) dictation: ditado (speechSynthesis normal/lenta + digitação)
  3) pronunciation: microfone (MediaRecorder) + nota e dicas da Gemini
- Login e-mail/senha (Supabase Auth) e modo visitante (localStorage)
- Gamificação: XP, nível, streak, anéis e barras de progresso

============================================================
2. ARQUITETURA
============================================================

    Navegador / app instalado
              |
              v
        VERCEL (HTML + bundle React + CSS + service worker + manifest)
              |
              +--> SUPABASE (Postgres + Auth + RLS): módulos, lições,
              |    exercícios, progresso, login
              +--> GOOGLE GEMINI (@google/genai): avaliação de pronúncia
              +--> Web Speech API: voz do ditado (roda no navegador)

- Não há backend próprio: o backend é o Supabase
- A chave da Gemini hoje vive no frontend (VITE_); roadmap prevê
  mover para Supabase Edge Function

============================================================
3. HOSPEDAGEM, CONTAS E ENDEREÇOS
============================================================

Código:      GitHub  https://github.com/marcimo2018-stack/speaking.english
             branch oficial: main (push = deploy automático)
Frontend:    Vercel  projeto speaking-english
             URL: https://speaking-english-psi.vercel.app
Banco/Auth:  Supabase projeto supabase-aqua-notebook
             ref = subdomínio de VITE_SUPABASE_URL
             ATENÇÃO: projeto ANTIGO abandonado com subdomínio
             lkaftlnzvehgtgfytawd — NÃO usar, NÃO rodar SQL nele
IA:          Google Gemini, modelo de VITE_GEMINI_MODEL
             (padrão gemini-2.5-flash)

============================================================
4. ESTRUTURA LOCAL (C:\projetos\english-ai-app)
============================================================

    english-ai-app/
    |- .env                        variáveis locais (fora do GitHub)
    |- .gitignore                  protege .env, node_modules, dist
    |- README.md
    |- index.html                  entrada Vite + metas PWA/iOS
    |- package.json
    |- vite.config.js              React + Tailwind v4 + VitePWA
    |- docs/
    |  |- DOCUMENTACAO-TECNICA.md
    |  |- HANDOFF-PARA-NOVA-IA.md
    |- public/
    |  |- icon.svg, icon-192.png, icon-512.png,
    |  |- icon-maskable-512.png, apple-touch-icon.png, _redirects
    |- scripts/
    |  |- generate-icons.mjs       gerador de PNG (node puro)
    |  |- gerar-zip-handoff.ps1    gera zip p/ handoff
    |- supabase/
    |  |- 002-modulos-3-e-4.sql
    |  |- TEMPLATE-novo-conteudo.sql
    |- src/
       |- main.jsx                 bootstrap + registerSW
       |- App.jsx                  estado global, auth, navegação
       |- index.css                Tailwind v4 + tema + animações
       |- lib/
       |  |- supabase.js           cliente, auth, progresso, visitante
       |  |- googleAI.js           Gemini, TTS, MediaRecorder
       |  |- utils.js              cn, normalize, shuffle, stats, sons
       |- components/
          |- ui.jsx                Button/Card/Badge/ProgressBar/
          |                        ProgressRing/Alert
          |- AuthScreen.jsx        login/cadastro/visitante
          |- HomeScreen.jsx        dashboard gamificado + trilhas
          |- LessonScreen.jsx      lição + lista de exercícios
          |- ExercisePlayer.jsx    player + salvamento de progresso
          |- exercises/
             |- DragDropExercise.jsx
             |- DictationExercise.jsx
             |- PronunciationExercise.jsx

============================================================
5. STACK
============================================================

React + Vite | Tailwind v4 (@tailwindcss/vite) | vite-plugin-pwa
@supabase/supabase-js | @google/genai | @dnd-kit/* | lucide-react
Web Speech API (ditado) | MediaRecorder (microfone)

============================================================
6. VARIÁVEIS DE AMBIENTE
============================================================

VITE_SUPABASE_URL       URL do Supabase oficial
VITE_SUPABASE_ANON_KEY  chave anon/public do MESMO projeto
VITE_GEMINI_API_KEY     chave da Gemini
VITE_GEMINI_MODEL       modelo (padrão gemini-2.5-flash)

Regras:
- .env em UTF-8 SEM BOM; reiniciar npm run dev após mudar
- Na Vercel: marcar Production + Preview + Development
- Após mudar na Vercel: redeploy SEM Use existing Build Cache
- .env nunca é commitado

============================================================
7. BANCO DE DADOS (SUPABASE)
============================================================

modules:    id, slug unique, title, description,
            track(grammar|conversation), position, published, timestamps
lessons:    id, module_id fk cascade, slug unique, title, description,
            position, published, timestamps
exercises:  id, lesson_id fk cascade,
            type(drag_drop|dictation|pronunciation), title,
            instructions, difficulty 1-5, position, data jsonb,
            published, timestamps
user_progress: id, user_id fk auth.users cascade,
            exercise_id fk cascade, completed, score 0-100, attempts,
            last_result jsonb, last_attempt_at, timestamps,
            UNIQUE(user_id, exercise_id)

RLS:
- modules/lessons/exercises: SELECT público (anon+authenticated)
  somente published = true
- user_progress: dono (auth.uid() = user_id) faz tudo

Triggers: set_updated_at() before update nas 4 tabelas
Índices: position por pai, type, user_id, exercise_id

Seed atual: 4 módulos, 8 lições, 24 exercícios
- SQL 001 (schema + módulos 1-2): rodado no SQL Editor
- SQL 002 (módulos 3-4): supabase/002-modulos-3-e-4.sql

============================================================
8. FORMATO data jsonb DOS EXERCÍCIOS
============================================================

drag_drop:
    {"prompt":"PT","answer":"en sem ponto",
     "answerWords":["I","am"],"wordBank":["am","I","extra"]}
dictation:
    {"prompt":"Ouça e escreva exatamente em ingles.",
     "text":"EN.","translation":"PT."}
pronunciation:
    {"phrase":"EN.","translation":"PT.","hint":"dica PT"}

Regras: sem apóstrofo simples nos textos; JSON só com aspas duplas;
wordBank = corretas + distrações.

============================================================
9. GAMIFICAÇÃO
============================================================

XP      = soma dos scores salvos (user_progress ou localStorage)
Nível   = floor(XP/500) + 1
Streak  = dias consecutivos com tentativa (hoje ou ontem)
% geral = concluídos / total
Código  = src/lib/utils.js: computeStats, getContinueLesson,
          getLessonProgress
Visitante = localStorage english_ai_guest_profile /
            english_ai_guest_progress

============================================================
10. PWA
============================================================

vite.config.js: registerType autoUpdate, injectRegister auto,
manifest standalone/portrait, cores #0f172a e #2563eb,
ícones 192/512/maskable512/svg,
workbox com navigateFallback /index.html, skipWaiting, clientsClaim
Registro: src/main.jsx (virtual:pwa-register, registerSW immediate)
Ícones: node scripts/generate-icons.mjs (regenerar e commitar)
Instalação: Chrome Android, Safari iOS, Chrome/Edge desktop

============================================================
11. FLUXOS DE ATUALIZAÇÃO
============================================================

CÓDIGO/INTERFACE:
    npm run dev -> git add . -> git commit -m "x" -> git push
    (Vercel publica sozinho)

CONTEÚDO PEDAGÓGICO:
    1) copiar supabase/TEMPLATE-novo-conteudo.sql
    2) UUIDs: 1..9 | ForEach-Object { [guid]::NewGuid().ToString() }
    3) rodar no SQL Editor do PROJETO OFICIAL
    4) sem deploy: app lê Supabase em runtime
    Convenção: salvar como supabase/NNN-nome.sql e commitar

VARIÁVEIS:
    Local: editar .env + reiniciar dev
    Vercel CLI: npx vercel link; para cada var/ambiente:
        npx vercel env rm NOME AMBIENTE --yes
        VALOR | npx vercel env add NOME AMBIENTE
    depois: npx vercel --prod --yes
    Vercel painel: Settings > Environment Variables + Redeploy
    SEM Use existing Build Cache

ÍCONES:
    node scripts/generate-icons.mjs -> commit public/ -> push

============================================================
12. CONVENÇÕES
============================================================

- Telas em src/components; exercícios em src/components/exercises
- UI base em src/components/ui.jsx; integrações em src/lib
- Seeds com UUIDs fixos 1000.../2000.../3000...; novo = aleatório
- .env/.json/.sql sem BOM
- NÃO existe vercel.json (removido); fallback SPA = workbox +
  public/_redirects

============================================================
13. TROUBLESHOOTING (CASOS REAIS)
============================================================

Found another Vite dev process      -> matar porta 5173 ou
                                       npm run dev -- --bypass-lock
Variáveis ignoradas / JSON invalid  -> BOM do PS 5.1; gravar com
                                       UTF8Encoding($false)
Invalid vercel.json                 -> arquivo removido do repo
src refspec main does not match any -> commit falhou; git config
                                       user.name/user.email e commitar
relation public.modules does not exist -> SQL no projeto errado;
                                       usar o oficial (VITE_SUPABASE_URL)
Aviso .env só online                -> build sem variáveis; env add nos
                                       3 ambientes + redeploy sem cache
Site preso em versão antiga         -> service worker; janela anônima ou
                                       F12 > Application > Unregister
Erro de sintaxe no Supabase         -> PowerShell colado no SQL Editor;
                                       lá entra apenas SQL

============================================================
14. HISTÓRICO DE ENTREGAS
============================================================

SQL 001  schema + RLS + seed 1-2
Bloco 1  config base, .env, lib/supabase.js, lib/googleAI.js
Bloco 2  app completo: telas + 3 exercícios
Bloco 3  ícones PNG + manifest
Bloco 4  supabase/002 + TEMPLATE
Bloco 5  UI gamificada
Bloco 6  README + documentação técnica
Bloco 7  handoff para outra IA
Bloco 8  kit de continuidade (docs + zip reutilizável)

============================================================
15. ROADMAP
============================================================

1) Tela de estatísticas e conquistas (computeStats + user_progress)
2) Edge Function Supabase para proteger a chave da Gemini
3) Domínio próprio + Site URL/Redirects no Supabase Auth
4) Módulos 5+ via TEMPLATE; revisão espaçada de erros
5) Painel admin de conteúdo (opcional)
6) Testes automatizados (Vitest/Playwright)

============================================================
16. CHEAT SHEET
============================================================

    cd C:\projetos\english-ai-app
    npm run dev | npm run build | npm run preview
    node scripts/generate-icons.mjs
    powershell -ExecutionPolicy Bypass -File scripts\gerar-zip-handoff.ps1
    git add . ; git commit -m "msg" ; git push
    npx vercel --prod --yes
    1..9 | ForEach-Object { [guid]::NewGuid().ToString() }

============================================================
17. CHECKLIST PARA CONTINUAR
============================================================

- [ ] Ler seções 3 e 4
- [ ] Conferir .env (projeto oficial)
- [ ] npm install && npm run dev
- [ ] Abrir docs/HANDOFF-PARA-NOVA-IA.md
- [ ] Executar a TAREFA ATUAL do roadmap

Fim da documentação.
