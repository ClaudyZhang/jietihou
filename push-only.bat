@echo off
cd /d "%~dp0"
echo ==========================================
echo  Jietihou SEO - final push (no cloning)
echo ==========================================
echo.
echo Repo is already prepared locally:
echo   1346 new files, commit 0c281e1
echo   Domain: www.simonkey.cn
echo.
echo Clearing previous GitHub credential...
(
  echo protocol=https
  echo host=github.com
  echo.
) | git credential-manager erase >nul 2>&1
ipconfig /flushdns >nul 2>&1

echo Pushing to https://github.com/ClaudyZhang/jietihou.git ...
git push origin main
if errorlevel 1 (
  echo.
  echo First attempt failed. Flushing DNS and retrying once...
  ipconfig /flushdns >nul 2>&1
  git push origin main
)
if errorlevel 1 goto :fail

echo.
echo [SUCCESS] Full site pushed to jietihou repo.
echo           Verify in 1-2 minutes:
echo           https://www.simonkey.cn/k/
echo           https://www.simonkey.cn/k/sh/sh_n10/concept.html
echo.
pause
exit /b 0

:fail
echo.
echo [FAILED] Please send me a screenshot of the red error above.
echo.
pause
exit /b 1
