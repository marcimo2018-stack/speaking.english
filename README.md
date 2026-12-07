# English AI - Speaking English

PWA de ensino de ingles com exercicios interativos, ditado com audio
e avaliacao de pronuncia por IA (Google Gemini).

- Producao: https://speaking-english-psi.vercel.app
- Repositorio: https://github.com/marcimo2018-stack/speaking.english
- Documentacao: docs/DOCUMENTACAO-TECNICA.md
- Continuar com outra IA: docs/HANDOFF-PARA-NOVA-IA.md

## Rodar localmente

    npm install
    npm run dev

## Kit de continuidade (docs + zip + push)

    powershell -ExecutionPolicy Bypass -File scripts\atualizar-kit.ps1

## Sem publicar no GitHub

    powershell -ExecutionPolicy Bypass -File scripts\atualizar-kit.ps1 -SemPublicar
