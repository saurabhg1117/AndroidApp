# Build script for all platforms
param(
    [switch]$Windows,
    [switch]$Web,
    [switch]$Android,
    [switch]$All
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Gold Jewellery Calculator - Build Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check Flutter
$flutterCheck = Get-Command flutter -ErrorAction SilentlyContinue
if ($null -eq $flutterCheck) {
    $FLUTTER_PATH = "C:\Users\saura\Downloads\flutter_windows_3.38.6-stable\flutter\bin\flutter.bat"
    Write-Host "Using Flutter from: $FLUTTER_PATH" -ForegroundColor Yellow
} else {
    $FLUTTER_PATH = "flutter"
}

if ($All -or (-not $Windows -and -not $Web -and -not $Android)) {
    Write-Host "Building for all platforms..." -ForegroundColor Green
    $Windows = $true
    $Web = $true
    $Android = $true
}

# Build Windows
if ($Windows) {
    Write-Host ""
    Write-Host "Building Windows Desktop App..." -ForegroundColor Yellow
    & $FLUTTER_PATH build windows --release
    if ($LASTEXITCODE -eq 0) {
        Write-Host "[OK] Windows build complete!" -ForegroundColor Green
        Write-Host "Location: build\windows\x64\runner\Release\simple_app.exe" -ForegroundColor Cyan
    } else {
        Write-Host "[X] Windows build failed" -ForegroundColor Red
    }
}

# Build Web
if ($Web) {
    Write-Host ""
    Write-Host "Building Web App..." -ForegroundColor Yellow
    & $FLUTTER_PATH build web --release
    if ($LASTEXITCODE -eq 0) {
        Write-Host "[OK] Web build complete!" -ForegroundColor Green
        Write-Host "Location: build\web\" -ForegroundColor Cyan
    } else {
        Write-Host "[X] Web build failed" -ForegroundColor Red
    }
}

# Build Android
if ($Android) {
    Write-Host ""
    Write-Host "Building Android APK..." -ForegroundColor Yellow
    & $FLUTTER_PATH build apk --release
    if ($LASTEXITCODE -eq 0) {
        Write-Host "[OK] Android build complete!" -ForegroundColor Green
        Write-Host "Location: build\app\outputs\flutter-apk\app-release.apk" -ForegroundColor Cyan
    } else {
        Write-Host "[X] Android build failed" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Build process complete!" -ForegroundColor Green
Write-Host ""
Write-Host "See DEPLOYMENT.md for distribution instructions" -ForegroundColor Cyan

