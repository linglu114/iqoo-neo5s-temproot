# activate.ps1 - iQOO Neo5S temporary-root one-click launcher (PowerShell)
# Uses the bundled Python (runtime\python) when present, else py/python from PATH.
# No Git Bash required. This file must stay UTF-8 with BOM.
$ErrorActionPreference = "Continue"
try { chcp.com 65001 > $null } catch { }
try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch { }

$NoPause = ($env:NEO5S_NO_PAUSE -eq "1")
function Wait-Exit {
    # 停住窗口，日志才看得见；自动化请先 $env:NEO5S_NO_PAUSE="1"
    if ($NoPause) {
        Write-Host "[pause] 已跳过等待（环境变量 NEO5S_NO_PAUSE=1）"
        return
    }
    Write-Host ""
    Write-Host "============================================================"
    Write-Host " 请按任意键退出（关窗后日志仍在 deploy 下的 .work 目录里）"
    Write-Host "============================================================"
    try {
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    } catch {
        Read-Host "按回车退出" | Out-Null
    }
}


$HERE = Split-Path -Parent $MyInvocation.MyCommand.Path
$ROOT = $HERE
if (-not (Test-Path (Join-Path $ROOT "activate.py"))) {
    $UP = Split-Path -Parent $HERE
    if (Test-Path (Join-Path $UP "activate.py")) { $ROOT = $UP }
}
if (-not (Test-Path (Join-Path $ROOT "activate.py"))) {
    Write-Host "[ERROR] activate.py not found next to activate.ps1 (or one level up)." -ForegroundColor Red
    Write-Host "        Run this script from the extracted package root."
    Wait-Exit
    exit 1
}

$RT = $null
foreach ($cand in @((Join-Path $HERE "runtime"), (Join-Path $ROOT "runtime"))) {
    if (Test-Path (Join-Path $cand "python\python.exe")) { $RT = $cand; break }
}

$PY = $null
if ($RT) { $PY = Join-Path $RT "python\python.exe" }
if (-not $PY -and $env:NEO5S_PYTHON -and (Test-Path $env:NEO5S_PYTHON)) { $PY = $env:NEO5S_PYTHON }
if (-not $PY) {
    foreach ($name in @("py", "python")) {
        $cmd = Get-Command $name -ErrorAction SilentlyContinue
        if ($cmd) { $PY = $cmd.Source; break }
    }
}
if (-not $PY) {
    Write-Host ""
    Write-Host "[ERROR] No Python 3 found." -ForegroundColor Red
    Write-Host "  This package ships its own Python at runtime\python\python.exe."
    Write-Host "  If that folder is missing, the archive was extracted incompletely -"
    Write-Host "  re-extract the whole zip with 7-Zip (Extract to ...)."
    Write-Host ""
    Wait-Exit
    exit 1
}

if ($RT) {
    $adbDir = Join-Path $RT "platform-tools"
    if (Test-Path (Join-Path $adbDir "adb.exe")) { $env:PATH = $adbDir + ";" + $env:PATH }
}

Write-Host ("[{0}] package root: {1}" -f (Get-Date -Format "HH:mm:ss"), $ROOT)
Write-Host ("[{0}] python: {1}" -f (Get-Date -Format "HH:mm:ss"), $PY)

$Rest = @($args)
& $PY (Join-Path $ROOT "activate.py") @Rest
$rc = $LASTEXITCODE
Write-Host ""
if ($rc -ne 0) {
    Write-Host ("[FAIL] exit code {0}" -f $rc) -ForegroundColor Red
    Write-Host "       logs are in deploy\.work\run_*"
}
Wait-Exit
exit $rc
