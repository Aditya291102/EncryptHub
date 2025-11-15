@echo off
REM Run Cryptography Application
REM This script runs the compiled Java application

echo Starting Cryptography Application...
echo.

REM Check if build exists
if not exist "build\classes\gui\cryptoGUI.class" (
    echo Error: Application not compiled. Please run compile.bat first.
    pause
    exit /b 1
)

REM Run the application
java -cp build/classes gui.cryptoGUI
pause
