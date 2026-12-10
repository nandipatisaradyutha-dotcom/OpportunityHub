@echo off
title Upload OpportunityHub to GitHub
cd /d "%~dp0"
echo.
echo ============================================================
echo  Upload OpportunityHub to GitHub
echo ============================================================
echo.
echo  STEP 1: In your browser, sign in to the GitHub account you
echo  want to use, and create a NEW, EMPTY, PUBLIC repository
echo  named OpportunityHub (do NOT add a README or .gitignore).
echo.
set /p READY=Done creating the empty repo? Press Enter to continue...
echo.
set /p USERNAME=Type that account's GitHub username and press Enter: 
if "%USERNAME%"=="" (
  echo No username entered. Nothing was uploaded.
  pause
  exit /b 1
)

where git >nul 2>nul
if errorlevel 1 (
  echo Git is not installed. Get it from https://git-scm.com and run this again.
  pause
  exit /b 1
)

if not exist ".git" (
  git init -b main
)
git add .
git commit -m "OpportunityHub: full-stack internship & job portal"
git remote remove origin >nul 2>nul
git remote add origin https://github.com/%USERNAME%/OpportunityHub.git
echo.
echo Uploading... if a GitHub sign-in window opens, sign in to %USERNAME%.
git push -u origin main
if errorlevel 1 (
  echo.
  echo Upload failed. Check the repo exists and is empty, then run this again.
) else (
  echo.
  echo Done! Open https://github.com/%USERNAME%/OpportunityHub
)
echo.
pause
