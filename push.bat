@echo off
cd /d "C:\Users\华为\Louis_Pi"

echo === Louis_Pi Push to GitHub ===
echo.

echo Step 1: git init
git init

echo Step 2: git add
git add .

echo Step 3: git commit
git commit -m "feat: Louis_Pi - DeepSeek AI"

echo Step 4: git remote
git remote remove origin 2>nul
git remote add origin https://github.com/CapriceDreams/Louis_Pi.git

echo Step 5: git push
git branch -M main
git push -u origin main

if errorlevel 1 (
    echo.
    echo Push failed, trying with proxy...
    git config --global http.proxy http://127.0.0.1:7890
    git config --global https.proxy http://127.0.0.1:7890
    git push -u origin main
    git config --global --unset http.proxy 2>nul
    git config --global --unset https.proxy 2>nul
)

pause
