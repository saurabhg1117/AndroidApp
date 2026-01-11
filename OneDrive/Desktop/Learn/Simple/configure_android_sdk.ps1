# Android SDK Configuration Script
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Android SDK Configuration" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Common Android SDK locations
$possiblePaths = @(
    "$env:LOCALAPPDATA\Android\Sdk",
    "$env:USERPROFILE\AppData\Local\Android\Sdk",
    "$env:ProgramFiles\Android\Sdk",
    "$env:ProgramFiles(x86)\Android\Sdk",
    "C:\Android\Sdk",
    "C:\Users\$env:USERNAME\AppData\Local\Android\Sdk"
)

Write-Host "Searching for Android SDK..." -ForegroundColor Yellow
$foundSdk = $null

foreach ($path in $possiblePaths) {
    if (Test-Path $path) {
        if (Test-Path "$path\platform-tools") {
            $foundSdk = $path
            Write-Host "[OK] Found Android SDK at: $path" -ForegroundColor Green
            break
        }
    }
}

if ($null -eq $foundSdk) {
    Write-Host "[X] Android SDK not found in common locations" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please do one of the following:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Option 1: Complete Android Studio Setup" -ForegroundColor Cyan
    Write-Host "1. Open Android Studio" -ForegroundColor White
    Write-Host "2. Complete the setup wizard (if first time)" -ForegroundColor White
    Write-Host "3. Go to: File → Settings → Appearance & Behavior → System Settings → Android SDK" -ForegroundColor White
    Write-Host "4. Note the 'Android SDK Location' path" -ForegroundColor White
    Write-Host "5. Run this script again with the path" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 2: Manual Configuration" -ForegroundColor Cyan
    Write-Host "If you know the SDK path, run:" -ForegroundColor White
    Write-Host "  flutter config --android-sdk YOUR_SDK_PATH" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Option 3: Let Flutter Auto-detect" -ForegroundColor Cyan
    Write-Host "1. Open Android Studio at least once" -ForegroundColor White
    Write-Host "2. Complete initial setup" -ForegroundColor White
    Write-Host "3. Restart terminal" -ForegroundColor White
    Write-Host "4. Run: flutter doctor" -ForegroundColor White
    exit 1
}

# Set ANDROID_HOME environment variable
Write-Host ""
Write-Host "Setting ANDROID_HOME environment variable..." -ForegroundColor Yellow
[Environment]::SetEnvironmentVariable("ANDROID_HOME", $foundSdk, "User")
Write-Host "[OK] ANDROID_HOME set to: $foundSdk" -ForegroundColor Green

# Configure Flutter to use this SDK
Write-Host ""
Write-Host "Configuring Flutter..." -ForegroundColor Yellow
& "C:\Users\saura\Downloads\flutter_windows_3.38.6-stable\flutter\bin\flutter.bat" config --android-sdk $foundSdk

Write-Host ""
Write-Host "Verifying configuration..." -ForegroundColor Yellow
& "C:\Users\saura\Downloads\flutter_windows_3.38.6-stable\flutter\bin\flutter.bat" doctor | Select-String -Pattern "Android"

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Restart terminal" -ForegroundColor White
Write-Host "2. Run: flutter doctor --android-licenses" -ForegroundColor White
Write-Host "3. Run: .\build_android.bat" -ForegroundColor White

