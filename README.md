# English AI — Speaking English

PWA (Progressive Web App) para ensino simplificado de inglês, com exercícios
interativos de gramática e conversação, ditado com áudio e avaliação de
pronúncia por IA (Google Gemini).

## Links rápidos

- Produção: https://speaking-english-psi.vercel.app
- Repositório: https://github.com/marcimo2018-stack/speaking.english (branch main)
- Documentação completa: docs/DOCUMENTACAO-TECNICA.md

## Rodar localmente

    npm install
    npm run dev

## Build de produção

    npm run build
    npm run preview

## Arquitetura em uma linha

Vercel (frontend React/PWA) + Supabase (Postgres + Auth + RLS) + Google Gemini (pronúncia)

## Status atual

- [x] PWA instalável com atualização automática (autoUpdate)
- [x] Login por e-mail/senha e modo visitante
- [x] 4 módulos, 8 lições e 24 exercícios no banco
- [x] 3 tipos de exercício: drag_drop, dictation, pronunciation
- [x] Gamificação: XP, nível, sequência de dias e progresso
- [ ] Tela de estatísticas e conquistas (próximo passo - Bloco 6 de código)
- [ ] Chave da Gemini protegida via Supabase Edge Function (próximo passo)

## Regra de ouro

Código/interface atualiza com git push (Vercel publica sozinho).
Conteúdo pedagógico atualiza com SQL no Supabase (sem deploy).
