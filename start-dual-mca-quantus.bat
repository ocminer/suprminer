@echo off
setlocal
cd /d "%~dp0"

REM Suprminer: DUAL: MCA + Quantus on one card (NVIDIA cards)
REM Both coins are mined at the same time on the same card. MCA takes 75 % of the card unless you say otherwise.
REM Add --dual-split 90 to give MCA nearly the whole card, or --dual-split 50 to give Quantus more.
REM The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.
REM
REM 1. Replace the addresses below with your own. 2. Save. 3. Double-click this file.
set "MCA_WALLET=YOUR_MCA_WALLET_ADDRESS"
set "QUANTUS_WALLET=YOUR_QUANTUS_WALLET_ADDRESS"
set "WORKER=%COMPUTERNAME%"

if /I "%MCA_WALLET%"=="YOUR_MCA_WALLET_ADDRESS" (
    echo Open start-dual-mca-quantus.bat with Notepad, put your MCA address into MCA_WALLET, save it and start it again.
    pause
    exit /b 64
)
if /I "%QUANTUS_WALLET%"=="YOUR_QUANTUS_WALLET_ADDRESS" (
    echo Open start-dual-mca-quantus.bat with Notepad, put your Quantus address into QUANTUS_WALLET, save it and start it again.
    pause
    exit /b 64
)
if not exist "%~dp0suprminer-neptune.exe" (
    echo Extract the whole miner ZIP first. Keep this file next to suprminer-neptune.exe and its DLLs.
    pause
    exit /b 66
)

"%~dp0suprminer-neptune.exe" -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u %MCA_WALLET%.%WORKER% -p x -aa quantus -oo stratum+tcp://quantus.suprnova.cc:7071 -uu %QUANTUS_WALLET%.%WORKER% -pp x
set "MINER_EXIT=%ERRORLEVEL%"
echo.
echo Miner stopped. See EXAMPLES.md in this folder for all start files and options.
pause
exit /b %MINER_EXIT%
