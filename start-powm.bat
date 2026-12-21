@echo off
setlocal
cd /d "%~dp0"

REM Suprminer: PowMachina (POWM) (NVIDIA and AMD cards)
REM This mines PowMachina's GPU lane. The coin's CPU lane is mined with our cpuminer-opt-supr (-a rx/powm), which can run beside it.
REM The dataset takes about 1 GB of video memory per card.
REM
REM 1. Replace the address below with your own. 2. Save. 3. Double-click this file.
set "POWM_WALLET=YOUR_POWM_WALLET_ADDRESS"
set "WORKER=%COMPUTERNAME%"

if /I "%POWM_WALLET%"=="YOUR_POWM_WALLET_ADDRESS" (
    echo Open start-powm.bat with Notepad, put your PowMachina address, it starts with powm1, into POWM_WALLET, save it and start it again.
    pause
    exit /b 64
)
if not exist "%~dp0suprminer-neptune.exe" (
    echo Extract the whole miner ZIP first. Keep this file next to suprminer-neptune.exe and its DLLs.
    pause
    exit /b 66
)

"%~dp0suprminer-neptune.exe" -a powm -o stratum+tcp://powm.suprnova.cc:7712 -u %POWM_WALLET%.%WORKER% -p x
set "MINER_EXIT=%ERRORLEVEL%"
echo.
echo Miner stopped. See EXAMPLES.md in this folder for all start files and options.
pause
exit /b %MINER_EXIT%
