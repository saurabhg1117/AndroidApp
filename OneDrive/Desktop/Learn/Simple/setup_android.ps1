# Android Setup Verification Script
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Android Build Setup Check" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check Flutter
$flutterCheck = Get-Command flutter -ErrorAction SilentlyContinue
if ($null -eq $flutterCheck) {
    $FLUTTER_PATH = "C:\Users\saura\Downloads\flutter_windows_3.38.6-stable\flutter\bin\flutter.bat"
} else {
    $FLUTTER_PATH = "flutter"
}

Write-Host "Checking Android setup..." -ForegroundColor Yellow
& $FLUTTER_PATH doctor | Select-String -Pattern "Android"

Write-Host ""
$androidSdk = $env:ANDROID_HOME
if ($androidSdk) {
    Write-Host "[OK] ANDROID_HOME is set: $androidSdk" -ForegroundColor Green
} else {
    Write-Host "[X] ANDROID_HOME is not set" -ForegroundColor Red
}

Write-Host ""
Write-Host "Current Status:" -ForegroundColor Cyan
& $FLUTTER_PATH doctor

Write-Host ""
Write-Host "To install Android SDK:" -ForegroundColor Yellow
Write-Host "1. Download Android Studio: https://developer.android.com/studio" -ForegroundColor White
Write-Host "2. Install Android Studio (includes SDK)" -ForegroundColor White
Write-Host "3. Run: flutter doctor --android-licenses" -ForegroundColor White
Write-Host "4. Then run: .\build_android.bat" -ForegroundColor White
Write-Host ""
Write-Host "See ANDROID_BUILD_SETUP.md for detailed instructions" -ForegroundColor Cyan

