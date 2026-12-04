@echo off
setlocal
cd /d "%~dp0"

REM Suprminer: DUAL: PRL + NEB on one card (NVIDIA cards)
REM The card mines PRL and switches completely to NEB for every NEB TESS block, then back.
REM The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.
REM From the NEB hard fork (block 30420, about 9 December 2026) NEB needs the card for every block: the switch
REM turns itself off and NEB keeps the card. Use start-dual-mca-prl or one coin per card after the fork.
REM
REM 1. Replace the addresses below with your own. 2. Save. 3. Double-click this file.
set "NEB_WALLET=YOUR_NEB_WALLET_ADDRESS"
set "PRL_WALLET=YOUR_PRL_WALLET_ADDRESS"
set "WORKER=%COMPUTERNAME%"

if /I "%NEB_WALLET%"=="YOUR_NEB_WALLET_ADDRESS" (
    echo Open start-dual-prl-neb.bat with Notepad, put your NEB address, it starts with neb1, into NEB_WALLET, save it and start it again.
    pause
    exit /b 64
)
if /I "%PRL_WALLET%"=="YOUR_PRL_WALLET_ADDRESS" (
    echo Open start-dual-prl-neb.bat with Notepad, put your PRL address into PRL_WALLET, save it and start it again.
    pause
    exit /b 64
)
if not exist "%~dp0suprminer-neptune.exe" (
    echo Extract the whole miner ZIP first. Keep this file next to suprminer-neptune.exe and its DLLs.
    pause
    exit /b 66
)

"%~dp0suprminer-neptune.exe" -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u %NEB_WALLET%.%WORKER% -p x -aa prlold -oo stratum+tcp://prl.suprnova.cc:3373 -uu %PRL_WALLET%.%WORKER% -pp x --prl-neb-tess-autoswitch
set "MINER_EXIT=%ERRORLEVEL%"
echo.
echo Miner stopped. See EXAMPLES.md in this folder for all start files and options.
pause
exit /b %MINER_EXIT%
