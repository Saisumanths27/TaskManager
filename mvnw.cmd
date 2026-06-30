@echo off
setlocal
set MAVEN_VERSION=3.9.9
set WRAPPER_DIR=%~dp0.mvn\wrapper
set MAVEN_HOME=%WRAPPER_DIR%\apache-maven-%MAVEN_VERSION%
set MAVEN_BIN=%MAVEN_HOME%\bin\mvn.cmd

if exist "%MAVEN_BIN%" goto runmaven

echo Maven was not found locally. Downloading Maven %MAVEN_VERSION%...
powershell -NoProfile -ExecutionPolicy Bypass -Command "New-Item -ItemType Directory -Force -Path '%WRAPPER_DIR%' | Out-Null; [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://archive.apache.org/dist/maven/maven-3/%MAVEN_VERSION%/binaries/apache-maven-%MAVEN_VERSION%-bin.zip' -OutFile '%WRAPPER_DIR%\apache-maven.zip'; Expand-Archive -Force '%WRAPPER_DIR%\apache-maven.zip' '%WRAPPER_DIR%'"
if errorlevel 1 (
  echo Failed to download Maven. Please install Maven manually or check your internet connection.
  exit /b 1
)

:runmaven
call "%MAVEN_BIN%" %*
