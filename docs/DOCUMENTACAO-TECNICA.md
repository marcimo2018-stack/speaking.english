# DOCUMENTACAO TECNICA - ENGLISH AI

Gerada automaticamente por scripts/atualizar-kit.ps1
Data: 2026-12-09 21:49
Branch: main
Ultimo commit: 13550c5 2026-12-09 Aluno escolhe voz masculina ou feminina; gerador Kokoro com duas vozes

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




============================================================
ANEXO A - ARVORE DE ARQUIVOS (automatico)
============================================================

.env.local
.git
.gitignore
.oxlintrc.json
.vercel
dist
docs
docs\DOCUMENTACAO-TECNICA.md
docs\ESTADO-DO-PROJETO.md
docs\HANDOFF-PARA-NOVA-IA.md
index.html
node_modules
package.json
package-lock.json
public
public\_redirects
public\apple-touch-icon.png
public\favicon.svg
public\icon.svg
public\icon-192.png
public\icon-512.png
public\icon-maskable-512.png
public\icons.svg
README.md
scripts
scripts\.ai-enc-secret
scripts\.supabase-token
scripts\atualizar-kit.ps1
scripts\base-conhecimento.md
scripts\dados-exercicios
scripts\dados-exercicios\a1.mjs
scripts\dados-exercicios\a2.mjs
scripts\dados-exercicios\b1.mjs
scripts\dados-exercicios\b2.mjs
scripts\dados-exercicios\c1.mjs
scripts\dados-exercicios\c2.mjs
scripts\definir-ia.mjs
scripts\diag-ia.mjs
scripts\generate-icons.mjs
scripts\gerar-audios.mjs
scripts\gerar-audios-kokoro.mjs
scripts\gerar-aulas.mjs
scripts\gerar-exercicios.mjs
scripts\gerar-zip-handoff.ps1
scripts\kokoro-local.mjs
scripts\lib-gerador.mjs
scripts\listar-gemini.mjs
scripts\sincronizar-tudo.ps1
scripts\sondar-qwen-tts.mjs
scripts\sondar-tts.mjs
scripts\sql-base.sql
scripts\status-audios.mjs
scripts\testar-ia.mjs
scripts\testar-kokoro.mjs
scripts\testar-provedor.mjs
scripts\testar-tts-gemini.mjs
src
src\App.css
src\App.jsx
src\assets
src\assets\hero.png
src\assets\react.svg
src\assets\vite.svg
src\components
src\components\AdminScreen.jsx
src\components\AulaIaCard.jsx
src\components\AulaRica.jsx
src\components\AuthScreen.jsx
src\components\ExercisePlayer.jsx
src\components\exercises
src\components\exercises\DictationExercise.jsx
src\components\exercises\DragDropExercise.jsx
src\components\exercises\PronunciationExercise.jsx
src\components\HomeScreen.jsx
src\components\LessonScreen.jsx
src\components\PlacementScreen.jsx
src\components\ReviewScreen.jsx
src\components\SettingsScreen.jsx
src\components\StatsScreen.jsx
src\components\TutorScreen.jsx
src\components\ui.jsx
src\index.css
src\lib
src\lib\admin.js
src\lib\backup.js
src\lib\googleAI.js
src\lib\supabase.js
src\lib\theme.js
src\lib\tutor.js
src\lib\utils.js
src\lib\voz.js
src\main.jsx
supabase
supabase\.temp
supabase\.temp\cli-latest
supabase\.temp\linked-project.json
supabase\002-modulos-3-e-4.sql
supabase\003-fundacao-cefr.sql
supabase\004-conteudo-a1-completo.sql
supabase\005-reparo-estado.sql
supabase\006-conteudo-a2-completo.sql
supabase\007-normalizacao.sql
supabase\008-conteudo-b1.sql
supabase\009-conteudo-b2.sql
supabase\010-conteudo-c1.sql
supabase\011-conteudo-c2.sql
supabase\012-admin.sql
supabase\013-a1-mais-exercicios.sql
supabase\014-a2-mais-exercicios.sql
supabase\015-b1-mais-exercicios.sql
supabase\016-ai-settings.sql
supabase\017-aula-profunda.sql
supabase\018-ai-rpc.sql
supabase\019-ai-rpc-fix.sql
supabase\020-ai-runtime-config.sql
supabase\021-ai-config-write.sql
supabase\022-admin-write.sql
supabase\023-bucket-audios.sql
supabase\functions
supabase\functions\_shared
supabase\functions\_shared\ai.ts
supabase\functions\ai-config
supabase\functions\ai-config\index.ts
supabase\functions\ai-generate
supabase\functions\ai-generate\index.ts
supabase\functions\ai-teach
supabase\functions\ai-teach\index.ts
supabase\functions\evaluate-pronunciation
supabase\functions\evaluate-pronunciation\index.ts
supabase\functions\tutor
supabase\functions\tutor\index.ts
supabase\gerados
supabase\gerados\audios-cache.json
supabase\gerados\audios-falhas.json
supabase\gerados\aulas-a1-parte1.sql
supabase\gerados\aulas-backup.json
supabase\gerados\aulas-falhas.json
supabase\gerados\aulas-parte1.sql
supabase\gerados\aulas-parte10.sql
supabase\gerados\aulas-parte11.sql
supabase\gerados\aulas-parte2.sql
supabase\gerados\aulas-parte3.sql
supabase\gerados\aulas-parte4.sql
supabase\gerados\aulas-parte5.sql
supabase\gerados\aulas-parte6.sql
supabase\gerados\aulas-parte7.sql
supabase\gerados\aulas-parte8.sql
supabase\gerados\aulas-parte9.sql
supabase\gerados\aulas-progresso.json
supabase\gerados\definir-ia.sql
supabase\gerados\exercicios-a1-parte1.sql
supabase\gerados\exercicios-a1-parte2.sql
supabase\gerados\exercicios-a2-parte1.sql
supabase\gerados\exercicios-a2-parte2.sql
supabase\gerados\exercicios-b1-parte1.sql
supabase\gerados\exercicios-b1-parte2.sql
supabase\gerados\exercicios-b2-parte1.sql
supabase\gerados\exercicios-b2-parte2.sql
supabase\gerados\exercicios-c1-parte1.sql
supabase\gerados\exercicios-c1-parte2.sql
supabase\gerados\exercicios-c2-parte1.sql
supabase\gerados\exercicios-c2-parte2.sql
supabase\gerados\kokoro-af_bella.wav
supabase\gerados\kokoro-af_heart.wav
supabase\gerados\kokoro-am_adam.wav
supabase\gerados\kokoro-bf_emma.wav
supabase\gerados\tts-gemini_3_8_flash_tts-Charon.wav
supabase\gerados\tts-gemini_3_8_flash_tts-Kore.wav
supabase\gerados\tts-gemini_3_8_flash_tts-Puck.wav
supabase\TEMPLATE-novo-conteudo.sql
vite.config.js

