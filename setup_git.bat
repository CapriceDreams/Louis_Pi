@echo off
echo ========================================
echo   Louis Pi - Git Setup & Deploy
echo ========================================
echo.

cd /d "%~dp0"

:: Initialize git
git init
echo [OK] git init

:: Add all files
git add .
echo [OK] git add

:: Commit
git commit -m "feat: Louis Pi Agent - Mac风格三栏AI工作台，支持PDF/Word/Excel/PPT解析 + DeepSeek对话"
echo [OK] git commit

:: Ask for GitHub repo URL
echo.
echo --------------------------------------------------
echo  接下来推送到 GitHub。请先确保你已在 GitHub 上创建了仓库 Louis_Pi
echo  然后输入仓库地址，例如:
echo    https://github.com/你的用户名/Louis_Pi.git
echo --------------------------------------------------
echo.

set /p repo_url="请输入 GitHub 仓库地址: "

git remote add origin %repo_url%
echo [OK] git remote add

git branch -M main
echo [OK] git branch -M main

git push -u origin main
echo [OK] git push

echo.
echo ========================================
echo   部署完成！
echo ========================================
pause
