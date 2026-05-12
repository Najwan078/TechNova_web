@echo off
echo ==========================================
echo   TECHNOVA UNIVERSITY
echo   Student Management System
echo ==========================================
echo.

echo Starting backend server...
cd backend
start "TechNova Backend" python run.py
cd ..

echo Backend URL: http://localhost:5000
echo.

echo Waiting for backend to initialize...
timeout /t 3 /nobreak >nul

echo Starting frontend server...
start "TechNova Frontend" npm run dev

echo Frontend URL: http://localhost:5173
echo.
echo ==========================================
echo   SERVERS ARE RUNNING!
echo ==========================================
echo.
echo Press any key to stop all servers...
pause >nul

echo.
echo Stopping servers...
taskkill /FI "WINDOWTITLE eq TechNova Backend*" /T >nul 2>&1
taskkill /FI "WINDOWTITLE eq TechNova Frontend*" /T >nul 2>&1
echo Servers stopped.
