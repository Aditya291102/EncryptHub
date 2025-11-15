@echo off
REM Compile Cryptography Application
REM This script compiles all Java source files

echo Compiling Cryptography Application...
echo.

REM Create build directory if it doesn't exist
if not exist "build\classes" (
    mkdir "build\classes"
    echo Created build directory
)

REM Compile classes
echo Compiling encryption/decryption class...
javac -d build/classes -sourcepath src src/classes/encryptdecryptclass.java
if errorlevel 1 (
    echo Error compiling encryptdecryptclass.java
    pause
    exit /b 1
)

echo Compiling print class...
javac -d build/classes -sourcepath src src/classes/print_class.java
if errorlevel 1 (
    echo Error compiling print_class.java
    pause
    exit /b 1
)

echo Compiling GUI...
javac -d build/classes -cp build/classes -sourcepath src src/gui/cryptoGUI.java
if errorlevel 1 (
    echo Error compiling cryptoGUI.java
    pause
    exit /b 1
)

REM Copy resources
if exist "src\icon" (
    echo Copying icon resources...
    xcopy /E /I /Y "src\icon" "build\classes\icon" >nul
)

echo.
echo Compilation successful!
echo Run the application with: run.bat or run.ps1
pause
