@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo === Envoi de LeGym Steve vers GitHub (LeGym24hres/legym-app) ===
where git >nul 2>nul
if errorlevel 1 (
  echo Git n'est pas installe. Installez-le depuis https://git-scm.com puis relancez ce fichier.
  pause
  exit /b 1
)
if not exist ".git" git init
git branch -M main
git add .
git -c user.name="LeGym24hres" -c user.email="LeGym24hres@users.noreply.github.com" commit -m "LeGym Steve"
git remote remove origin >nul 2>nul
git remote add origin https://github.com/LeGym24hres/legym-app.git
echo.
echo Une fenetre GitHub peut s'ouvrir: connectez-vous avec le compte de Steve (LeGym24hres).
git push -u origin main
echo.
echo Termine. Si vous voyez des erreurs ci-dessus, envoyez-moi une capture.
pause
