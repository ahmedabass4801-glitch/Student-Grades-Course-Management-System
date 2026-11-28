@echo off
REM Build if needed, then run from the repo root so the data\ paths resolve.
cd /d "%~dp0.."
if not exist academic_system.exe (
  g++ -std=c++17 -Iinclude src\*.cpp -o academic_system.exe
  if errorlevel 1 (
    echo Build failed. Install MinGW-w64 and make sure g++ is on PATH.
    pause
    exit /b 1
  )
)
if not exist data\database.txt (
  copy data\sample\sample_database.txt data\database.txt >nul
  echo No data\database.txt found, started from data\sample\sample_database.txt
)
academic_system.exe
