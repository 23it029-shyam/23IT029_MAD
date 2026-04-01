@echo off
echo ==========================================
echo      Starting Food Ordering App
echo ==========================================
echo.

echo [1/3] checking environment...
call flutter doctor
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Flutter environment has issues. Please fix them above.
    pause
    exit /b %errorlevel%
)

echo.
echo [2/3] Getting dependencies...
call flutter pub get

echo.
echo [3/3] Launching App...
echo.
echo Please select a device if prompted (e.g. Chrome or Windows).
echo If the app crashes, ensure you have a valid device connected.
echo.
call flutter run

echo.
echo App closed.
pause
