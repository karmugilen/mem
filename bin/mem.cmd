@echo off
REM Portable Windows launcher when running from a clone (setup.ps1 also writes a PATH shim).
set "SCRIPT_DIR=%~dp0"
if defined MEM_HOME goto run
set "MEM_HOME=%USERPROFILE%\mem"
:run
where py >nul 2>nul && (
  py -3 "%SCRIPT_DIR%mem" %*
  exit /b %ERRORLEVEL%
)
where python >nul 2>nul && (
  python "%SCRIPT_DIR%mem" %*
  exit /b %ERRORLEVEL%
)
where python3 >nul 2>nul && (
  python3 "%SCRIPT_DIR%mem" %*
  exit /b %ERRORLEVEL%
)
echo mem: Python 3 not found. Install from https://www.python.org/downloads/ >&2
exit /b 1
