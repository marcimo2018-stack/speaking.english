# HANDOFF — CONTINUAR O DESENVOLVIMENTO COM QUALQUER IA

============================================================
1. O QUE ENVIAR PARA A NOVA IA
============================================================

1) este arquivo
2) docs/DOCUMENTACAO-TECNICA.md
3) o zip gerado por scripts/gerar-zip-handoff.ps1
   (ou o repositório completo)

============================================================
2. PROMPT PRONTO (colar como 1a mensagem na nova IA)
============================================================

---- INICIO DO PROMPT ----
Você é um Engenheiro de Software Sênior especialista em React, Vite,
PWA, Supabase e Google Gemini API.

Você vai CONTINUAR o projeto existente English AI (PWA de ensino de
inglês). NÃO recrie o projeto: modifique e estenda os arquivos.

Antes de codar:
1. Leia HANDOFF-PARA-NOVA-IA.md e DOCUMENTACAO-TECNICA.md anexados.
2. Respeite as REGRAS DE ENTREGA abaixo.
3. Trabalhe sobre o ESTADO ATUAL do handoff.
4. Execute só a TAREFA ATUAL e aguarde confirmação para a próxima.

REGRAS DE ENTREGA OBRIGATÓRIAS:
- Comandos prontos para Windows PowerShell 5.1 com New-Item,
  Set-Content e here-strings @' ... '@, -Encoding UTF8.
- .env/.json/.sql gravados SEM BOM (UTF8Encoding $false).
- Eu não crio arquivos manualmente: os comandos criam tudo.
- Dividir em blocos sem truncamento; nenhum arquivo incompleto.
- Nunca criar vercel.json.
- SQL apenas no Supabase oficial; PowerShell apenas no Windows.
- Manter funcionando: PWA autoUpdate, visitante localStorage,
  login Supabase, 3 tipos de exercício, gamificação.

Ao fechar cada bloco, atualizar: seção 14 e 15 da documentação
técnica e seção 4 deste handoff.
---- FIM DO PROMPT ----

============================================================
3. REGRAS TÉCNICAS CRÍTICAS
============================================================

- PS 5.1 -Encoding UTF8 gera BOM: onde for crítico usar
  New-Object System.Text.UTF8Encoding $false
- Sem vercel.json no repositório
- SQL só no Supabase oficial (supabase-aqua-notebook); o projeto
  lkaftlnzvehgtgfytawd está ABANDONADO
- VITE_ na Vercel em Production+Preview+Development; redeploy sem cache
- Seeds com UUIDs fixos; conteúdo novo com UUIDs aleatórios
- Sem apóstrofo simples em textos SQL/JSON
- Não quebrar manifest/ícones/service worker
- Modo visitante deve continuar funcionando sem login

============================================================
4. ESTADO ATUAL (ATUALIZAR A CADA ENTREGA)
============================================================

Online: https://speaking-english-psi.vercel.app
Repo: https://github.com/marcimo2018-stack/speaking.english (main)

Concluído: Blocos 1-8, SQL 001/002, PWA com ícones, login+visitante,
4 módulos / 8 lições / 24 exercícios, UI gamificada, docs, handoff,
env local e Vercel configurados.

TAREFA ATUAL: Bloco 6 de código — tela de estatísticas e conquistas
(computeStats + user_progress).

FILA: Edge Function Gemini -> domínio próprio -> módulos 5+ ->
revisão espaçada -> painel admin -> testes automatizados.

============================================================
5. RITUAL DE FECHAMENTO DE SESSÃO
============================================================

1) IA atualiza doc técnica (14/15) e este handoff (seção 4)
2) git add . ; git commit -m "..." ; git push
3) testar online em janela anônima
4) regenerar o zip se for trocar de IA:
   powershell -ExecutionPolicy Bypass -File scripts\gerar-zip-handoff.ps1

============================================================
6. SEGURANÇA
============================================================

NUNCA enviar .env ou chaves para IAs/serviços externos.
O zip do handoff exclui .env automaticamente.
