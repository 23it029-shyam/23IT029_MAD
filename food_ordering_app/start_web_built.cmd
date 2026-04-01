@echo off
echo ==========================================
echo      Starting Food App (Built Web Version)
echo ==========================================
echo.
echo [1/2] Building Web App (Release)...
call flutter build web --release
if %errorlevel% neq 0 (
    echo Build failed!
    pause
    exit /b %errorlevel%
)

echo.
echo [2/2] Starting Dart Server...
echo Opening app in your default browser...
start http://localhost:8080
dart serve_web.dart
pause
