@echo off
set GRADLE_VERSION=8.14.3
set PROJECT_DIR=%~dp0
set DIST_ROOT=%PROJECT_DIR%.gradle-bootstrap
set GRADLE_HOME=%DIST_ROOT%\gradle-%GRADLE_VERSION%
set ARCHIVE=%DIST_ROOT%\gradle-%GRADLE_VERSION%-bin.zip
if not exist "%GRADLE_HOME%\bin\gradle.bat" (
  if not exist "%DIST_ROOT%" mkdir "%DIST_ROOT%"
  if not exist "%ARCHIVE%" powershell -NoProfile -Command "Invoke-WebRequest 'https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip' -OutFile '%ARCHIVE%'"
  powershell -NoProfile -Command "Expand-Archive -Force '%ARCHIVE%' '%DIST_ROOT%'"
)
call "%GRADLE_HOME%\bin\gradle.bat" -p "%PROJECT_DIR%" %*
