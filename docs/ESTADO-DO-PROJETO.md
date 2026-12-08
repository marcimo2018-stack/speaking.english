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