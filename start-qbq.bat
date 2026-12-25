@echo off
setlocal
cd /d "%~dp0"

REM Suprminer: QUBIQOIN (QBQ) (NVIDIA and AMD cards)
REM Cards with 4 GB of memory or more. Solo mining: port 8985 instead of 8984.
REM
REM 1. Replace the address below with your own. 2. Save. 3. Double-click this file.
set "QBQ_WALLET=YOUR_QBQ_WALLET_ADDRESS"
set "WORKER=%COMPUTERNAME%"

if /I "%QBQ_WALLET%"=="YOUR_QBQ_WALLET_ADDRESS" (
    echo Open start-qbq.bat with Notepad, put your QUBIQOIN address, it starts with qbq1, into QBQ_WALLET, save it and start it again.
    pause
    exit /b 64
)
if not exist "%~dp0suprminer-neptune.exe" (
    echo Extract the whole miner ZIP first. Keep this file next to suprminer-neptune.exe and its DLLs.
    pause
    exit /b 66
)

"%~dp0suprminer-neptune.exe" -a qbq -o stratum+tcp://qbq.suprnova.cc:8984 -u %QBQ_WALLET%.%WORKER% -p x
set "MINER_EXIT=%ERRORLEVEL%"
echo.
echo Miner stopped. See EXAMPLES.md in this folder for all start files and options.
pause
exit /b %MINER_EXIT%
