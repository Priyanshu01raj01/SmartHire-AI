@echo off
title SmartHire AI - Backend (Port 8000)
cd /d "%~dp0"
echo ========================================================
echo   Starting SmartHire AI Backend on http://localhost:8000
echo ========================================================
call .venv\Scripts\activate.bat
uvicorn backend.app.main:app --reload --port 8000
pause

