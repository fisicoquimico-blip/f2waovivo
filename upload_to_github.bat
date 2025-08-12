@echo off
echo ========================================
echo    Upload WebGIS Lucelia para GitHub
echo ========================================
echo.

echo 1. Verificando se o Git esta instalado...
git --version >nul 2>&1
if errorlevel 1 (
    echo ERRO: Git nao esta instalado!
    echo Por favor, instale o Git em: https://git-scm.com/
    pause
    exit /b 1
)
echo Git encontrado!
echo.

echo 2. Inicializando repositorio Git...
if not exist .git (
    git init
    echo Repositorio inicializado.
) else (
    echo Repositorio Git ja existe.
)
echo.

echo 3. Adicionando repositorio remoto...
git remote remove origin 2>nul
git remote add origin https://github.com/fisicoquimico-blip/f2waovivo.git
echo Repositorio remoto configurado.
echo.

echo 4. Adicionando todos os arquivos...
git add .
echo Arquivos adicionados.
echo.

echo 5. Fazendo commit...
git commit -m "Adicionar WebGIS Lucelia - Sistema de Informacao Geografica"
echo Commit realizado.
echo.

echo 6. Fazendo push para o GitHub...
git push -u origin main
if errorlevel 1 (
    echo Tentando push para master...
    git push -u origin master
)
echo.

echo ========================================
echo    Upload concluido!
echo ========================================
echo.
echo URL do seu WebGIS:
echo https://fisicoquimico-blip.github.io/f2waovivo
echo.
echo Lembre-se de ativar o GitHub Pages:
echo 1. Vá para Settings do repositorio
echo 2. Role para baixo até Pages
echo 3. Selecione "Deploy from a branch"
echo 4. Escolha a branch main ou master
echo 5. Clique em Save
echo.
pause
upload_to_github.bat
