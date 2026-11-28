@echo off
REM Build the console app from source. Output: academic_system.exe in the repo root.
cd /d "%~dp0.."
g++ -std=c++17 -Iinclude src\*.cpp -o academic_system.exe
if errorlevel 1 (
  echo Build failed.
  exit /b 1
)
echo Built academic_system.exe