============================================================
ANEXO B - DEPENDENCIAS (automatico)
============================================================

dependencies: @dnd-kit/core ^6.3.1, @dnd-kit/sortable ^10.0.0, @dnd-kit/utilities ^3.2.2, @google/genai ^3.7.0, @supabase/supabase-js ^2.120.0, kokoro-js ^1.2.1, lucide-react ^1.88.0, react ^19.3.1, react-dom ^19.3.1
devDependencies: @tailwindcss/vite ^4.3.5, @types/react ^19.3.0, @types/react-dom ^19.3.0, @vitejs/plugin-react ^6.3.0, oxlint ^1.94.0, tailwindcss ^4.3.5, vite ^8.4.0, vite-plugin-pwa ^2.0.0

============================================================
ANEXO C - VARIAVEIS DE AMBIENTE (somente nomes)
============================================================

VITE_SUPABASE_URL
VITE_SUPABASE_ANON_KEY
VITE_GEMINI_API_KEY
VITE_GEMINI_MODEL
AI_ENC_SECRET

============================================================
ANEXO D - ARQUIVOS SQL DE CONTEUDO
============================================================

002-modulos-3-e-4.sql
003-fundacao-cefr.sql
004-conteudo-a1-completo.sql
005-reparo-estado.sql
006-conteudo-a2-completo.sql
007-normalizacao.sql
008-conteudo-b1.sql
009-conteudo-b2.sql
010-conteudo-c1.sql
011-conteudo-c2.sql
012-admin.sql
013-a1-mais-exercicios.sql
014-a2-mais-exercicios.sql
015-b1-mais-exercicios.sql
016-ai-settings.sql
017-aula-profunda.sql
018-ai-rpc.sql
019-ai-rpc-fix.sql
020-ai-runtime-config.sql
021-ai-config-write.sql
022-admin-write.sql
023-bucket-audios.sql
TEMPLATE-novo-conteudo.sql

