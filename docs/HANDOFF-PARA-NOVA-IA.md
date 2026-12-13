# HANDOFF - CONTINUAR COM QUALQUER IA

Gerado automaticamente em 2026-12-13 02:23
Branch: main | Ultimo commit: 610e572 2026-12-13 Trilha Conversacao Real completa A1-B2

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

# ESTADO DO PROJETO â€” Speaking English

## Identidade
- Nome: Speaking English | logo bandeiras EUA+UK
- URL: https://speaking-english-psi.vercel.app
- Supabase: lkaftlnzvehgtgfytawd | GitHub: marcimo2018-stack/speaking.english
- Admin: marcimo2018@gmail.com

## Conteudo
- 64 licoes de gramatica A1-C2 com aula profunda
- Trilha Conversacao Real: A1 (24), A2 (16), B1 (16), B2 (16) licoes
- Exercicios: gramatica ~1700 + conversacao ~256
- Audio neural duplo (af_heart / am_adam) no Storage, cache 60 dias
- Conversacao: dialogos, contracoe livro x fala, reducoes, frases prontas, shadowing, transformacao

## IA
- Config em ai_runtime_config (cifrado; escrita so admin)
- Tutor e geracao: chave Alibaba (qwen3.8-flash)
- Correcao de fala: Gemini do servidor
- Ditado/referencia: audio fixo sem IA

## Auth
- E-mail+senha, link magico, recuperacao de senha
- Tela obrigatoria de definir senha apos link (flag por usuario)
- Google OAuth criado no Cloud mas NAO habilitado (dominio vercel.app nao autorizavel)
- SMTP proprio Gmail configurado (30 emails/hora)

## UX
- Tema claro/escuro, home mobile com acordeao/chips/busca
- Botao flutuante Inicio, voltar ao inicio em todas as telas
- Botao "Nao posso falar agora" pula questao de fala
- Cartao Instalar aplicativo (PWA)
- Backup/export so para admin

## Offline e Android
- public/conteudo.json embutido; progresso espelhado
- Capacitor APK debug via scripts/build-android.ps1

## Scripts
- atualizar-kit | sincronizar-tudo | exportar-conteudo | backup-total
- gerar-exercicios | gerar-aulas | gerar-conversacao | gerar-audios-kokoro
- status-audios | build-android | configurar-urls | configurar-smtp | configurar-google
- testar-tutor | testar-google | testar-provedor | gerar-icones

## Licoes aprendidas (NAO repetir)
- NUNCA $home/$profile/$host/$input/$pwd como variavel de conteudo
- WriteAllText + UTF8Encoding($false), caminho absoluto
- if/else na mesma linha ou Replace duplo
- NAO reescrever vite.config sem plugin tailwindcss
- NAO inserir key com variavel inexistente
- HomeScreen chama onSelectLesson(l.id)
- SQL: campos com apostrofo usam dollar-quoting
- Regex em JSX quebra: preferir reescrever arquivo inteiro
- NAO depender de service role nem RPC

## Pendencias
- Trocar senha do app e revogar chaves expostas no chat
- Dominio proprio para publicar Google OAuth
- Versao assinada Play Store
- Roleplay com tutor (proximo bloco)

## Proxima fila
- Roleplay de conversacao com tutor
- Mais exercicios por licao de conversacao
- Icones PNG/splash finais
- Dominio proprio

## 4. Ritual de fechamento de sessao

1) atualizar docs/ESTADO-DO-PROJETO.md
2) rodar: powershell -ExecutionPolicy Bypass -File scripts\atualizar-kit.ps1
3) testar online em janela anonima
