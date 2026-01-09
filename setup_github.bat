@echo off
REM Quick GitHub Setup Script for Windows

echo === 3D Food Printer - GitHub Setup ===
echo.

REM Check if git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Git is not installed!
    echo Please install Git from: https://git-scm.com/download/win
    pause
    exit /b 1
)

REM Initialize git if not already done
if not exist .git (
    echo Initializing Git repository...
    git init
) else (
    echo Git repository already initialized.
)

REM Add all files
echo Adding files to Git...
git add .

REM Create initial commit
echo Creating initial commit...
git commit -m "Initial commit: 3D Food Printer project with complete documentation"

REM Add remote
echo.
echo Adding GitHub remote...
git remote add origin https://github.com/sharvil45/3D-Food-Printer.git

REM Set main branch
git branch -M main

REM Push to GitHub
echo.
echo Pushing to GitHub...
echo You will be prompted for credentials:
echo - Username: sharvil45
echo - Password: Use Personal Access Token (not your GitHub password!)
echo.
echo To create a token: GitHub Settings ^> Developer settings ^> Personal access tokens
echo.
pause
git push -u origin main

echo.
echo === Setup Complete! ===
echo Visit: https://github.com/sharvil45/3D-Food-Printer
pause
