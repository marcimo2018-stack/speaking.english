# BASE DE CONHECIMENTO - ENGLISH AI

Conteudo fixo usado por scripts/atualizar-kit.ps1 para regenerar a documentacao.
Estado temporario fica em docs/ESTADO-DO-PROJETO.md.

## Arquitetura

    Navegador / PWA instalado
        -> VERCEL (HTML + bundle React + CSS + service worker + manifest)
        -> SUPABASE (Postgres + Auth + RLS): modulos, licoes, exercicios, progresso
        -> GOOGLE GEMINI (@google/genai): avaliacao de pronuncia
        -> Web Speech API: voz do ditado (no navegador)

Nao ha backend proprio. O backend e o Supabase.
A chave da Gemini hoje fica no frontend (VITE_); roadmap prevê Edge Function.

## Hospedagem

Codigo:   GitHub marcimo2018-stack/speaking.english (branch main)
Frontend: Vercel projeto speaking-english
          https://speaking-english-psi.vercel.app
Banco:    Supabase projeto oficial = subdominio de VITE_SUPABASE_URL
          (projeto oficial: lkaftlnzvehgtgfytawd - Speaking English)
IA:       Google Gemini, modelo em VITE_GEMINI_MODEL

## Variaveis de ambiente

VITE_SUPABASE_URL, VITE_SUPABASE_ANON_KEY, VITE_GEMINI_API_KEY, VITE_GEMINI_MODEL

Regras: .env sem BOM; reiniciar npm run dev apos mudar;
na Vercel marcar Production+Preview+Development;
depois de mudar, redeploy SEM Use existing Build Cache;
.env nunca é commitado nem entra no zip.

## Banco de dados

modules(id, slug, title, description, track, position, published,
        cefr_level, can_do, estimated_hours, timestamps)
lessons(id, module_id, slug, title, description, position, published,
        cefr_level, can_do, input_content, structure_content,
        explanation_pt, explanation_en, timestamps)
exercises(id, lesson_id, type, title, instructions, difficulty,
          position, data jsonb, published, timestamps)
user_progress(id, user_id, exercise_id, completed, score, attempts,
              score_history jsonb, last_result, last_attempt_at, timestamps)
user_learning_state(user_id, cefr_level, placement_completed,
                    placement_score, current_module_id, current_lesson_id)

RLS: conteudo SELECT publico apenas published=true;
progresso e estado somente para o dono (auth.uid()).

## Formato dos exercicios (data jsonb)

drag_drop:
    {"prompt":"PT","answer":"en sem ponto",
     "answerWords":["I","am"],"wordBank":["am","I","extra"]}
dictation:
    {"prompt":"Ouça e escreva exatamente em ingles.",
     "text":"EN.","translation":"PT."}
pronunciation:
    {"phrase":"EN.","translation":"PT.","hint":"dica PT"}

Sem apostrofo simples nos textos; JSON so com aspas duplas.

## Pedagogia

- Nivelamento inicial: 5 perguntas progressivas
- Regra de dominio: media das ultimas 3 tentativas >= 80% por exercicio
- Licoes travadas sequencialmente ate dominio da anterior
- Regra 30/20/50: Input / Estrutura / Output ativo
- A1/A2 explicacoes em portugues; B1 misto; B2+ ingles

## Gamificacao

XP = soma dos scores; nivel = floor(XP/500)+1;
streak = dias consecutivos com tentativa; % = concluidos/total.
Codigo em src/lib/utils.js.
Visitante: localStorage english_ai_guest_profile / _progress / _learning_state.

## PWA

vite-plugin-pwa: autoUpdate, injectRegister auto, manifest standalone,
icones 192/512/maskable/svg, workbox navigateFallback /index.html.
Registro em src/main.jsx. Icones: node scripts/generate-icons.mjs.

## Fluxos de atualizacao

Codigo: npm run dev -> git add/commit/push (Vercel publica)
Conteudo: supabase/TEMPLATE-novo-conteudo.sql -> UUIDs novos ->
          SQL Editor do projeto oficial -> sem deploy
Variaveis: .env local + Vercel + redeploy sem cache
Icones: node scripts/generate-icons.mjs -> commit -> push

## Convencoes

Telas em src/components; exercicios em src/components/exercises;
UI base em src/components/ui.jsx; integracoes em src/lib.
Seeds com UUIDs fixos 1000.../2000.../3000...; novo conteudo usa UUIDs aleatorios.
Sem vercel.json no repositorio. Arquivos criticos sem BOM.

## Troubleshooting (casos reais)

Found another Vite dev process -> matar porta 5173 ou --bypass-lock
Variaveis ignoradas / JSON invalid -> BOM do PowerShell 5.1
Invalid vercel.json -> arquivo removido (nao usar)
src refspec main does not match any -> commit falhou (identidade git)
relation public.modules does not exist -> SQL nao rodado ou projeto errado
Aviso .env so online -> build sem variaveis / redeploy com cache
Site preso em versao antiga -> service worker (janela anonima)
Erro de sintaxe no Supabase -> comando PowerShell colado no SQL Editor


