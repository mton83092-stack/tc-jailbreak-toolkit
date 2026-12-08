@echo off
chcp 65001 >nul
title TC 破甲工具包
cd /d "%~dp0"
set "PORT=8788"
set "URL=http://127.0.0.1:%PORT%/src/workbench/index.html"

rem 已经在跑就直接开页面，避免重复启动占端口
powershell -NoProfile -Command "try{$null=Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 'http://127.0.0.1:%PORT%/api/health';exit 0}catch{exit 1}"
if not errorlevel 1 (
  echo   工具包已经在运行，正在打开页面……
  start "" "%URL%"
  timeout /t 2 >nul
  exit /b 0
)

set "NODE=%~dp0node\node.exe"
if not exist "%NODE%" set "NODE=node"

"%NODE%" --version >nul 2>nul
if errorlevel 1 (
  echo.
  echo   没有找到可用的 Node 运行时。
  echo   请确认 node\node.exe 还在，或安装 Node.js 18+ 后重试。
  echo.
  pause
  exit /b 1
)

echo.
echo   TC 破甲工具包 1.0.1
echo   浏览器会自动打开；这个窗口关掉 = 停止服务。
echo.
"%NODE%" server.js --open
pause
