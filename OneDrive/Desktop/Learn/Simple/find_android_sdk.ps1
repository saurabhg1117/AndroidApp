# Find Android SDK Location
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Finding Android SDK" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Method 1: Checking common locations..." -ForegroundColor Yellow
$commonPaths = @(
    "$env:LOCALAPPDATA\Android\Sdk",
    "$env:USERPROFILE\AppData\Local\Android\Sdk",
    "C:\Android\Sdk",
    "$env:ProgramFiles\Android\Sdk"
)

$found = $false
foreach ($path in $commonPaths) {
    if (Test-Path $path) {
        if (Test-Path "$path\platform-tools\adb.exe") {
            Write-Host "[OK] Found SDK at: $path" -ForegroundColor Green
            Write-Host ""
            Write-Host "To configure Flutter, run:" -ForegroundColor Cyan
            Write-Host "  flutter config --android-sdk `"$path`"" -ForegroundColor White
            $found = $true
            break
        }
    }
}

if (-not $found) {
    Write-Host "[X] SDK not found in common locations" -ForegroundColor Red
    Write-Host ""
    Write-Host "Method 2: Please find SDK manually:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Open Android Studio" -ForegroundColor White
    Write-Host "2. Go to: File → Settings → Appearance & Behavior → System Settings → Android SDK" -ForegroundColor White
    Write-Host "3. Copy the 'Android SDK Location' path" -ForegroundColor White
    Write-Host "4. Run: flutter config --android-sdk YOUR_PATH" -ForegroundColor White
    Write-Host ""
    Write-Host "Or complete Android Studio setup first:" -ForegroundColor Yellow
    Write-Host "- Open Android Studio" -ForegroundColor White
    Write-Host "- Complete the setup wizard" -ForegroundColor White
    Write-Host "- Wait for SDK download to complete" -ForegroundColor White
    Write-Host "- Then run this script again" -ForegroundColor White
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan

