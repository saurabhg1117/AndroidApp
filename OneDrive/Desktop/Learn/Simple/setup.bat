@echo off
echo ========================================
echo Gold Jewellery Calculator - Setup Check
echo ========================================
echo.

echo Checking Flutter installation...
flutter --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [X] Flutter is NOT installed
    echo.
    echo Please install Flutter:
    echo 1. Download from: https://docs.flutter.dev/get-started/install/windows
    echo 2. Extract to C:\src\flutter (or similar)
    echo 3. Add Flutter\bin to your PATH
    echo 4. Restart terminal and run this script again
    echo.
    pause
    exit /b 1
)

echo [OK] Flutter is installed!
echo.

echo Running Flutter Doctor...
flutter doctor

echo.
echo Installing dependencies...
flutter pub get

if %errorlevel% equ 0 (
    echo.
    echo [OK] Dependencies installed successfully!
    echo.
    echo You can now run the app:
    echo   flutter run -d chrome    (for web)
    echo   flutter run -d android   (for Android)
    echo   flutter run -d windows   (for Windows)
) else (
    echo.
    echo [X] Failed to install dependencies
    echo Check the error messages above
)

echo.
echo ========================================
pause

