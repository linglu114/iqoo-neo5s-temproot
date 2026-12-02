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
call :adb_hint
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

:adb_hint
rem 手机上还没点「允许 USB 调试」时给一句明确提示（脚本会继续等）
"%ADB%" devices 2>nul | findstr /i /c:"unauthorized" >nul
if errorlevel 1 goto :eof
echo [提示] 手机还没授予 adb 权限：请在手机上勾选「一律允许使用这台计算机进行调试」
echo        再点「允许」。脚本会继续等，授权后自动往下跑。
echo.
goto :eof

:done
rem keep the window open (set NEO5S_NO_PAUSE=1 to skip)
if /I "%NEO5S_NO_PAUSE%"=="1" (
  echo [pause] 已跳过等待（环境变量 NEO5S_NO_PAUSE=1）
  goto :end
)
echo.
echo ============================================================
echo  请按任意键退出（关窗后日志仍在 deploy 下的 .work 目录里）
echo ============================================================
pause
:end
endlocal
exit /b 0