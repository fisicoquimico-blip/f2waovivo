@echo off
echo ========================================
echo    Teste Rapido - WebGIS Lucelia
echo ========================================
echo.

echo 📁 Verificando arquivos essenciais...
echo.

if exist index.html (
    echo ✅ index.html - ENCONTRADO
) else (
    echo ❌ index.html - NAO ENCONTRADO
)

if exist webgis_lucelia.html (
    echo ✅ webgis_lucelia.html - ENCONTRADO
) else (
    echo ❌ webgis_lucelia.html - NAO ENCONTRADO
)

if exist lucelia.geojson (
    echo ✅ lucelia.geojson - ENCONTRADO
) else (
    echo ❌ lucelia.geojson - NAO ENCONTRADO
)

if exist imoveis_rurais_lucelia.geojson (
    echo ✅ imoveis_rurais_lucelia.geojson - ENCONTRADO
) else (
    echo ❌ imoveis_rurais_lucelia.geojson - NAO ENCONTRADO
)

echo.
echo ========================================
echo    Teste Local
echo ========================================
echo.

echo 🌐 Abrindo index.html no navegador...
start index.html

echo.
echo 📱 Se a pagina abriu, teste o link "Acessar WebGIS"
echo.

echo ========================================
echo    Próximos Passos
echo ========================================
echo.

echo Se a pagina abriu localmente:
echo 1. Execute upload_to_github.bat
echo 2. Configure GitHub Pages
echo.

echo Se a pagina NAO abriu:
echo 1. Verifique se todos os arquivos estão na pasta
echo 2. Tente abrir webgis_lucelia.html diretamente
echo.

pause
