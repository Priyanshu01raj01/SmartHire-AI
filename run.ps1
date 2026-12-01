# SmartHire AI Launcher for PowerShell
Set-Location $PSScriptRoot

Write-Host "========================================================" -ForegroundColor Cyan
Write-Host "   Launching SmartHire AI Full-Stack Application        " -ForegroundColor Cyan
Write-Host "========================================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Starting Backend on http://localhost:8000 ..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$PSScriptRoot'; .\.venv\Scripts\Activate.ps1; uvicorn backend.app.main:app --reload --port 8000"

Write-Host "Starting Frontend on http://localhost:3000 ..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$PSScriptRoot\frontend'; npm run dev"

Write-Host ""
Write-Host "========================================================" -ForegroundColor Cyan
Write-Host "   SmartHire AI is running!                             " -ForegroundColor Cyan
Write-Host "   - Web UI:      http://localhost:3000                 " -ForegroundColor Yellow
Write-Host "   - API Docs:    http://localhost:8000/docs            " -ForegroundColor Yellow
Write-Host "   - API Health:  http://localhost:8000/api/v1/health   " -ForegroundColor Yellow
Write-Host "========================================================" -ForegroundColor Cyan

