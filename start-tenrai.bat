@echo off
setlocal
cd /d "%~dp0"

REM Suprminer: Tenrai (NVIDIA and AMD cards)
REM The NVIDIA package also supports Pascal cards such as the GTX 1080 Ti. Use the same command.
REM The 2 GiB dataset needs additional free video memory for mining.
REM
REM 1. Replace the address below with your own. 2. Save. 3. Double-click this file.
set "TENRAI_WALLET=YOUR_TENRAI_WALLET_ADDRESS"
set "WORKER=%COMPUTERNAME%"

if /I "%TENRAI_WALLET%"=="YOUR_TENRAI_WALLET_ADDRESS" (
    echo Open start-tenrai.bat with Notepad, put your Tenrai address starting with trai1 into TENRAI_WALLET, save it and start it again.
    pause
    exit /b 64
)
if not exist "%~dp0suprminer-neptune.exe" (
    echo Extract the whole miner ZIP first. Keep this file next to suprminer-neptune.exe and its DLLs.
    pause
    exit /b 66
)

"%~dp0suprminer-neptune.exe" -a tenrai -o stratum2+tls://trai.suprnova.cc:8686 -u %TENRAI_WALLET%.%WORKER% -p x
set "MINER_EXIT=%ERRORLEVEL%"
echo.
echo Miner stopped. See EXAMPLES.md in this folder for all start files and options.
pause
exit /b %MINER_EXIT%
