@echo off
chcp 65001 >nul
title WebGIS Lucélia - Servidor HTTP

echo.
echo ========================================
echo    🌍 WebGIS Lucélia - Servidor HTTP
echo ========================================
echo.

echo 🚀 Iniciando servidor...
echo.

python server.py

echo.
echo Pressione qualquer tecla para sair...
pause >nul 