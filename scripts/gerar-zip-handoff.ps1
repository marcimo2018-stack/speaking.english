$ErrorActionPreference = 'Stop'

$src = 'C:\projetos\english-ai-app'
$tmp = Join-Path $env:TEMP 'english-ai-handoff'
$zip = Join-Path ([Environment]::GetFolderPath('Desktop')) 'english-ai-handoff.zip'

Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item $zip -Force -ErrorAction SilentlyContinue

robocopy $src $tmp /E /XD node_modules dist .vercel .git /XF .env *.log | Out-Null

Compress-Archive -Path (Join-Path $tmp '*') -DestinationPath $zip -Force
Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue

Write-Host 'ZIP criado com sucesso:' -ForegroundColor Green
Get-Item $zip | Select-Object FullName, @{ Name = 'MB'; Expression = { [math]::Round($_.Length / 1MB, 2) } }
