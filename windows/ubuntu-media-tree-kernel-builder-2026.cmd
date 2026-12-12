@echo off
rem Lanzador Windows para Ubuntu + LinuxTV.org media tree custom kernel builder (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0ubuntu-media-tree-kernel-builder-2026.ps1" %*
exit /b %ERRORLEVEL%
