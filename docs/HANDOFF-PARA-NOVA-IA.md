# HANDOFF - CONTINUAR COM QUALQUER IA

Gerado automaticamente em 2026-12-07 20:34
Branch: main | Ultimo commit: 76643ff 2026-12-07 Kit atualizado automaticamente em 2026-12-07 20:29

## 1. O que enviar para a nova IA

1) este arquivo
2) docs/DOCUMENTACAO-TECNICA.md
3) english-ai-handoff.zip (Area de Trabalho) ou o repositorio

## 2. Prompt pronto (colar como primeira mensagem)

---- INICIO DO PROMPT ----
Voce e um Engenheiro de Software Senior especialista em React, Vite,
PWA, Supabase e Google Gemini API.
Voce vai CONTINUAR o projeto existente English AI (PWA de ensino de ingles).
NAO recrie o projeto: modifique e estenda os arquivos existentes.
Antes de codar:
1. Leia HANDOFF-PARA-NOVA-IA.md e DOCUMENTACAO-TECNICA.md anexados.
2. Respeite as REGRAS DE ENTREGA abaixo.
3. Trabalhe sobre o ESTADO ATUAL deste handoff.
4. Execute somente a TAREFA ATUAL e aguarde confirmacao.
REGRAS DE ENTREGA OBRIGATORIAS:
- Comandos prontos para Windows PowerShell 5.1 com New-Item,
  Set-Content e here-strings, -Encoding UTF8.
- .env/.json/.sql gravados SEM BOM (UTF8Encoding $false).
- Eu nao crio arquivos manualmente: os comandos criam tudo.
- Dividir em blocos sem truncamento; nenhum arquivo incompleto.
- Nunca criar vercel.json.
- SQL apenas no Supabase oficial; PowerShell apenas no Windows.
- Manter funcionando: PWA autoUpdate, visitante localStorage,
  login Supabase, 3 tipos de exercicio, gamificacao, travas 80%.
Ao fechar cada bloco: rodar scripts/atualizar-kit.ps1.
---- FIM DO PROMPT ----

## 3. Estado atual

# ESTADO DO PROJETO

## Sistema funcionando
- PWA, login, visitante, nivelamento CEFR, travas 80%
- A1 (10), A2 (10), B1 (10), B2 (10) + conversacao A1/A2
- Pronuncia: WAV 16kHz + JSON estruturado + retry/fallback
- Tutor IA, revisao espacada, estatisticas, conquistas

## Projeto oficial
- Supabase: lkaftlnzvehgtgfytawd
- Vercel: speaking-english
- URL: https://speaking-english-psi.vercel.app

## Tarefa atual
- Bloco 19: Conteudo C1 ou Dominio proprio ou Modo exploracao

## Avisos para a proxima IA
- SQL B2 em supabase/009-conteudo-b2.sql
- B2+ tem explanation_pt nulo e instrucoes em ingles
- Gemini: responseMimeType application/json + responseSchema
- Sempre converter audio para WAV antes de enviar


## 4. Ritual de fechamento de sessao

1) atualizar docs/ESTADO-DO-PROJETO.md
2) rodar: powershell -ExecutionPolicy Bypass -File scripts\atualizar-kit.ps1
3) testar online em janela anonima
