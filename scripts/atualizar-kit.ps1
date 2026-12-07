param(
  [switch]$SemPublicar
)

$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
$agora = Get-Date -Format 'yyyy-MM-dd HH:mm'

function Escrever-Arquivo($path, $lines) {
  [System.IO.File]::WriteAllLines($path, [string[]]$lines, $utf8NoBom)
}

New-Item -ItemType Directory -Force -Path (Join-Path $root 'docs') | Out-Null
$estadoPath = Join-Path $root 'docs\ESTADO-DO-PROJETO.md'

if (-not (Test-Path $estadoPath)) {
  Escrever-Arquivo $estadoPath @(
    '# ESTADO DO PROJETO',
    '',
    '## Tarefa atual',
    '- Bloco 12: Tutor IA com Supabase Edge Function.',
    '',
    '## Fila de proximas tarefas',
    '- Conteudo A2 completo',
    '- Dominio proprio + Site URL/Redirects no Supabase Auth',
    '- Modulos B1/B2/C1/C2',
    '- Revisao espacada de exercicios errados',
    '- Testes automatizados',
    '',
    '## Avisos para a proxima IA',
    '- Supabase oficial = subdominio de VITE_SUPABASE_URL',
    '- Projeto lkaftlnzvehgtgfytawd esta ABANDONADO',
    '- Dominio: media das ultimas 3 tentativas >= 80% por exercicio',
    '- Licoes travadas sequencialmente',
    '- Modulo 1 tem 10 licoes A1 com input_content e structure_content'
  )
}

$estado = Get-Content $estadoPath -Raw

$branch = (@(git -C $root rev-parse --abbrev-ref HEAD 2>$null) -join ' ')
$lastCommit = (@(git -C $root log -1 --pretty='%h %ad %s' --date=short 2>$null) -join ' ')
$gitLog = @(git -C $root log --oneline -25 2>$null)

$tree = @(Get-ChildItem -Path $root -Recurse -Force -ErrorAction SilentlyContinue |
  Where-Object {
    $_.FullName -notmatch '\\(node_modules|dist|\.git|\.vercel)\\' -and
    $_.Name -ne '.env' -and
    $_.Name -notlike '*.zip'
  } |
  ForEach-Object { $_.FullName.Substring($root.Length + 1) } |
  Sort-Object)

$deps = ''
$devDeps = ''
$pkgPath = Join-Path $root 'package.json'
if (Test-Path $pkgPath) {
  $pkg = Get-Content $pkgPath -Raw | ConvertFrom-Json
  if ($pkg.dependencies) {
    $deps = (($pkg.dependencies.PSObject.Properties | ForEach-Object { $_.Name + ' ' + $_.Value }) -join ', ')
  }
  if ($pkg.devDependencies) {
    $devDeps = (($pkg.devDependencies.PSObject.Properties | ForEach-Object { $_.Name + ' ' + $_.Value }) -join ', ')
  }
}

$envKeys = @()
$envPath = Join-Path $root '.env'
if (Test-Path $envPath) {
  $envKeys = @(Get-Content $envPath |
    Where-Object { $_ -match '^([A-Za-z0-9_]+)=' } |
    ForEach-Object { $Matches[1] })
}

$sqlFiles = @(Get-ChildItem (Join-Path $root 'supabase') -Filter '*.sql' -ErrorAction SilentlyContinue |
  Select-Object -ExpandProperty Name)

$basePath = Join-Path $PSScriptRoot 'base-conhecimento.md'
$base = ''
if (Test-Path $basePath) { $base = Get-Content $basePath -Raw }

$doc = @()
$doc += '# DOCUMENTACAO TECNICA - ENGLISH AI'
$doc += ''
$doc += 'Gerada automaticamente por scripts/atualizar-kit.ps1'
$doc += 'Data: ' + $agora
$doc += 'Branch: ' + $branch
$doc += 'Ultimo commit: ' + $lastCommit
$doc += ''
$doc += $base
$doc += ''
$doc += '============================================================'
$doc += 'ANEXO A - ARVORE DE ARQUIVOS (automatico)'
$doc += '============================================================'
$doc += ''
$doc += $tree
$doc += ''
$doc += '============================================================'
$doc += 'ANEXO B - DEPENDENCIAS (automatico)'
$doc += '============================================================'
$doc += ''
$doc += 'dependencies: ' + $deps
$doc += 'devDependencies: ' + $devDeps
$doc += ''
$doc += '============================================================'
$doc += 'ANEXO C - VARIAVEIS DE AMBIENTE (somente nomes)'
$doc += '============================================================'
$doc += ''
$doc += $envKeys
$doc += ''
$doc += '============================================================'
$doc += 'ANEXO D - ARQUIVOS SQL DE CONTEUDO'
$doc += '============================================================'
$doc += ''
$doc += $sqlFiles
$doc += ''
$doc += '============================================================'
$doc += 'ANEXO E - HISTORICO GIT (ultimos 25 commits)'
$doc += '============================================================'
$doc += ''
$doc += $gitLog
$doc += ''
$doc += '============================================================'
$doc += 'ANEXO F - ESTADO ATUAL E PROXIMAS TAREFAS'
$doc += '============================================================'
$doc += ''
$doc += $estado

Escrever-Arquivo (Join-Path $root 'docs\DOCUMENTACAO-TECNICA.md') $doc

