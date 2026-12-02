@echo off
rem ===========================================================================
rem  iQOO Neo5S temporary-root one-click launcher (Windows)
rem  Two layouts are supported:
rem    package : <root>\activate.cmd + <root>\activate.py + <root>\runtime\python
rem    repo    : <repo>\deploy\activate.cmd + <repo>\activate.py + <repo>\deploy\runtime\python
rem  Uses the bundled Python when present, else py/python from PATH. No Git Bash.
rem ===========================================================================
setlocal EnableExtensions
chcp 65001 >nul
set "HERE=%~dp0"
set "ROOT=%HERE%"
if not exist "%ROOT%activate.py" if exist "%HERE%..\activate.py" set "ROOT=%HERE%..\"
if not exist "%ROOT%activate.py" goto :nopkg

rem runtime dir: next to this script (repo layout) or next to activate.py (package)
set "RT="
if exist "%HERE%runtime\python\python.exe" set "RT=%HERE%runtime"
if not defined RT if exist "%ROOT%runtime\python\python.exe" set "RT=%ROOT%runtime"

set "PY="
if defined RT set "PY=%RT%\python\python.exe"
if not defined PY if defined NEO5S_PYTHON if exist "%NEO5S_PYTHON%" set "PY=%NEO5S_PYTHON%"
if not defined PY (
  for %%C in (py python) do (
    if not defined PY (
      where %%C >nul 2>&1 && %%C -c "import sys" >nul 2>&1 && set "PY=%%C"
    )
  )
)
if not defined PY goto :nopython

if defined RT if exist "%RT%\platform-tools\adb.exe" set "PATH=%RT%\platform-tools;%PATH%"

echo [%DATE% %TIME%] package root: %ROOT%
echo [%DATE% %TIME%] python: %PY%
"%PY%" "%ROOT%activate.py" %*
set "RC=%ERRORLEVEL%"
echo.
if not "%RC%"=="0" echo [FAIL] exit code %RC%
call :wait_exit
exit /b %RC%



:wait_exit
rem 停住再关窗口，否则日志一闪而过。自动化请先 set NEO5S_NO_PAUSE=1
if /I "%NEO5S_NO_PAUSE%"=="1" (
  echo [pause] 已跳过等待（环境变量 NEO5S_NO_PAUSE=1）
  goto :eof
)
echo.
echo ============================================================
echo  请按任意键退出（关窗后日志仍在 deploy 下的 .work 目录里）
echo ============================================================
pause
goto :eof
:nopkg
echo [ERROR] activate.py not found next to activate.cmd (or one level up).
echo         Run activate.cmd from the extracted package root.
call :wait_exit
exit /b 1

:nopython
echo.
echo [ERROR] No Python 3 found.
echo.
echo   This package ships its own Python at runtime\python\python.exe.
echo   If that folder is missing the archive was extracted incompletely -
echo   re-extract the whole zip (7-Zip: right click -^> Extract to ...).
echo   Or install Python 3: winget install --id Python.Python.3.12 -e
echo   Or point at an existing one: set NEO5S_PYTHON=D:\Python312\python.exe
echo.
call :wait_exit
exit /b 1
