@echo off
echo ========================================
echo Gold Jewellery Calculator
echo ========================================
echo.

REM Check if Flutter is installed
flutter --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [X] Flutter is not installed or not in PATH
    echo Please run setup.bat first
    pause
    exit /b 1
)

REM Check if dependencies are installed
if not exist "pubspec.lock" (
    echo Installing dependencies...
    flutter pub get
)

echo Running app on Chrome...
echo.

REM Run the app
flutter run -d chrome

pause

