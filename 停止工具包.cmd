@echo off
chcp 65001 >nul
title TC 破甲工具包 · 停止
set "PORT=8788"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$c=Get-NetTCPConnection -LocalPort %PORT% -State Listen -ErrorAction SilentlyContinue; if($c){ $c.OwningProcess | Sort-Object -Unique | ForEach-Object { Stop-Process -Id $_ -Force -ErrorAction SilentlyContinue }; Write-Host '已停止工具包（端口 %PORT%）' } else { Write-Host '工具包当前没有在运行' }"
timeout /t 2 >nul
