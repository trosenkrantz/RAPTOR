@echo off
setlocal

set "BASE_DIR=%~dp0"
set "JAVA_DIR=%BASE_DIR%java"
set "ZULU_VERSION=25.0.5.1"
set "ZULU_BUILD=25.38.201-ca"
set "ZULU_BASE_URL=https://cdn.azul.com/zulu/bin"
set "EXPECTED_SHA256=6c2c84c1541ea2db58bf15387454b21911505ede8d02cfcb7afba2de680ae379"

if exist "%JAVA_DIR%" (
    echo Java already present.
    exit /b 0
)

set "BASE_FILENAME=zulu%ZULU_BUILD%-jre%ZULU_VERSION%-win_x64"
set "FILENAME=%BASE_FILENAME%.zip"
set "URL=%ZULU_BASE_URL%/%FILENAME%"
set "TMP_FILE=%BASE_DIR%%FILENAME%"

echo Downloading %FILENAME%.
curl -fL -o "%TMP_FILE%" "%URL%"

for /f "tokens=*" %%a in ('certutil -hashfile "%TMP_FILE%" SHA256 ^| findstr /v ":"') do set "ACTUAL_SHA256=%%a"
set "ACTUAL_SHA256=%ACTUAL_SHA256: =%"

if not "%ACTUAL_SHA256%"=="%EXPECTED_SHA256%" (
    echo Checksum verification failed.
    exit /b 1
)
echo Verified checksum.

tar -xf "%TMP_FILE%" -C "%BASE_DIR%."

rem Rename the newly created dir
move "%BASE_DIR%%BASE_FILENAME%" "%JAVA_DIR%" >nul

del "%TMP_FILE%"

echo Java set up.

endlocal
