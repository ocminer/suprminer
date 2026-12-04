@echo off
setlocal
cd /d "%~dp0"

REM Suprminer: MCA (NVIDIA and AMD cards)
REM
REM 1. Replace the address below with your own. 2. Save. 3. Double-click this file.
set "MCA_WALLET=YOUR_MCA_WALLET_ADDRESS"
set "WORKER=%COMPUTERNAME%"

if /I "%MCA_WALLET%"=="YOUR_MCA_WALLET_ADDRESS" (
    echo Open start-mca.bat with Notepad, put your MCA address into MCA_WALLET, save it and start it again.
    pause
    exit /b 64
)
if not exist "%~dp0suprminer-neptune.exe" (
    echo Extract the whole miner ZIP first. Keep this file next to suprminer-neptune.exe and its DLLs.
    pause
    exit /b 66
)

"%~dp0suprminer-neptune.exe" -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u %MCA_WALLET%.%WORKER% -p x
set "MINER_EXIT=%ERRORLEVEL%"
echo.
echo Miner stopped. See EXAMPLES.md in this folder for all start files and options.
pause
exit /b %MINER_EXIT%
