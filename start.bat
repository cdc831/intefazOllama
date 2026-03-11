@echo off
echo Iniciando interfaz de Ollama UI...

:: Recordatorio para CORS
echo =======================================================
echo IMPORTANTE:
echo Asegurate de que Ollama esta corriendo con CORS habilitado.
echo Si aun no lo has iniciado, abre OTRA ventana de terminal y ejecuta:
echo set OLLAMA_ORIGINS="*" ^&^& ollama serve
echo =======================================================
echo.

:: Iniciar frontend (Python HTTP server)
echo Iniciando Frontend (HTML/JS) en el puerto 8080...
start /B python -m http.server 8080 > frontend.log 2>&1

echo.
echo =======================================================
echo Todo listo!
echo Abre tu navegador en: http://localhost:8080
echo.
echo Para detener el servidor Web, ejecuta: stop.bat
echo =======================================================
