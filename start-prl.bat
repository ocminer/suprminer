@echo off
setlocal
cd /d "%~dp0"

REM Suprminer: PRL (Pearl) (NVIDIA cards)
REM -a prl follows the pool: it mines the scheme the pool announces.
REM
REM 1. Replace the address below with your own. 2. Save. 3. Double-click this file.
set "PRL_WALLET=YOUR_PRL_WALLET_ADDRESS"
set "WORKER=%COMPUTERNAME%"

if /I "%PRL_WALLET%"=="YOUR_PRL_WALLET_ADDRESS" (
    echo Open start-prl.bat with Notepad, put your PRL address into PRL_WALLET, save it and start it again.
    pause
    exit /b 64
)
if not exist "%~dp0suprminer-neptune.exe" (
    echo Extract the whole miner ZIP first. Keep this file next to suprminer-neptune.exe and its DLLs.
    pause
    exit /b 66
)

"%~dp0suprminer-neptune.exe" -a prl -o stratum+tcp://prl.suprnova.cc:3373 -u %PRL_WALLET%.%WORKER% -p x
set "MINER_EXIT=%ERRORLEVEL%"
echo.
echo Miner stopped. See EXAMPLES.md in this folder for all start files and options.
pause
exit /b %MINER_EXIT%
