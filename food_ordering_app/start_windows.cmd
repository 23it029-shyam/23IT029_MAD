@echo off
echo ==========================================
echo      Starting Food App on Windows
echo ==========================================
echo.
call flutter config --enable-windows-desktop
echo.
echo [1/2] Getting dependencies...
call flutter pub get
echo.
echo [2/2] Launching Windows App...
call flutter run -d windows
pause
