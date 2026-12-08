# HANDOFF - CONTINUAR COM QUALQUER IA

Gerado automaticamente em 2026-12-08 00:07
Branch: main | Ultimo commit: b8de8b8 2026-12-08 Kit atualizado automaticamente em 2026-12-08 00:05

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
- Escada CEFR completa A1-C2 (60 licoes) + conversacao A1/A2 (4) = 64 licoes
- Pronuncia: WAV 16kHz + JSON estruturado + retry/fallback de modelo
- Tutor IA via Edge Function (chave protegida no servidor)
- Revisao espacada, estatisticas, 12 conquistas
- Modo exploracao e nivel CEFR manual
- Painel admin de conteudo (CRUD sem SQL)
- Backup: exportar/importar conteudo JSON e progresso CSV

## Projeto oficial
- Supabase: lkaftlnzvehgtgfytawd
- Vercel: speaking-english
- URL: https://speaking-english-psi.vercel.app
- Admin: marcimo2018@gmail.com

## Tarefa atual
- Dominio proprio ou testes automatizados

## Fila
- Testes automatizados (Vitest/Playwright)
- Revisao espacada avancada (SM-2)
- Relatorios de progresso por periodo

## Avisos para a proxima IA
- NUNCA usar $home, $profile, $host, $input, $pwd como variavel de conteudo no PowerShell
- Gravar codigo com [System.IO.File]::WriteAllText e UTF8Encoding($false), caminho absoluto
- Backup em src/lib/backup.js; importacao exige admin
- RLS: escrita em conteudo apenas para quem esta em admin_users

## 4. Ritual de fechamento de sessao

1) atualizar docs/ESTADO-DO-PROJETO.md
2) rodar: powershell -ExecutionPolicy Bypass -File scripts\atualizar-kit.ps1
3) testar online em janela anonima
