@echo off
echo ==========================================
echo      Starting Food App on Web (Chrome)
echo ==========================================
echo.
call flutter config --enable-web
echo.
echo [1/2] Getting dependencies...
call flutter pub get
echo.
echo [2/2] Launching Chrome...
call flutter run -d chrome
pause
