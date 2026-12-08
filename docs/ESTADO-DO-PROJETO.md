# ESTADO DO PROJETO

## Sistema funcionando
- Escada CEFR completa A1-C2 (60 licoes) + conversacao A1/A2 (4) = 64 licoes
- Volume de exercicios ampliado por gerador (1692 gerados)
- Pronuncia: WAV 16kHz + JSON estruturado + retry/fallback
- Tutor IA via Edge Function (chave protegida)
- Revisao espacada, estatisticas, conquistas
- Modo exploracao, nivel CEFR manual
- Painel admin de conteudo (CRUD sem SQL)
- Backup: exportar/importar conteudo JSON e progresso CSV

## Gerador de exercicios
- Motor: scripts/gerar-exercicios.mjs
- Helpers: scripts/lib-gerador.mjs
- Bancos: scripts/dados-exercicios/{a1,a2,b1,b2,c1,c2}.mjs
- Saida: supabase/gerados/exercicios-<nivel>-parteN.sql
- IDs deterministicos (sha1) -> rodar de novo nao duplica
- Comandos:
    node scripts/gerar-exercicios.mjs --todos --por-licao 15
    node scripts/gerar-exercicios.mjs --nivel a1 --por-licao 30 --inicio 26
    node scripts/gerar-exercicios.mjs --todos --dry-run

## Projeto oficial
- Supabase: lkaftlnzvehgtgfytawd
- Vercel: speaking-english
- URL: https://speaking-english-psi.vercel.app
- Admin: marcimo2018@gmail.com

## Tarefa atual
- Ampliar bancos de frases (mais variedade) ou dominio proprio

## Avisos para a proxima IA
- NUNCA usar $home, $profile, $host, $input, $pwd como variavel de conteudo no PowerShell
- Gravar codigo com [System.IO.File]::WriteAllText + UTF8Encoding($false), caminho absoluto
- Blocos grandes devem ser divididos; verificar primeira linha apos gravar
- RLS: escrita em conteudo apenas para admin_users