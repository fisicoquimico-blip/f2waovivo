@echo off
echo ========================================
echo    Testar WebGIS Localmente
echo ========================================
echo.

echo 1. Verificando se Python esta instalado...
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python nao encontrado!
    echo Tentando python3...
    python3 --version >nul 2>&1
    if errorlevel 1 (
        echo ❌ Python3 tambem nao encontrado!
        echo Por favor, instale Python em: https://python.org/
        pause
        exit /b 1
    ) else (
        set PYTHON_CMD=python3
    )
) else (
    set PYTHON_CMD=python
)
echo ✅ Python encontrado!
echo.

echo 2. Verificando arquivos essenciais...
if not exist index.html (
    echo ❌ ERRO: index.html nao encontrado!
    pause
    exit /b 1
)
echo ✅ index.html encontrado

if not exist webgis_lucelia.html (
    echo ❌ ERRO: webgis_lucelia.html nao encontrado!
    pause
    exit /b 1
)
echo ✅ webgis_lucelia.html encontrado

if not exist lucelia.geojson (
    echo ❌ ERRO: lucelia.geojson nao encontrado!
    pause
    exit /b 1
)
echo ✅ lucelia.geojson encontrado

if not exist imoveis_rurais_lucelia.geojson (
    echo ❌ ERRO: imoveis_rurais_lucelia.geojson nao encontrado!
    pause
    exit /b 1
)
echo ✅ imoveis_rurais_lucelia.geojson encontrado
echo.

echo 3. Iniciando servidor local...
echo.
echo 🌐 Servidor iniciado!
echo 📱 Acesse: http://localhost:8000
echo 🗺️ WebGIS: http://localhost:8000/webgis_lucelia.html
echo.
echo Pressione Ctrl+C para parar o servidor
echo.

%PYTHON_CMD% -m http.server 8000
