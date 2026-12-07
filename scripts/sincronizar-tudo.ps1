$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot

function Get-EnvValue($key, $lines) {
  $line = $lines | Where-Object { $_ -match "^$key=" } | Select-Object -First 1
  if ($line) { return ($line -replace "^$key=", '').Trim() }
  return ''
}

$envLines = Get-Content (Join-Path $root '.env')
$supabaseUrl = Get-EnvValue 'VITE_SUPABASE_URL' $envLines
$anonKey = Get-EnvValue 'VITE_SUPABASE_ANON_KEY' $envLines
$geminiKey = Get-EnvValue 'VITE_GEMINI_API_KEY' $envLines
$geminiModel = Get-EnvValue 'VITE_GEMINI_MODEL' $envLines
if (-not $geminiModel) { $geminiModel = 'gemini-2.5-flash' }

if (-not $supabaseUrl -or -not $anonKey) {
  throw 'Preencha VITE_SUPABASE_URL e VITE_SUPABASE_ANON_KEY no .env.'
}
if (-not $geminiKey) { $geminiKey = Read-Host 'Cole a chave da Gemini' }

$ref = ([uri]$supabaseUrl).Host.Split('.')[0]
$sqlEditor = 'https://supabase.com/dashboard/project/' + $ref + '/sql/new'

Write-Host ''
Write-Host ('Projeto alvo: ' + $ref) -ForegroundColor Cyan
Write-Host ''

$required = @(
  'supabase\functions\tutor\index.ts',
  'supabase\functions\evaluate-pronunciation\index.ts',
  'supabase\002-modulos-3-e-4.sql',
  'supabase\003-fundacao-cefr.sql',
  'supabase\004-conteudo-a1-completo.sql',
  'supabase\005-reparo-estado.sql',
  'scripts\sql-base.sql'
)

$missing = @($required | Where-Object { -not (Test-Path (Join-Path $root $_)) })
if ($missing.Count -gt 0) {
  Write-Host 'Faltam arquivos:' -ForegroundColor Red
  $missing | ForEach-Object { Write-Host (' - ' + $_) }
  throw 'Rode os blocos anteriores que criam esses arquivos.'
}

$restHeaders = @{
  apikey = $anonKey
  Authorization = 'Bearer ' + $anonKey
}

function Test-RestTable($table) {
  try {
    Invoke-RestMethod -Uri ($supabaseUrl + '/rest/v1/' + $table + '?select=*&limit=1') -Headers $restHeaders -UseBasicParsing | Out-Null
    return $true
  } catch {
    return $false
  }
}

function Run-SqlStep($file, $label, $checkTable) {
  Write-Host ''
  Write-Host ('=== ETAPA SQL: ' + $label + ' ===') -ForegroundColor Yellow

  if ($checkTable -and (Test-RestTable $checkTable)) {
    Write-Host ('Ja existe, pulando: ' + $label) -ForegroundColor Green
    return
  }

  Get-Content (Join-Path $root $file) -Raw | Set-Clipboard
  Start-Process $sqlEditor

  Write-Host 'O SQL foi copiado e a pagina abriu.' -ForegroundColor Cyan
  Write-Host 'No navegador: Ctrl+A, Delete, Ctrl+V, clique em RUN.' -ForegroundColor Cyan
  Read-Host 'Depois de ver Success, pressione ENTER aqui'

  if ($checkTable -and -not (Test-RestTable $checkTable)) {
    Write-Host ('Ainda nao detectei a tabela. Confirme se rodou no projeto ' + $ref) -ForegroundColor Red
    Read-Host 'Pressione ENTER para continuar mesmo assim'
  } else {
    Write-Host ('OK: ' + $label) -ForegroundColor Green
  }
}

Run-SqlStep 'scripts\sql-base.sql' 'base' 'modules'
Run-SqlStep 'supabase\002-modulos-3-e-4.sql' 'modulos 3 e 4' $null
Run-SqlStep 'supabase\003-fundacao-cefr.sql' 'fundacao CEFR' $null
Run-SqlStep 'supabase\005-reparo-estado.sql' 'estado do aluno' 'user_learning_state'
Run-SqlStep 'supabase\004-conteudo-a1-completo.sql' 'conteudo A1' $null

Write-Host ''
Write-Host '=== Secrets da Gemini ===' -ForegroundColor Yellow
Write-Host 'Quando perguntar, escolha Yes.' -ForegroundColor Cyan

npx supabase@latest secrets set "GEMINI_API_KEY=$geminiKey" "GEMINI_MODEL=$geminiModel" --project-ref $ref

Write-Host ''
Write-Host '=== Publicando Edge Functions ===' -ForegroundColor Yellow

npx supabase@latest functions deploy tutor --project-ref $ref
npx supabase@latest functions deploy evaluate-pronunciation --project-ref $ref

Write-Host ''
Write-Host '=== Configurando Vercel ===' -ForegroundColor Yellow
Write-Host 'Responda: Y, escopo, Y, speaking-english' -ForegroundColor Cyan

npx vercel link

$vercelVars = @{
  VITE_SUPABASE_URL = $supabaseUrl
  VITE_SUPABASE_ANON_KEY = $anonKey
  VITE_GEMINI_API_KEY = $geminiKey
  VITE_GEMINI_MODEL = $geminiModel
}

foreach ($name in $vercelVars.Keys) {
  foreach ($target in @('production','preview','development')) {
    npx vercel env rm $name $target --yes 2>$null
    $vercelVars[$name] | npx vercel env add $name $target
  }
  Write-Host ('Vercel OK: ' + $name) -ForegroundColor Green
}

Write-Host 'Publicando na Vercel...' -ForegroundColor Cyan
npx vercel --prod --yes

powershell -ExecutionPolicy Bypass -File (Join-Path $root 'scripts\atualizar-kit.ps1')

Write-Host ''
Write-Host 'SINCRONIZACAO COMPLETA' -ForegroundColor Green
Write-Host 'Teste em janela anonima: https://speaking-english-psi.vercel.app'
