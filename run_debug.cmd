@echo off
setlocal

set "debug_dir=%~dp0Binaries\Debug\App"
set "debug_exe=%debug_dir%\MapGyver.exe"

if not exist "%debug_exe%" (
    echo MapGyver Debug x64 executable is missing. Build Builds\VisualStudio2022\MapGyver.sln with Configuration=Debug and Platform=x64 first. 1>&2
    exit /b 1
)

tasklist /FI "IMAGENAME eq MapGyver.exe" /NH | findstr /B /I /C:"MapGyver.exe " >nul
if not errorlevel 1 (
    echo MapGyver is already running. Quit it and run this command again. 1>&2
    exit /b 1
)

start "MapGyver Debug" /D "%debug_dir%" "%debug_exe%" %*
exit /b %errorlevel%
