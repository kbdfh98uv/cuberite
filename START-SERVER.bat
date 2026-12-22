@echo off
setlocal EnableExtensions
title Cuberite - Minecraft 1.2.5 Native Server

cd /d "%~dp0"

if not exist "MCServer\MCServer.exe" (
  echo.
  echo [ERROR] No existe MCServer\MCServer.exe.
  echo Primero ejecuta BUILD-WINDOWS.bat desde esta carpeta.
  echo.
  pause
  exit /b 1
)

if not exist "MCServer\lua51.dll" (
  echo.
  echo [ERROR] Falta MCServer\lua51.dll.
  echo La compilacion esta incompleta; vuelve a ejecutar BUILD-WINDOWS.bat.
  echo.
  pause
  exit /b 1
)

pushd "MCServer"
echo.
echo ============================================================
echo   CUBERITE - SERVIDOR NATIVO C++ / MINECRAFT 1.2.5
echo ============================================================
echo.
echo Cliente compatible: Minecraft Java Edition 1.2.5
echo Protocolo: 29
echo Java / JVM / JAR del servidor: NO UTILIZADOS
echo.
echo Para apagarlo, escribe "stop" en la consola del servidor.
echo.
MCServer.exe %*
set "SERVER_EXIT=%ERRORLEVEL%"
popd

echo.
if not "%SERVER_EXIT%"=="0" (
  echo [AVISO] El servidor termino con codigo %SERVER_EXIT%.
) else (
  echo [INFO] El servidor se cerro.
)
pause
exit /b %SERVER_EXIT%
