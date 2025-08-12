@echo off
echo ========================================
echo    Verificar Status do WebGIS
echo ========================================
echo.

echo 1. Verificando se o Git esta instalado...
git --version >nul 2>&1
if errorlevel 1 (
    echo ❌ ERRO: Git nao esta instalado!
    echo Por favor, instale o Git em: https://git-scm.com/
    pause
    exit /b 1
)
echo ✅ Git encontrado!
echo.

echo 2. Verificando se estamos em um repositorio Git...
if not exist .git (
    echo ❌ ERRO: Nao estamos em um repositorio Git!
    echo Execute primeiro o script upload_to_github.bat
    pause
    exit /b 1
)
echo ✅ Repositorio Git encontrado!
echo.

echo 3. Verificando arquivos essenciais...
if not exist index.html (
    echo ❌ ERRO: index.html nao encontrado!
) else (
    echo ✅ index.html encontrado
)

if not exist webgis_lucelia.html (
    echo ❌ ERRO: webgis_lucelia.html nao encontrado!
) else (
    echo ✅ webgis_lucelia.html encontrado
)

if not exist lucelia.geojson (
    echo ❌ ERRO: lucelia.geojson nao encontrado!
) else (
    echo ✅ lucelia.geojson encontrado
)

if not exist imoveis_rurais_lucelia.geojson (
    echo ❌ ERRO: imoveis_rurais_lucelia.geojson nao encontrado!
) else (
    echo ✅ imoveis_rurais_lucelia.geojson encontrado
)
echo.

echo 4. Verificando status do Git...
git status
echo.

echo 5. Verificando repositorio remoto...
git remote -v
echo.

echo 6. Verificando branch atual...
git branch
echo.

echo ========================================
echo    Instrucoes para Resolver Problemas
echo ========================================
echo.

echo Se voce ainda nao fez upload:
echo 1. Execute upload_to_github.bat
echo.

echo Se ja fez upload mas a pagina nao abre:
echo 1. Vá para: https://github.com/fisicoquimico-blip/f2waovivo
echo 2. Clique em Settings
echo 3. Role para baixo até Pages
echo 4. Configure Source como "Deploy from a branch"
echo 5. Escolha branch "main" ou "master"
echo 6. Clique Save
echo 7. Aguarde 2-5 minutos
echo.

echo URL esperada: https://fisicoquimico-blip.github.io/f2waovivo
echo.

echo Para testar localmente:
echo 1. Abra index.html no navegador
echo 2. Ou execute: python -m http.server 8000
echo 3. Acesse: http://localhost:8000
echo.

pause
