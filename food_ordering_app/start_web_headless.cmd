@echo off
echo ==========================================
echo      Starting Food App (Headless Web Server)
echo ==========================================
echo.
call flutter config --enable-web
echo.
echo [1/2] Getting dependencies...
call flutter pub get
echo.
echo [2/2] Launching Web Server...
echo Ricevied URL will be printed below.
call flutter run -d web-server --web-port=8080 --web-hostname=0.0.0.0
pause
