@echo off
chcp 65001 >nul
setlocal
echo ============================================================
echo   HydroConvert Pro - Generador de .EXE Rapido (Windows)
echo ============================================================
echo.

if not exist "ui\index.html" (
    echo [ERROR] Falta el archivo ui\index.html
    echo Descarga index.html desde el chat y guardalo en la carpeta ui\
    pause
    exit /b 1
)

set CSC=%SystemRoot%\Microsoft.NET\Framework64\v4.0.30319\csc.exe
if not exist "%CSC%" set CSC=%SystemRoot%\Microsoft.NET\Framework\v4.0.30319\csc.exe

if not exist "%CSC%" (
    echo [ERROR] No se encontro csc.exe de .NET Framework 4.x en este equipo.
    pause
    exit /b 1
)

echo Compilando HydroConvertPro_Rapido.exe ...
"%CSC%" /nologo /optimize+ /target:winexe /out:HydroConvertPro_Rapido.exe /win32icon:src-tauri\icons\icon.ico /reference:System.Windows.Forms.dll launcher.cs

if errorlevel 1 (
    echo [ERROR] Fallo la compilacion.
    pause
    exit /b 1
)

echo.
echo [OK] Ejecutable creado: HydroConvertPro_Rapido.exe
echo Iniciando aplicacion...
start "" "%~dp0HydroConvertPro_Rapido.exe"
pause
