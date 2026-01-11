@echo off
echo ========================================
echo Building Web App
echo ========================================
echo.

REM Check if Flutter is available
flutter --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [X] Flutter not found in PATH
    echo Using full path...
    set FLUTTER_PATH=C:\Users\saura\Downloads\flutter_windows_3.38.6-stable\flutter\bin\flutter.bat
) else (
    set FLUTTER_PATH=flutter
)

echo Building web version...
echo.

%FLUTTER_PATH% build web --release

if %errorlevel% equ 0 (
    echo.
    echo [OK] Build successful!
    echo.
    echo Your web app is located at:
    echo   build\web\
    echo.
    echo To deploy:
    echo 1. Upload build\web\ folder to any web server
    echo 2. Or use: flutter build web --base-href "/your-path/"
    echo 3. See DEPLOYMENT.md for hosting options
    echo.
) else (
    echo.
    echo [X] Build failed. Check errors above.
    echo.
)

pause

