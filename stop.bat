@echo off
echo Deteniendo servidor de Ollama UI...

:: Matar proceso de Python (Frontend)
taskkill /F /FI "WINDOWTITLE eq python*" /IM python.exe /T 2>nul
if %ERRORLEVEL% EQU 0 (
    echo - Frontend detenido correctamente.
) else (
    echo - El Frontend no estaba corriendo o no se pudo detener.
)

:: Limpiar logs opcionalmente
if exist frontend.log del frontend.log

echo.
echo El proceso ha sido detenido.
pause
