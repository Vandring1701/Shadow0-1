@echo off
title Shadow 0-1 - Status Monitor
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0monitor.ps1"
pause