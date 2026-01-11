# Quick Run Script for Gold Jewellery Calculator
param(
    [string]$Platform = "chrome"
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Gold Jewellery Calculator" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Flutter is installed
$flutterCheck = Get-Command flutter -ErrorAction SilentlyContinue
if ($null -eq $flutterCheck) {
    Write-Host "✗ Flutter is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please run setup.ps1 first" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if dependencies are installed
if (-not (Test-Path "pubspec.lock")) {
    Write-Host "Installing dependencies..." -ForegroundColor Yellow
    flutter pub get
    Write-Host ""
}

Write-Host "Running app on $Platform..." -ForegroundColor Green
Write-Host ""

# Run the app
flutter run -d $Platform
