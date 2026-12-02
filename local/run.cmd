@echo off
rem Local-only launcher for THIS machine. Not shipped in the Release package.
setlocal EnableExtensions
chcp 65001 >nul 2>&1

set "HERE=%~dp0"
set "ROOT=%HERE%.."
set "NEO5S=%ROOT%\deploy\ne5s.py"

set "PY=%ROOT%\deploy\runtime\python\python.exe"
if not exist "%PY%" set "PY=python"

if "%ADB%"=="" set "ADB=D:\Data\SDK\Android\platform-tools\adb.exe"
if not exist "%ADB%" set "ADB=%ROOT%\deploy\runtime\platform-tools\adb.exe"
if "%SERIAL%"=="" set "SERIAL=34493389160027Q"
if "%ASSET_DIR%"=="" set "ASSET_DIR=%ROOT%\ne5s-app\assets"

set "CMD=%~1"
if "%CMD%"=="" set "CMD=run"
if /I "%CMD%"=="-h" goto :usage
if /I "%CMD%"=="--help" goto :usage
if /I "%CMD%"=="help" goto :usage

shift
set "PASSTHRU="
:collect
if "%~1"=="" goto :dispatch
set "PASSTHRU=%PASSTHRU% %1"
shift
goto :collect

:dispatch
echo [local] root=%ROOT%
echo [local] adb=%ADB%
echo [local] serial=%SERIAL%
echo [local] cmd=%CMD%%PASSTHRU%
echo.
if /I "%CMD%"=="status"  goto :status
if /I "%CMD%"=="run"     goto :run
if /I "%CMD%"=="clean"   goto :clean
if /I "%CMD%"=="recover" goto :recover
if /I "%CMD%"=="fresh"   goto :fresh
echo [FATAL] unknown subcommand: %CMD%
goto :usage

:status
"%PY%" "%NEO5S%" probe
goto :done

:run
"%PY%" "%NEO5S%" all%PASSTHRU%
goto :done

:clean
"%PY%" "%NEO5S%" reset%PASSTHRU%
goto :done

:recover
"%PY%" "%NEO5S%" recover%PASSTHRU%
goto :done

:fresh
"%PY%" "%NEO5S%" reset
if errorlevel 1 goto :fail
"%PY%" "%NEO5S%" all%PASSTHRU%
goto :done

:usage
echo local\run.cmd -- local only, not distributed
echo.
echo   status   probe only (read-only)
echo   run      full pipeline: probe, gate, managers, push, stage A, stage B
echo   fresh    clean /data/adb + uninstall 4 apps + reboot, then run
echo   clean    clean only (no exploit)
echo   recover  rebuild Vector injection without re-shooting
echo.
echo extra args pass through, e.g.  local\run.cmd run --retry=1
goto :done

:fail
echo.
echo [FATAL] command failed.
goto :done

:done
if "%NEO5S_PAUSE%"=="1" pause
endlocal
