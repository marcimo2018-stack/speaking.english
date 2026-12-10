param([switch]$Abrir)

Set-Location 'C:\projetos\english-ai-app'

Write-Host '1/4 exportando conteudo...' -ForegroundColor Cyan
node scripts/exportar-conteudo.mjs

Write-Host '2/4 build web...' -ForegroundColor Cyan
npm run build
if ($LASTEXITCODE -ne 0) { Write-Host 'Build web falhou.' -ForegroundColor Red; return }

Write-Host '3/4 sincronizando Android...' -ForegroundColor Cyan
npx cap sync android

if ($Abrir) {
  Write-Host 'Abrindo Android Studio...' -ForegroundColor Cyan
  npx cap open android
  return
}

Write-Host '4/4 compilando APK...' -ForegroundColor Cyan
Set-Location android
.\gradlew.bat assembleDebug
Set-Location ..

$apk = 'android\app\build\outputs\apk\debug\app-debug.apk'
if (Test-Path $apk) {
  Copy-Item $apk "$env:USERPROFILE\Desktop\english-ai-debug.apk" -Force
  Write-Host ''
  Write-Host 'APK pronto na Area de Trabalho: english-ai-debug.apk' -ForegroundColor Green
} else {
  Write-Host 'APK nao gerado. Veja o erro do gradle acima.' -ForegroundColor Red
}