@echo off
rem ============================================================
rem  iQOO Neo5S temporary-root deploy launcher (Windows cmd)
rem  Finds Git Bash, rejects WSL bash, hands over to activate.sh
rem
rem  Usage:  activate.cmd [--retry=1] [--fresh] [--no-probe] [-h]
rem  Env:    NEO5S_BASH=C:\path\to\bin\bash.exe
rem ============================================================
setlocal EnableExtensions
chcp 65001 >nul 2>&1

set "HERE=%~dp0"
set "BASH="

if defined NEO5S_BASH if exist "%NEO5S_BASH%" set "BASH=%NEO5S_BASH%"
if defined BASH goto :havebash

rem --- bash on PATH (skips the WSL stub in System32) ---
for /f "delims=" %%i in ('where bash 2^>nul') do call :try_bash "%%i"
if defined BASH goto :havebash

rem --- common Git for Windows locations ---
call :try_bash "%ProgramFiles%\Git\bin\bash.exe"
call :try_bash "%ProgramFiles(x86)%\Git\bin\bash.exe"
call :try_bash "%LOCALAPPDATA%\Programs\Git\bin\bash.exe"
call :try_bash "%USERPROFILE%\scoop\apps\git\current\bin\bash.exe"
if defined BASH goto :havebash

rem --- versioned toolbox: D:\DevEnv\Toolchains\Git\<ver>\bin\bash.exe ---
for /d %%d in ("D:\DevEnv\Toolchains\Git\*") do call :try_bash "%%d\bin\bash.exe"
if defined BASH goto :havebash

rem --- derive from git.exe: <root>\cmd\git.exe -> <root>\bin\bash.exe ---
for /f "delims=" %%i in ('where git 2^>nul') do call :from_git "%%i"
if defined BASH goto :havebash
goto :nobash

:try_bash
if defined BASH goto :eof
if not exist "%~1" goto :eof
echo "%~1" | findstr /i /c:"\System32\bash.exe" >nul
if not errorlevel 1 goto :eof
set "BASH=%~1"
goto :eof

:from_git
if defined BASH goto :eof
for %%p in ("%~dp1..") do if exist "%%~fp\bin\bash.exe" set "BASH=%%~fp\bin\bash.exe"
goto :eof

:havebash
set "MSYS_NO_PATHCONV=1"
rem 交给 bash 的路径必须用正斜杠：MSYS bash 不会把 D:\... 反斜杠路径当文件
set "HEREU=%HERE:\=/%"
set "ASSET_DIR=%HEREU%assets"
"%BASH%" -c "uname -r 2>/dev/null | grep -qi microsoft"
if errorlevel 1 goto :goodbash
echo [ERROR] found a WSL bash, not Git Bash: "%BASH%"
echo         This package needs MSYS/Git Bash so that adb and /d/ paths behave.
goto :nobash

:goodbash
echo [launcher] bash = "%BASH%"
echo [launcher] running "%HEREU%activate.sh" %*
echo.
"%BASH%" "%HEREU%activate.sh" %*
set "RC=%ERRORLEVEL%"
if "%RC%"=="0" goto :done
echo.
echo [launcher] exit code %RC%
echo [launcher] full logs under "deploy\.work\run_*\"
pause

:done
endlocal & exit /b %RC%

:nobash
echo.
echo [ERROR] Git Bash (bash.exe) not found on this machine.
echo.
echo   This package is driven by bash scripts, so it needs Git for Windows.
echo     winget install --id Git.Git -e --source winget
echo     scoop install git
echo   Or point at an existing one:
echo     set NEO5S_BASH=C:\Program Files\Git\bin\bash.exe
echo     activate.cmd
echo.
echo   You can also run activate.ps1 from PowerShell 7.
echo.
pause
endlocal & exit /b 2

