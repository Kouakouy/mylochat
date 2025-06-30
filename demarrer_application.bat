@echo off
echo ========================================
echo    DEMARRAGE DE L'APPLICATION CHAT
echo ========================================
echo.

echo [1/3] Verification des prealables...
node --version >nul 2>&1
if errorlevel 1 (
    echo ERREUR: Node.js n'est pas installe!
    echo Veuillez installer Node.js depuis https://nodejs.org/
    pause
    exit /b 1
)
echo ✓ Node.js est installe

echo.
echo [2/3] Demarrage du serveur backend...
echo Le serveur backend va demarrer sur le port 3306
echo.
cd project\backend
start "Backend Chat Room" cmd /k "npm run dev"

echo.
echo [3/3] Demarrage de l'application frontend...
echo L'application va s'ouvrir sur http://localhost:5173
echo.
timeout /t 3 /nobreak >nul
cd ..\frontend
start "Frontend Chat Room" cmd /k "npm run dev"

echo.
echo ========================================
echo    APPLICATION DEMARREE AVEC SUCCES!
echo ========================================
echo.
echo Backend: http://localhost:3306
echo Frontend: http://localhost:5173
echo.
echo Appuyez sur une touche pour fermer cette fenetre...
pause >nul 