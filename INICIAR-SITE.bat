@echo off
cd /d "%~dp0"
where node >nul 2>nul || (echo Instale o Node.js & pause & exit /b)
if not exist node_modules call npm install
if not exist .env copy .env.example .env >nul
start http://localhost:5500
call npm start
