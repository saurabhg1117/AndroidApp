# Flutter Setup Check Script
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Gold Jewellery Calculator - Setup Check" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Checking Flutter installation..." -ForegroundColor Yellow
$flutterCheck = Get-Command flutter -ErrorAction SilentlyContinue

if ($null -eq $flutterCheck) {
    Write-Host "[X] Flutter is NOT installed" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Flutter:" -ForegroundColor Yellow
    Write-Host "1. Download from: https://docs.flutter.dev/get-started/install/windows"
    Write-Host "2. Extract to C:\src\flutter"
    Write-Host "3. Add Flutter\bin to your PATH"
    Write-Host "4. Restart terminal and run this script again"
    Write-Host ""
    Write-Host "For detailed instructions, see SETUP.md" -ForegroundColor Cyan
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "[OK] Flutter is installed!" -ForegroundColor Green
flutter --version | Select-Object -First 1

Write-Host ""
Write-Host "Running Flutter Doctor..." -ForegroundColor Yellow
flutter doctor

Write-Host ""
Write-Host "Installing dependencies..." -ForegroundColor Yellow
flutter pub get

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "[OK] Dependencies installed successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "You can now run the app:" -ForegroundColor Cyan
    Write-Host "  flutter run -d chrome"
    Write-Host "  flutter run -d android"
    Write-Host "  flutter run -d windows"
    Write-Host ""
    Write-Host "Or use: .\run.ps1" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "[X] Failed to install dependencies" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Read-Host "Press Enter to exit"