$handoff = @()
$handoff += '# HANDOFF - CONTINUAR COM QUALQUER IA'
$handoff += ''
$handoff += 'Gerado automaticamente em ' + $agora
$handoff += 'Branch: ' + $branch + ' | Ultimo commit: ' + $lastCommit
$handoff += ''
$handoff += '## 1. O que enviar para a nova IA'
$handoff += ''
$handoff += '1) este arquivo'
$handoff += '2) docs/DOCUMENTACAO-TECNICA.md'
$handoff += '3) english-ai-handoff.zip (Area de Trabalho) ou o repositorio'
$handoff += ''
$handoff += '## 2. Prompt pronto (colar como primeira mensagem)'
$handoff += ''
$handoff += '---- INICIO DO PROMPT ----'
$handoff += 'Voce e um Engenheiro de Software Senior especialista em React, Vite,'
$handoff += 'PWA, Supabase e Google Gemini API.'
$handoff += 'Voce vai CONTINUAR o projeto existente English AI (PWA de ensino de ingles).'
$handoff += 'NAO recrie o projeto: modifique e estenda os arquivos existentes.'
$handoff += 'Antes de codar:'
$handoff += '1. Leia HANDOFF-PARA-NOVA-IA.md e DOCUMENTACAO-TECNICA.md anexados.'
$handoff += '2. Respeite as REGRAS DE ENTREGA abaixo.'
$handoff += '3. Trabalhe sobre o ESTADO ATUAL deste handoff.'
$handoff += '4. Execute somente a TAREFA ATUAL e aguarde confirmacao.'
$handoff += 'REGRAS DE ENTREGA OBRIGATORIAS:'
$handoff += '- Comandos prontos para Windows PowerShell 5.1 com New-Item,'
$handoff += '  Set-Content e here-strings, -Encoding UTF8.'
$handoff += '- .env/.json/.sql gravados SEM BOM (UTF8Encoding $false).'
$handoff += '- Eu nao crio arquivos manualmente: os comandos criam tudo.'
$handoff += '- Dividir em blocos sem truncamento; nenhum arquivo incompleto.'
$handoff += '- Nunca criar vercel.json.'
$handoff += '- SQL apenas no Supabase oficial; PowerShell apenas no Windows.'
$handoff += '- Manter funcionando: PWA autoUpdate, visitante localStorage,'
$handoff += '  login Supabase, 3 tipos de exercicio, gamificacao, travas 80%.'
$handoff += 'Ao fechar cada bloco: rodar scripts/atualizar-kit.ps1.'
$handoff += '---- FIM DO PROMPT ----'
$handoff += ''
$handoff += '## 3. Estado atual'
$handoff += ''
$handoff += $estado
$handoff += ''
$handoff += '## 4. Ritual de fechamento de sessao'
$handoff += ''
$handoff += '1) atualizar docs/ESTADO-DO-PROJETO.md'
$handoff += '2) rodar: powershell -ExecutionPolicy Bypass -File scripts\atualizar-kit.ps1'
$handoff += '3) testar online em janela anonima'

Escrever-Arquivo (Join-Path $root 'docs\HANDOFF-PARA-NOVA-IA.md') $handoff

$readme = @()
$readme += '# English AI - Speaking English'
$readme += ''
$readme += 'PWA de ensino de ingles com exercicios interativos, ditado com audio'
$readme += 'e avaliacao de pronuncia por IA (Google Gemini).'
$readme += ''
$readme += '- Producao: https://speaking-english-psi.vercel.app'
$readme += '- Repositorio: https://github.com/marcimo2018-stack/speaking.english'
$readme += '- Documentacao: docs/DOCUMENTACAO-TECNICA.md'
$readme += '- Continuar com outra IA: docs/HANDOFF-PARA-NOVA-IA.md'
$readme += ''
$readme += '## Rodar localmente'
$readme += ''
$readme += '    npm install'
$readme += '    npm run dev'
$readme += ''
$readme += '## Kit de continuidade (docs + zip + push)'
$readme += ''
$readme += '    powershell -ExecutionPolicy Bypass -File scripts\atualizar-kit.ps1'
$readme += ''
$readme += '## Sem publicar no GitHub'
$readme += ''
$readme += '    powershell -ExecutionPolicy Bypass -File scripts\atualizar-kit.ps1 -SemPublicar'

Escrever-Arquivo (Join-Path $root 'README.md') $readme

$tmp = Join-Path $env:TEMP 'english-ai-handoff'
$zip = Join-Path ([Environment]::GetFolderPath('Desktop')) 'english-ai-handoff.zip'

Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item $zip -Force -ErrorAction SilentlyContinue

robocopy $root $tmp /E /XD node_modules dist .vercel .git /XF .env *.log | Out-Null

Compress-Archive -Path (Join-Path $tmp '*') -DestinationPath $zip -Force
Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue

if (-not $SemPublicar) {
  git -C $root add -A
  git -C $root commit -m ('Kit atualizado automaticamente em ' + $agora)
  git -C $root push
}

Write-Host ''
Write-Host 'KIT ATUALIZADO COM SUCESSO' -ForegroundColor Green
Write-Host 'Documentacao: docs\DOCUMENTACAO-TECNICA.md'
Write-Host 'Handoff:      docs\HANDOFF-PARA-NOVA-IA.md'
Write-Host ('Zip:          ' + $zip)
Get-Item $zip | Select-Object Name, @{ Name = 'MB'; Expression = { [math]::Round($_.Length / 1MB, 2) } }
