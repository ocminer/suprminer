@echo off
setlocal
cd /d "%~dp0"

REM Suprminer: VIDI (NVIDIA and AMD cards)
REM Needs cards with at least 10 GB of memory (NVIDIA RTX 30 or newer, AMD RX 6000 or newer).
REM The first start downloads the network's model once (8.7 GB) into the folder vidi-model; --vidi-model DIR puts it elsewhere.
REM
REM 1. Replace the address below with your own. 2. Save. 3. Double-click this file.
set "VIDI_WALLET=YOUR_VIDI_WALLET_ADDRESS"
set "WORKER=%COMPUTERNAME%"

if /I "%VIDI_WALLET%"=="YOUR_VIDI_WALLET_ADDRESS" (
    echo Open start-vidi.bat with Notepad, put your VIDI address, it starts with vidi1, into VIDI_WALLET, save it and start it again.
    pause
    exit /b 64
)
if not exist "%~dp0suprminer-neptune.exe" (
    echo Extract the whole miner ZIP first. Keep this file next to suprminer-neptune.exe and its DLLs.
    pause
    exit /b 66
)

"%~dp0suprminer-neptune.exe" -a vidi -o stratum+tcp://vidi.suprnova.cc:8422 -u %VIDI_WALLET%.%WORKER% -p x
set "MINER_EXIT=%ERRORLEVEL%"
echo.
echo Miner stopped. See EXAMPLES.md in this folder for all start files and options.
pause
exit /b %MINER_EXIT%
