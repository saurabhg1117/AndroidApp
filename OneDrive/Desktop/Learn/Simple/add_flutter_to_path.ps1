# Script to add Flutter to Windows PATH
$flutterPath = "C:\Users\saura\Downloads\flutter_windows_3.38.6-stable\flutter\bin"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Adding Flutter to PATH" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Flutter path exists
if (-not (Test-Path $flutterPath)) {
    Write-Host "[X] Flutter path not found: $flutterPath" -ForegroundColor Red
    Write-Host "Please verify the path is correct" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "[OK] Flutter path found: $flutterPath" -ForegroundColor Green
Write-Host ""

# Get current PATH
$currentPath = [Environment]::GetEnvironmentVariable("Path", "User")

# Check if already in PATH
if ($currentPath -like "*$flutterPath*") {
    Write-Host "[INFO] Flutter is already in PATH" -ForegroundColor Yellow
} else {
    Write-Host "Adding Flutter to user PATH..." -ForegroundColor Yellow
    
    # Add to user PATH
    $newPath = $currentPath + ";" + $flutterPath
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    
    Write-Host "[OK] Flutter added to PATH!" -ForegroundColor Green
    Write-Host ""
    Write-Host "IMPORTANT: Please close and reopen this terminal" -ForegroundColor Yellow
    Write-Host "for the changes to take effect." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "To verify, close this terminal, open a new one, and run:" -ForegroundColor Cyan
Write-Host "  flutter --version" -ForegroundColor White
Write-Host ""
Write-Host "Then run: .\setup.ps1" -ForegroundColor Cyan
Write-Host ""
Read-Host "Press Enter to exit"

