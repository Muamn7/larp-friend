@echo off
rem larp 1.2.2 + fixes (freeze fix, faster copies). Run configure.cmd once first.
tasklist /fi "imagename eq larp.exe" | find /i "larp.exe" >nul && (echo The game is already running. & pause & exit /b 1)
if not exist "%~dp0game-dir.txt" (echo First run configure.cmd and choose the game folder. & pause & exit /b 1)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0bin\launch-fast.ps1" -SeriesS %*
pause
