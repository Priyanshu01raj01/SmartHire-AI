@echo off
title SmartHire AI Launcher
cd /d "%~dp0"

echo ========================================================
echo   Launching SmartHire AI Full-Stack Application
echo ========================================================
echo.
echo Starting Backend on http://localhost:8000 ...
start "SmartHire Backend" cmd /k "call .venv\Scripts\activate.bat && uvicorn backend.app.main:app --reload --port 8000"

echo Starting Frontend on http://localhost:3000 ...
start "SmartHire Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ========================================================
echo   SmartHire AI is running!
echo   - Web UI:      http://localhost:3000
echo   - API Docs:    http://localhost:8000/docs
echo   - API Health:  http://localhost:8000/api/v1/health
echo ========================================================
echo.
pause

