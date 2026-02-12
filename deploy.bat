@echo off
REM GitHub Deployment Script for Windows
REM Quick deployment helper for Sign Language Recognition

echo 🚀 Sign Language Recognition - GitHub Deployment
echo ==================================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Git is not installed. Please install Git first.
    echo Download from: https://git-scm.com
    pause
    exit /b 1
)

echo ✅ Git is installed
echo.

REM Get repository URL
set /p REPO_URL="Enter your GitHub repository URL: "

REM Check if already a git repo
if exist ".git" (
    echo ✅ Git already initialized
    git remote set-url origin "%REPO_URL%"
) else (
    echo 📦 Initializing Git...
    git init
    git remote add origin "%REPO_URL%"
)

REM Show status
echo.
echo 📊 Current Status:
git remote -v
echo.

REM Add all files
echo 📝 Adding files...
git add .

REM Show what will be committed
echo.
echo ℹ️  Files to be committed:
git status

REM Commit
set /p COMMIT_MSG="Commit message (default: 'Initial commit'): "
if "%COMMIT_MSG%"=="" (
    set COMMIT_MSG=Initial commit: React and Flutter sign language recognition app
)
git commit -m "%COMMIT_MSG%"

REM Set main branch
echo.
echo 🌿 Setting up main branch...
git branch -M main

REM Push
echo 🚀 Pushing to GitHub...
git push -u origin main

echo.
echo ✅ Deployment Complete!
echo.
echo 🎉 Your repository is now on GitHub!
echo.
echo Repository: %REPO_URL%
echo.
echo 📚 Next steps:
echo 1. Visit your repository URL
echo 2. Verify all files are there
echo 3. Share the link with others
echo 4. Enable branch protection (optional)
echo.
echo Happy coding! 💜
pause
