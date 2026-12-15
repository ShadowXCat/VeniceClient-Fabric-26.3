@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title Venice Client - Fabric 26.3 build

echo ============================================
echo   Venice Client 1.2.0 - Fabric 26.3
echo ============================================
echo.

if defined JAVA_HOME if exist "%JAVA_HOME%\bin\java.exe" set "PATH=%JAVA_HOME%\bin;%PATH%"

where java >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Java was not found. Install JDK 25 and set JAVA_HOME.
  goto :fail
)

set "JAVA_VERSION_LINE="
for /f "tokens=*" %%V in ('java -version 2^>^&1 ^| findstr /i "version"') do if not defined JAVA_VERSION_LINE set "JAVA_VERSION_LINE=%%V"
echo Detected Java: %JAVA_VERSION_LINE%
echo %JAVA_VERSION_LINE% | findstr /c:"25." >nul
if errorlevel 1 (
  echo [ERROR] This project requires JDK 25 for Minecraft 26.3.
  echo Install JDK 25, then set JAVA_HOME to its installation folder.
  goto :fail
)

set "GRADLE_VERSION=9.6.0"
set "GRADLE_HOME_LOCAL=%LOCALAPPDATA%\VeniceClient\gradle-%GRADLE_VERSION%"
set "GRADLE_EXE=%GRADLE_HOME_LOCAL%\bin\gradle.bat"
if exist "%GRADLE_EXE%" goto :runbuild

set "BOOTSTRAP_DIR=%LOCALAPPDATA%\VeniceClient\bootstrap"
set "GRADLE_ZIP=%BOOTSTRAP_DIR%\gradle-%GRADLE_VERSION%-bin.zip"
if not exist "%BOOTSTRAP_DIR%" mkdir "%BOOTSTRAP_DIR%" >nul 2>nul
if not exist "%BOOTSTRAP_DIR%" (
  echo [ERROR] Cannot create Gradle bootstrap folder.
  goto :fail
)

echo Downloading Gradle %GRADLE_VERSION%...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip' -OutFile '%GRADLE_ZIP%'"
if errorlevel 1 (
  echo [ERROR] Gradle download failed. Check your internet connection.
  goto :fail
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; Expand-Archive -LiteralPath '%GRADLE_ZIP%' -DestinationPath '%BOOTSTRAP_DIR%' -Force; Move-Item -LiteralPath '%BOOTSTRAP_DIR%\gradle-%GRADLE_VERSION%' -Destination '%GRADLE_HOME_LOCAL%' -Force"
if errorlevel 1 (
  echo [ERROR] Could not extract Gradle.
  goto :fail
)
if not exist "%GRADLE_EXE%" (
  echo [ERROR] Gradle executable was not found after extraction.
  goto :fail
)

:runbuild
echo Using Gradle: %GRADLE_EXE%
call "%GRADLE_EXE%" --no-daemon build
if errorlevel 1 (
  echo [ERROR] Build failed. Read the error messages above.
  goto :fail
)

echo [SUCCESS] Build completed.
echo Output folder: %~dp0build\libs\
explorer "%~dp0build\libs"
pause
exit /b 0

:fail
echo.
echo Build did not complete.
pause
exit /b 1
