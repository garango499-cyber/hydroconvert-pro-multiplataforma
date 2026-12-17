@echo off
chcp 65001 >nul
setlocal
echo ============================================================
echo   HydroConvert Pro - Compilador .EXE Portable (Tauri 2)
echo ============================================================
echo.

if not exist "ui\index.html" (
    echo [ERROR] Falta el archivo ui\index.html
    echo Descarga index.html desde el chat y guardalo en la carpeta ui\
    pause
    exit /b 1
)

where cargo >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Rust/Cargo no esta instalado en este equipo.
    echo Instala Rust desde: https://rustup.rs/
    echo Y Visual Studio Build Tools ^(carga "Desarrollo para el escritorio con C++"^)
    pause
    exit /b 1
)

cargo tauri --version >nul 2>&1
if errorlevel 1 (
    echo Instalando tauri-cli v2 ^(solo la primera vez, toma unos minutos^)...
    cargo install tauri-cli --version "^2.0.0" --locked
    if errorlevel 1 (
        echo [ERROR] No se pudo instalar tauri-cli.
        pause
        exit /b 1
    )
)

echo.
echo Compilando binario nativo Windows x64 ^(modo portable sin instalador^)...
cd src-tauri
cargo tauri build --no-bundle
if errorlevel 1 (
    echo.
    echo [ERROR] Fallo la compilacion con Tauri. Revisa los mensajes anteriores.
    cd ..
    pause
    exit /b 1
)

cd ..
if exist "src-tauri\target\release\hydroconvert-pro.exe" (
    copy /Y "src-tauri\target\release\hydroconvert-pro.exe" "HydroConvertPro.exe" >nul
    echo.
    echo ============================================================
    echo [OK] Compilacion exitosa!
    echo Ejecutable portable unico listo en:
    echo   %~dp0HydroConvertPro.exe
    echo ============================================================
    echo Ya puedes copiar HydroConvertPro.exe a cualquier USB o PC Windows 10/11.
) else (
    echo [AVISO] Compilo pero no se encontro la ruta esperada del .exe.
)
pause
