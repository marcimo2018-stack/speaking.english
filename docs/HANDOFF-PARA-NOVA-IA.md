# HANDOFF - CONTINUAR COM QUALQUER IA

Gerado automaticamente em 2026-12-07 18:01
Branch: main | Ultimo commit: 1470376 2026-12-07 Bloco 11: conteudo A1 completo com input, estrutura e output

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

## Tarefa atual
- Bloco 12: Tutor IA com Supabase Edge Function (proteger chave da Gemini).

## Concluido nesta sessao
- Bloco 11: Conteudo A1 completo (10 licoes com Input + Estrutura + Output).

## Fila de proximas tarefas
- Bloco 12: Tutor IA com Edge Function
- Dominio proprio + Site URL/Redirects no Supabase Auth
- Modulos A2/B1/B2/C1/C2
- Revisao espacada de exercicios errados
- Testes automatizados

## Avisos para a proxima IA
- Supabase oficial: supabase-aqua-notebook (subdominio de VITE_SUPABASE_URL)
- Projeto lkaftlnzvehgtgfytawd esta ABANDONADO
- Regra de dominio: media das ultimas 3 tentativas >= 80% por exercicio
- Licoes travadas sequencialmente ate dominio da anterior
- Nivelamento inicial obrigatorio antes das trilhas
- Modulo 1 agora tem 10 licoes A1 com input_content e structure_content


## 4. Ritual de fechamento de sessao

1) atualizar docs/ESTADO-DO-PROJETO.md
2) rodar: powershell -ExecutionPolicy Bypass -File scripts\atualizar-kit.ps1
3) testar online em janela anonima
