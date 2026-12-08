# ESTADO DO PROJETO

## Sistema funcionando
- Escada CEFR completa: A1, A2, B1, B2, C1, C2 (10 licoes cada)
- Conversacao A1/A2 (4 licoes) - total 64 licoes, ~192 exercicios
- Pronuncia: WAV 16kHz + JSON estruturado + retry/fallback
- Tutor IA, revisao espacada, estatisticas, conquistas
- Modo exploracao e tela de Preferencias

## Projeto oficial
- Supabase: lkaftlnzvehgtgfytawd
- Vercel: speaking-english
- URL: https://speaking-english-psi.vercel.app

## Tarefa atual
- Painel admin de conteudo (CRUD sem SQL)

## Fila
- Dominio proprio
- Testes automatizados
- Revisao espacada avancada (SM-2)

## Avisos para a proxima IA
- Modo exploracao: localStorage english_ai_explore_<profileId>
- getLessonLockMap e getContinueLesson aceitam exploreMode
- Preferencias: src/components/SettingsScreen.jsx
- Sempre gravar arquivos de codigo com UTF8Encoding($false), nunca Set-Content -Encoding UTF8
