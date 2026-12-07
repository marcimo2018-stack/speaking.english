# HANDOFF — COMO CONTINUAR O DESENVOLVIMENTO COM OUTRA IA

Objetivo: permitir que QUALQUER IA ou desenvolvedor continue este
projeto exatamente do ponto atual, sem depender do histórico de
conversas anteriores.

============================================================
1. O QUE ENVIAR PARA A NOVA IA (em ordem de importância)
============================================================

1) Este arquivo (HANDOFF-PARA-NOVA-IA.md)
2) docs/DOCUMENTACAO-TECNICA.md
3) README.md
4) Se a IA aceitar arquivos/anexos, enviar também:
   - vite.config.js
   - package.json
   - src/lib/supabase.js
   - src/lib/googleAI.js
   - src/lib/utils.js
   - src/App.jsx
   - src/components/ui.jsx
   - supabase/TEMPLATE-novo-conteudo.sql
5) Melhor cenário: dar acesso ao repositório completo
   https://github.com/marcimo2018-stack/speaking.english

============================================================
2. PROMPT PRONTO PARA COLAR NA NOVA IA
============================================================

Copie e cole o texto abaixo como primeira mensagem para a nova IA:

---- INICIO DO PROMPT ----
Você é um Engenheiro de Software Sênior especialista em React, Vite,
PWA, Supabase e Google Gemini API.

Você vai CONTINUAR o desenvolvimento de um projeto existente chamado
English AI (PWA de ensino de inglês). O projeto NÃO deve ser recriado
do zero: você vai modificar e estender os arquivos existentes.

Antes de escrever qualquer código:
1. Leia os arquivos anexados: HANDOFF-PARA-NOVA-IA.md e
   DOCUMENTACAO-TECNICA.md. Eles são a memória do projeto.
2. Respeite as REGRAS DE ENTREGA abaixo.
3. Trabalhe sobre o ESTADO ATUAL descrito no handoff.
4. Execute apenas a TAREFA ATUAL descrita no handoff e aguarde minha
   confirmação antes de passar para a próxima.

REGRAS DE ENTREGA OBRIGATÓRIAS:
- Entregar comandos prontos para Windows PowerShell 5.1, usando
  New-Item, Set-Content com here-strings @' ... '@ e -Encoding UTF8.
- Para .env, .json e .sql usar gravação SEM BOM
  (New-Object System.Text.UTF8Encoding $false).
- Eu NÃO crio pastas nem arquivos manualmente: os comandos criam tudo.
- Dividir a entrega em blocos lógicos para evitar truncamento.
  Nenhum arquivo pode ficar incompleto ou com trechos omitidos.
- Nunca usar vercel.json no repositório.
- SQL roda apenas no Supabase (projeto oficial indicado na
  documentação), nunca confundir com PowerShell.
- Manter funcionando: PWA autoUpdate, modo visitante localStorage,
  login Supabase, os 3 tipos de exercício e a gamificação.

Ao terminar cada bloco, atualizar a documentação:
- seção 14 (histórico de entregas)
- seção 15 (roadmap)
- seção 4 do handoff (estado atual e tarefa atual)
---- FIM DO PROMPT ----

============================================================
3. REGRAS TÉCNICAS QUE A NOVA IA DEVE RESPEITAR
============================================================

- Windows PowerShell 5.1: -Encoding UTF8 gera BOM; onde for crítico
  (.env, json, sql) gravar com UTF8Encoding($false)
- Não criar vercel.json (BOM invalidava o arquivo na Vercel)
- SQL somente no projeto Supabase oficial (subdomínio de
  VITE_SUPABASE_URL = supabase-aqua-notebook); existe um projeto
  antigo ABANDONADO (subdomínio lkaftlnzvehgtgfytawd)
- Variáveis VITE_ na Vercel devem estar em Production, Preview e
  Development; após mudar, redeploy SEM Use existing Build Cache
- Seeds usam UUIDs fixos (1000.../2000.../3000...); conteúdo novo usa
  UUIDs aleatórios
- Nunca usar apóstrofo simples dentro de textos SQL/JSON
- PWA: não quebrar manifest, ícones PNG e service worker
- Modo visitante (localStorage) precisa continuar funcionando
  mesmo sem login

============================================================
4. ESTADO ATUAL DO PROJETO (ATUALIZAR A CADA ENTREGA)
============================================================

Data do último estado: dezembro/2026
Versão online: https://speaking-english-psi.vercel.app
Repositório: https://github.com/marcimo2018-stack/speaking.english (main)

Concluído:
- Blocos 1 a 6 de código + SQL 001 e 002
- PWA instalável com autoUpdate e ícones PNG
- Login e-mail/senha + modo visitante
- 4 módulos, 8 lições, 24 exercícios no Supabase oficial
- UI gamificada (XP, nível, streak, anéis de progresso)
- Documentação técnica completa + este handoff
- Variáveis de ambiente configuradas local e na Vercel

TAREFA ATUAL (próxima a executar):
- Bloco 6 de código: tela de estatísticas e conquistas,
  aproveitando computeStats() e a tabela user_progress

FILA DEPOIS DA TAREFA ATUAL:
1) Supabase Edge Function para proteger a chave da Gemini
2) Domínio próprio + ajuste de Site URL/Redirects no Supabase Auth
3) Novos módulos de conteúdo via supabase/TEMPLATE-novo-conteudo.sql
4) Revisão espaçada de exercícios errados
5) Painel administrativo de conteúdo (opcional)
6) Testes automatizados (Vitest/Playwright)

============================================================
5. RITUAL DE FECHAMENTO DE CADA SESSÃO (IMPORTANTE)
============================================================

Ao final de qualquer sessão de desenvolvimento, com qualquer IA:

1) pedir para a IA atualizar:
   - docs/DOCUMENTACAO-TECNICA.md seções 14 e 15
   - docs/HANDOFF-PARA-NOVA-IA.md seção 4
2) commitar e dar push:
       git add .
       git commit -m "descricao"
       git push
3) testar online em janela anônima

Isso mantém a documentação como MEMÓRIA VIVA do projeto:
a próxima IA sempre começa lendo o estado real, não um estado antigo.

============================================================
6. COMO EMPACOTAR O PROJETO PARA ENVIAR A UMA IA
============================================================

Para gerar um zip sem node_modules, dist e sem o .env (segredo):

    $src = 'C:\projetos\english-ai-app'
    $tmp = Join-Path $env:TEMP 'english-ai-handoff'
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
    robocopy $src $tmp /E /XD node_modules dist .vercel /XF .env | Out-Null
    Compress-Archive -Path (Join-Path $tmp '*') -DestinationPath (Join-Path $env:USERPROFILE 'Desktop\english-ai-handoff.zip') -Force

O zip aparece na Área de Trabalho, pronto para anexar na nova IA.
NUNCA envie o arquivo .env para nenhuma IA ou serviço externo.
