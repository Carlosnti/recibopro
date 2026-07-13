# Versao 1.0.1
# Criado por Carlos Encarnação
# Inicia o ReciboPro (Next.js + Nhost). Nao existe index.html.

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host ""
Write-Host "========================================" -ForegroundColor Teal
Write-Host "  ReciboPro - servidor de desenvolvimento" -ForegroundColor Teal
Write-Host "========================================" -ForegroundColor Teal
Write-Host ""
Write-Host "App Next.js. Home: src\app\page.tsx" -ForegroundColor Yellow
Write-Host "Abra depois: http://localhost:3000" -ForegroundColor Green
Write-Host "Backend: Nhost (Auth + GraphQL)" -ForegroundColor Cyan
Write-Host ""

if (-not (Test-Path ".\.env.local")) {
  Copy-Item ".\.env.example" ".\.env.local"
  Write-Host "Arquivo .env.local criado. Configure o Nhost nele." -ForegroundColor Yellow
}

if (-not (Test-Path ".\node_modules")) {
  Write-Host "Instalando dependencias (npm install)..." -ForegroundColor Cyan
  npm install
}

Write-Host "Iniciando: npm run dev" -ForegroundColor Cyan
Write-Host "Pressione Ctrl+C para parar." -ForegroundColor DarkGray
Write-Host ""
npm run dev