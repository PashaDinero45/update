@echo off
echo Checking for Git...
where git >nul 2>&1
if %errorlevel% neq 0 (
    echo Git not found! Downloading Git installer...
    powershell -Command "Invoke-WebRequest -Uri 'https://github.com/git-for-windows/git/releases/download/v2.47.1.windows.1/Git-2.47.1-64-bit.exe' -OutFile '%TEMP%\git_installer.exe'"
    echo Installing Git silently...
    "%TEMP%\git_installer.exe" /VERYSILENT /NORESTART /NOCANCEL
    echo Git installed! Please run this script again.
    pause
    exit
)

echo Git found! Pushing to GitHub...
cd /d "%~dp0"

git init
git add .
git commit -m "Add update tools"
git branch -M main
git remote remove origin 2>nul
git remote add origin https://github.com/PashaDinero45/update.git
git push -u origin main

echo.
echo Done! Check https://github.com/PashaDinero45/update
pause