============================================================
ANEXO E - HISTORICO GIT (ultimos 25 commits)
============================================================

13550c5 Aluno escolhe voz masculina ou feminina; gerador Kokoro com duas vozes
f374116 Audio fixo: bucket, gerador TTS e player com audio_url
22302eb Kit atualizado automaticamente em 2026-12-08 23:19
44d5815 Kit atualizado automaticamente em 2026-12-08 03:20
869f8cb Geracao de aulas e exercicios lendo com login do usuario
3d9e210 Admin: buscar modelos do provedor e escolher em lista
ef35c3a Teste de chave com max_tokens maior e erro detalhado; script local de provedor
04272bc Admin tem acesso livre a todos os modulos e licoes
a2f9c57 Aula profunda em 3 chamadas curtas, erro detalhado e lote com forcar
63e0b92 Aula longa: geracao em 3 passes, reforco de minimos, passos, vocabulario e checklist
a94a31b Aprofundar aula com IA: individual e em lote por modulo
76dfef7 Aula profunda: tela Aprender/Praticar e conteudo rico em A1
1f17ee2 Tema claro/escuro com sol e lua, tipografia de aula legivel
4e8690f Admin: gerar licao completa e exercicios com chave propria de IA
f5a9f3b Kit atualizado automaticamente em 2026-12-08 01:33
ec6bf8b redeploy
aa98024 Kit atualizado automaticamente em 2026-12-08 01:03
c68182f Kit atualizado automaticamente em 2026-12-08 00:07
b8de8b8 Kit atualizado automaticamente em 2026-12-08 00:05
79b6b99 Kit atualizado automaticamente em 2026-12-08 00:05
e671aa0 Kit atualizado automaticamente em 2026-12-07 23:59
6eb75f7 Kit atualizado automaticamente em 2026-12-07 23:52
2780c9f Kit atualizado automaticamente em 2026-12-07 23:44
90db576 Kit atualizado automaticamente em 2026-12-07 23:42
2a8f172 Kit atualizado automaticamente em 2026-12-07 23:40

============================================================
ANEXO F - ESTADO ATUAL E PROXIMAS TAREFAS
============================================================

# ESTADO DO PROJETO

## Sistema funcionando
- Escada CEFR completa A1-C2 (60 licoes) + conversacao A1/A2 (4) = 64 licoes
- Volume de exercicios ampliado por gerador (1692 gerados)
- Pronuncia: WAV 16kHz + JSON estruturado + retry/fallback
- Tutor IA via Edge Function (chave protegida)
- Revisao espacada, estatisticas, conquistas
- Modo exploracao, nivel CEFR manual
- Painel admin de conteudo (CRUD sem SQL)
- Backup: exportar/importar conteudo JSON e progresso CSV

## Gerador de exercicios
- Motor: scripts/gerar-exercicios.mjs
- Helpers: scripts/lib-gerador.mjs
- Bancos: scripts/dados-exercicios/{a1,a2,b1,b2,c1,c2}.mjs
- Saida: supabase/gerados/exercicios-<nivel>-parteN.sql
- IDs deterministicos (sha1) -> rodar de novo nao duplica
- Comandos:
    node scripts/gerar-exercicios.mjs --todos --por-licao 15
    node scripts/gerar-exercicios.mjs --nivel a1 --por-licao 30 --inicio 26
    node scripts/gerar-exercicios.mjs --todos --dry-run

## Projeto oficial
- Supabase: lkaftlnzvehgtgfytawd
- Vercel: speaking-english
- URL: https://speaking-english-psi.vercel.app
- Admin: marcimo2018@gmail.com

## Tarefa atual
- Ampliar bancos de frases (mais variedade) ou dominio proprio

## Avisos para a proxima IA
- NUNCA usar $home, $profile, $host, $input, $pwd como variavel de conteudo no PowerShell
- Gravar codigo com [System.IO.File]::WriteAllText + UTF8Encoding($false), caminho absoluto
- Blocos grandes devem ser divididos; verificar primeira linha apos gravar
- RLS: escrita em conteudo apenas para admin_users
