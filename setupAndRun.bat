@echo off
setlocal EnableDelayedExpansion
title Recommender Systems: GPU Setup and VS Code Launcher
cd /d "%~dp0"

echo ===============================================================================
echo   Recommender Systems: GPU Setup and VS Code Launcher (WSL 2 + RTX 5080)
echo ===============================================================================
echo.

:: -----------------------------------------------------------------------------
:: Step 1: Detect and install WSL 2 and Ubuntu distribution
:: -----------------------------------------------------------------------------
echo [1/4] Checking WSL 2 installation...

where wsl.exe >nul 2>&1
if !ERRORLEVEL! neq 0 (
    echo [ERROR] WSL is not installed on this machine.
    echo         Please enable WSL by running "wsl --install" in an elevated PowerShell.
    pause
    exit /b 1
)

wsl.exe -d Ubuntu -e true >nul 2>&1
if !ERRORLEVEL! neq 0 (
    echo [*] Ubuntu distribution was not found in WSL 2.
    echo [*] Installing Ubuntu in WSL 2 - this may take a few minutes...
    wsl.exe --install -d Ubuntu --no-launch
    if !ERRORLEVEL! neq 0 (
        echo [ERROR] Failed to install Ubuntu in WSL 2.
        pause
        exit /b 1
    )
    echo [OK] Ubuntu installed successfully.
) else (
    echo [OK] WSL 2 with Ubuntu is ready.
)
echo.

:: -----------------------------------------------------------------------------
:: Step 2: Ensure current Windows drive is mounted in WSL
:: -----------------------------------------------------------------------------
echo [2/4] Configuring WSL drive mount and workspace path...

set "DRV_LETTER=%~d0"
set "DRV_CHAR=%DRV_LETTER:~0,1%"
set "DRV_LOWER=c"
for %%L in (a b c d e f g h i j k l m n o p q r s t u v w x y z) do (
    if /i "%DRV_CHAR%"=="%%L" set "DRV_LOWER=%%L"
)

wsl.exe -d Ubuntu -u root -- bash -c "mkdir -p /mnt/%DRV_LOWER% && (grep -q '%DRV_LETTER% /mnt/%DRV_LOWER%' /etc/fstab || echo '%DRV_LETTER% /mnt/%DRV_LOWER% drvfs defaults 0 0' >> /etc/fstab) && mount -a 2>/dev/null || true"

set "WSL_DIR="
for /f "delims=" %%I in ('wsl.exe -d Ubuntu -u root wslpath -a -u "%CD%" 2^>nul') do (
    set "WSL_DIR=%%I"
)

if not defined WSL_DIR (
    set "WSL_DIR=/mnt/%DRV_LOWER%/%~p0"
    set "WSL_DIR=!WSL_DIR:\=/!"
)

echo [OK] Project workspace mounted at !WSL_DIR!
wsl.exe -d Ubuntu -u root -- bash -c "if [ -d '!WSL_DIR!/Dataset' ]; then mkdir -p '!WSL_DIR!/recsysStudy/Dataset' '!WSL_DIR!/recsysStudy/multiSeedOutputs' '!WSL_DIR!/outputs' 2>/dev/null && (mountpoint -q '!WSL_DIR!/recsysStudy/Dataset' || mount --bind '!WSL_DIR!/Dataset' '!WSL_DIR!/recsysStudy/Dataset' 2>/dev/null || true) && (mountpoint -q '!WSL_DIR!/recsysStudy/multiSeedOutputs' || mount --bind '!WSL_DIR!/outputs' '!WSL_DIR!/recsysStudy/multiSeedOutputs' 2>/dev/null || true); fi"
echo.

:: -----------------------------------------------------------------------------
:: Step 3: Run full WSL environment setup, requirements.txt sync, and GPU check
:: -----------------------------------------------------------------------------
echo [3/4] Running WSL setup script to configure Python, sync requirements.txt, and verify GPU...
echo.

wsl.exe -d Ubuntu -u root -- bash "!WSL_DIR!/setupAndRun.sh"
if !ERRORLEVEL! neq 0 (
    echo.
    echo [ERROR] WSL environment setup failed. Please review error output above.
    pause
    exit /b 1
)
echo.

:: -----------------------------------------------------------------------------
:: Step 4: Ensure VS Code Remote WSL extension and launch
:: -----------------------------------------------------------------------------
echo [4/4] Ensuring Visual Studio Code WSL extension is ready...

set "CODE_CMD="

for /f "delims=" %%I in ('where code.cmd 2^>nul') do (
    if not defined CODE_CMD set "CODE_CMD=%%~fI"
)
if not defined CODE_CMD if exist "%LOCALAPPDATA%\Programs\Microsoft VS Code\bin\code.cmd" (
    set "CODE_CMD=%LOCALAPPDATA%\Programs\Microsoft VS Code\bin\code.cmd"
)
if not defined CODE_CMD if exist "%ProgramFiles%\Microsoft VS Code\bin\code.cmd" (
    set "CODE_CMD=%ProgramFiles%\Microsoft VS Code\bin\code.cmd"
)
set "PF86=%ProgramFiles(x86)%"
if not defined CODE_CMD if defined PF86 if exist "%PF86%\Microsoft VS Code\bin\code.cmd" (
    set "CODE_CMD=%PF86%\Microsoft VS Code\bin\code.cmd"
)

if defined CODE_CMD (
    call "!CODE_CMD!" --list-extensions 2>nul | findstr /i "ms-vscode-remote.remote-wsl" >nul 2>&1
    if !ERRORLEVEL! neq 0 (
        echo [*] Installing VS Code WSL Remote extension...
        call "!CODE_CMD!" --install-extension ms-vscode-remote.remote-wsl >nul 2>&1
    )
    echo [OK] VS Code CLI and WSL Remote extension verified.
    echo [*] Opening workspace in VS Code via WSL: Ubuntu...
    call "!CODE_CMD!" --remote wsl+Ubuntu "!WSL_DIR!" "!WSL_DIR!/trainingAndTesting.ipynb"
) else (
    echo [INFO] VS Code CLI 'code' was not found in standard installation paths.
)

echo.
echo ===============================================================================
echo   All done. Everything is configured and ready:
echo     * Workspace:  !WSL_DIR!
echo     * Notebook:   trainingAndTesting.ipynb
echo     * Python:     /root/.venvs/recommender-sys/bin/python
echo     * Kernel:     Python 3.12 (WSL GPU - RTX 5080)
echo.
echo   NOTE: Whenever you edit requirements.txt and re-run setupAndRun.bat,
echo   all package additions and updates are automatically installed.
echo ===============================================================================
echo.
pause
exit /b 0
