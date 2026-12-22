@echo off
setlocal EnableExtensions
title Cuberite - Native Windows Build (Legacy Protocol 29)

cd /d "%~dp0"
echo.
echo ============================================================
echo   CUBERITE LEGACY - MINECRAFT 1.2.5 / NATIVE C++
echo ============================================================
echo.

where cmake >nul 2>nul
if errorlevel 1 (
  echo [ERROR] CMake no esta instalado o no esta en PATH.
  echo Instala CMake 3.21 a 3.31 y vuelve a ejecutar este archivo.
  goto :fail
)

where git >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Git no esta instalado o no esta en PATH.
  echo Se necesita Git para recuperar los submodulos de compilacion.
  goto :fail
)

for /f "tokens=3" %%V in ('cmake --version') do (
  set "CMAKE_VERSION=%%V"
  goto :version_found
)
:version_found
for /f "tokens=1 delims=." %%M in ("%CMAKE_VERSION%") do set "CMAKE_MAJOR=%%M"
if not defined CMAKE_MAJOR (
  echo [ERROR] No se pudo determinar la version de CMake.
  goto :fail
)
if %CMAKE_MAJOR% GEQ 4 (
  echo [ERROR] Esta rama usa un CMake antiguo. CMake 4.x elimino compatibilidad
  echo con politicas anteriores a 3.5. Usa CMake 3.31.x para esta rama.
  goto :fail
)

echo [INFO] Recuperando solo las dependencias C++ necesarias...
git submodule sync --recursive
if errorlevel 1 goto :submodule_error
git submodule update --init --recursive lib/polarssl lib/SQLiteCpp
if errorlevel 1 goto :submodule_error

if not exist "lib\polarssl\CMakeLists.txt" (
  echo [ERROR] No se encontro lib\polarssl. El submodulo esta incompleto.
  goto :fail
)
if not exist "lib\SQLiteCpp\CMakeLists.txt" (
  echo [ERROR] No se encontro lib\SQLiteCpp. El submodulo esta incompleto.
  goto :fail
)

echo.
echo [INFO] Configurando Visual Studio 2022 x64...
if not exist "build" mkdir "build"
cmake -S . -B build -G "Visual Studio 17 2022" -A x64 -DBUILD_TOOLS=OFF -DBUILD_UNSTABLE_TOOLS=OFF -DSELF_TEST=OFF
if errorlevel 1 (
  echo.
  echo [ERROR] CMake no pudo generar el proyecto.
  echo Esta version historica fue desarrollada originalmente con MSVC 2008/2013.
  echo Visual Studio 2022 puede requerir ajustes de compatibilidad adicionales.
  goto :fail
)

echo.
echo [INFO] Compilando en Release...
cmake --build build --config Release --parallel 4
if errorlevel 1 (
  echo.
  echo [ERROR] La compilacion fallo. Revisa el primer error C++ mostrado arriba.
  goto :fail
)

if not exist "MCServer\MCServer.exe" (
  echo [ERROR] La compilacion termino, pero no aparecio MCServer\MCServer.exe.
  goto :fail
)

echo.
echo [OK] Ejecutable generado:
echo     %CD%\MCServer\MCServer.exe
echo.
echo Ejecuta START-SERVER.bat para iniciar el servidor.
echo.
pause
exit /b 0

:submodule_error
echo [ERROR] No se pudieron recuperar las dependencias nativas.
echo Comprueba la conexion y vuelve a ejecutar BUILD-WINDOWS.bat.
goto :fail

:fail
echo.
pause
exit /b 1
