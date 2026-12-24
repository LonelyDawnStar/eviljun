@echo off
setlocal
chcp 65001 > nul
cd /d "%~dp0"
title Last Invitation - Local game host
if not exist "runtime\node.exe" goto missing
if not exist "server.cjs" goto missing
if not exist "Invitation.html" goto missing
echo Keep this window open. Use a browser on each PC to join.
"runtime\node.exe" "server.cjs"
pause
exit /b
:missing
echo Extract the entire ZIP before starting the server.
pause
