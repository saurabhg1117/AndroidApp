@echo off
echo ========================================
echo Building Windows Desktop App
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

echo Building release version for Windows...
echo This may take several minutes on first build...
echo.

%FLUTTER_PATH% build windows --release

if %errorlevel% equ 0 (
    echo.
    echo [OK] Build successful!
    echo.
    echo Your Windows app is located at:
    echo   build\windows\x64\runner\Release\simple_app.exe
    echo.
    echo To distribute:
    echo 1. Copy the entire Release folder
    echo 2. Or create an installer (see DEPLOYMENT.md)
    echo.
) else (
    echo.
    echo [X] Build failed. Check errors above.
    echo.
)

pause

