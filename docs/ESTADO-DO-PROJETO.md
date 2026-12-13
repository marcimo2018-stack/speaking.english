# ESTADO DO PROJETO — Speaking English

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