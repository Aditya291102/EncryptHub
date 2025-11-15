# Run Cryptography Application
# This script runs the compiled Java application

Write-Host "Starting Cryptography Application..." -ForegroundColor Green
Write-Host ""

# Check if build exists
if (-not (Test-Path "build\classes\gui\cryptoGUI.class")) {
    Write-Host "Error: Application not compiled. Please run compile.ps1 first." -ForegroundColor Red
    exit 1
}

# Run the application
java -cp build/classes gui.cryptoGUI
