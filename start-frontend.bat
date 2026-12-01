@echo off
title SmartHire AI - Frontend (Port 3000)
cd /d "%~dp0frontend"
echo ========================================================
echo   Starting SmartHire AI Frontend on http://localhost:3000
echo ========================================================
npm run dev
pause

