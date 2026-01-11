@echo off
echo ========================================
echo Building Android App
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

echo Choose build type:
echo 1. APK (for direct installation)
echo 2. App Bundle (for Google Play Store)
echo.
set /p choice="Enter choice (1 or 2): "

if "%choice%"=="1" (
    echo.
    echo Building APK...
    %FLUTTER_PATH% build apk --release
    if %errorlevel% equ 0 (
        echo.
        echo [OK] APK built successfully!
        echo Location: build\app\outputs\flutter-apk\app-release.apk
        echo.
        echo To install on Android device:
        echo 1. Transfer APK to device
        echo 2. Enable "Install from unknown sources"
        echo 3. Tap APK to install
    )
) else if "%choice%"=="2" (
    echo.
    echo Building App Bundle...
    %FLUTTER_PATH% build appbundle --release
    if %errorlevel% equ 0 (
        echo.
        echo [OK] App Bundle built successfully!
        echo Location: build\app\outputs\bundle\release\app-release.aab
        echo.
        echo Upload to Google Play Console to publish
    )
) else (
    echo Invalid choice
)

pause

