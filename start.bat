@echo off
setlocal
cd /d "%~dp0"
echo ==========================================
echo       CROPCARE360 - JAVA BACKEND
echo ==========================================
where java >nul 2>nul
if errorlevel 1 (
  echo Java is not installed. Install Java 17 or newer first.
  echo https://adoptium.net/temurin/releases/
  pause
  exit /b 1
)
echo Java detected. The project will download Maven and required libraries if needed.
if not exist ".tools\apache-maven-3.9.9\bin\mvn.cmd" (
  if not exist ".tools" mkdir ".tools"
  echo Downloading Apache Maven 3.9.9...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue'; Invoke-WebRequest 'https://archive.apache.org/dist/maven/maven-3/3.9.9/binaries/apache-maven-3.9.9-bin.zip' -OutFile '.tools\maven.zip'; Expand-Archive -Force '.tools\maven.zip' '.tools'; Remove-Item '.tools\maven.zip'"
  if errorlevel 1 (
    echo Maven download failed. Check internet connection.
    pause
    exit /b 1
  )
)
echo Starting CropCare360 at http://127.0.0.1:8080
call ".tools\apache-maven-3.9.9\bin\mvn.cmd" spring-boot:run
pause
