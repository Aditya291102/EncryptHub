# Compile Cryptography Application
# This script compiles all Java source files

Write-Host "Compiling Cryptography Application..." -ForegroundColor Green
Write-Host ""

# Create build directory if it doesn't exist
if (-not (Test-Path "build\classes")) {
    New-Item -ItemType Directory -Force -Path "build\classes" | Out-Null
    Write-Host "Created build directory" -ForegroundColor Yellow
}

# Compile classes
Write-Host "Compiling encryption/decryption class..." -ForegroundColor Cyan
javac -d build/classes -sourcepath src src/classes/encryptdecryptclass.java
if ($LASTEXITCODE -ne 0) {
    Write-Host "Error compiling encryptdecryptclass.java" -ForegroundColor Red
    exit 1
}

Write-Host "Compiling print class..." -ForegroundColor Cyan
javac -d build/classes -sourcepath src src/classes/print_class.java
if ($LASTEXITCODE -ne 0) {
    Write-Host "Error compiling print_class.java" -ForegroundColor Red
    exit 1
}

Write-Host "Compiling GUI..." -ForegroundColor Cyan
javac -d build/classes -cp build/classes -sourcepath src src/gui/cryptoGUI.java
if ($LASTEXITCODE -ne 0) {
    Write-Host "Error compiling cryptoGUI.java" -ForegroundColor Red
    exit 1
}

# Copy resources
if (Test-Path "src/icon") {
    Write-Host "Copying icon resources..." -ForegroundColor Cyan
    Copy-Item -Recurse -Force src/icon build/classes/
}

Write-Host ""
Write-Host "Compilation successful!" -ForegroundColor Green
Write-Host "Run the application with: .\run.ps1 or .\run.bat" -ForegroundColor Yellow
