@echo off
cd /d "%~dp0"
where node >nul 2>nul || (echo Install Node.js 24 LTS first: https://nodejs.org/ & pause & exit /b 1)
if not exist .env (copy .env.example .env >nul & echo Edit .env and set ADMIN_EMAIL and ADMIN_PASSWORD before continuing. & notepad .env & pause)
start "" http://localhost:3000
node --env-file=.env server.mjs
pause
