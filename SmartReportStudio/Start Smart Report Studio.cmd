@echo off
rem Double-click to start. Options are passed on, for example: -Port 8090 -NoBrowser
title Smart Report Studio
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\start.ps1" %*
if errorlevel 1 (
  echo.
  echo Smart Report Studio could not run. The reason is shown above.
  pause
)
