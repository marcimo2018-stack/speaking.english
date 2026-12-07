# ESTADO DO PROJETO

## Sistema funcionando
- PWA, login, visitante, nivelamento CEFR, travas 80%
- A1 (10 licoes), A2 (10 licoes), conversacao A1/A2
- Tutor IA e pronuncia via Edge Functions
- Revisao espacada, estatisticas, conquistas
- Pronuncia: audio convertido para WAV 16kHz antes de enviar
- Botao de pronuncia: segurar para gravar, soltar para enviar

## Projeto oficial
- Supabase: lkaftlnzvehgtgfytawd
- Vercel: speaking-english
- URL: https://speaking-english-psi.vercel.app

## Tarefa atual
- Bloco 17: Conteudo B1

## Avisos para a proxima IA
- Gemini nao aceita WebM: sempre converter para WAV (blobToWav em googleAI.js)
- Pronuncia usa pointerdown/pointerup com setPointerCapture
- Edge Functions: tutor, evaluate-pronunciation
