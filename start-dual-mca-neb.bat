@echo off
setlocal
cd /d "%~dp0"

REM Suprminer: DUAL: MCA + NEB on one card (NVIDIA cards)
REM Both coins are mined at the same time on the same card, half of the card each unless you say otherwise.
REM Add --dual-split 70 to give MCA more of the card, or --dual-split 30 to give NEB more.
REM The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.
REM
REM 1. Replace the addresses below with your own. 2. Save. 3. Double-click this file.
set "MCA_WALLET=YOUR_MCA_WALLET_ADDRESS"
set "NEB_WALLET=YOUR_NEB_WALLET_ADDRESS"
set "WORKER=%COMPUTERNAME%"

if /I "%MCA_WALLET%"=="YOUR_MCA_WALLET_ADDRESS" (
    echo Open start-dual-mca-neb.bat with Notepad, put your MCA address into MCA_WALLET, save it and start it again.
    pause
    exit /b 64
)
if /I "%NEB_WALLET%"=="YOUR_NEB_WALLET_ADDRESS" (
    echo Open start-dual-mca-neb.bat with Notepad, put your NEB address, it starts with neb1, into NEB_WALLET, save it and start it again.
    pause
    exit /b 64
)
if not exist "%~dp0suprminer-neptune.exe" (
    echo Extract the whole miner ZIP first. Keep this file next to suprminer-neptune.exe and its DLLs.
    pause
    exit /b 66
)

"%~dp0suprminer-neptune.exe" -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u %MCA_WALLET%.%WORKER% -p x -aa neb -oo stratum+tcp://neb.suprnova.cc:7804 -uu %NEB_WALLET%.%WORKER% -pp x
set "MINER_EXIT=%ERRORLEVEL%"
echo.
echo Miner stopped. See EXAMPLES.md in this folder for all start files and options.
pause
exit /b %MINER_EXIT%
