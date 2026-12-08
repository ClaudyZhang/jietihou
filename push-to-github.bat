@echo off
cd /d "%~dp0"
echo ==========================================
echo  Jietihou SEO site - push to GitHub Pages
echo ==========================================
echo.
echo Files to push: 1350
echo Repository: claudyzhang.github.io
echo.
echo IMPORTANT: if a GitHub sign-in window pops up,
echo choose the ClaudyZhang account that owns the repo.
echo.
echo Clearing previous GitHub credential...
(
  echo protocol=https
  echo host=github.com
  echo.
) | git credential-manager erase >nul 2>&1
git remote remove origin >nul 2>&1
git remote add origin https://github.com/claudyzhang/claudyzhang.github.io.git
echo Remote URL:
git remote -v
echo.
git push -u origin main
if errorlevel 1 (
  echo.
  echo [FAILED] Please send me a screenshot of the red error.
  echo          If it says "Repository not found", make sure you
  echo          signed in as claudyzhang and the repo exists.
) else (
  echo.
  echo [SUCCESS] Site will go live in 1-2 minutes.
  echo           Open https://www.simonkey.cn
)
echo.
pause
