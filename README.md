# English AI — Speaking English

PWA para ensino simplificado de inglês com exercícios interativos
(gramática e conversação), ditado com áudio e avaliação de pronúncia
por IA (Google Gemini).

## Links rápidos

- Produção: https://speaking-english-psi.vercel.app
- Repositório: https://github.com/marcimo2018-stack/speaking.english (main)
- Documentação completa: docs/DOCUMENTACAO-TECNICA.md
- Continuar com outra IA: docs/HANDOFF-PARA-NOVA-IA.md

## Rodar localmente

    npm install
    npm run dev

## Build de produção

    npm run build
    npm run preview

## Arquitetura em uma linha

Vercel (frontend React/PWA) + Supabase (Postgres + Auth + RLS) + Google Gemini (pronúncia)

## Kit de continuidade

Para gerar o zip do código (sem node_modules/dist/.env):

    powershell -ExecutionPolicy Bypass -File scripts\gerar-zip-handoff.ps1
