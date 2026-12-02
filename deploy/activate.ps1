# ============================================================
#  iQOO Neo5S 临时 root 部署启动器（Windows PowerShell）
#
#  用法：
#    .\activate.ps1                 # 默认最多重试 3 次
#    .\activate.ps1 --retry=1       # 只试 1 次
#    .\activate.ps1 --fresh         # 先清模块（真·全新机器）
#    .\activate.ps1 --no-probe      # 跳过预检输出
#    .\activate.ps1 -h              # 看用法
#
#  被 ExecutionPolicy 拦住时：
#    powershell -NoProfile -ExecutionPolicy Bypass -File .\activate.ps1
#    或  pwsh -NoProfile -File .\activate.ps1
#
#  这个脚本只做三件事：找 Git Bash → 校验不是 WSL → 交给 activate.sh
# ============================================================
# 参数原样透传给 activate.sh。刻意不用 param 块：写了 param 后 -h / --retry=1 会被
# PowerShell 的参数绑定拦截（-h 会被当成缩写参数报错），进不了 $args。
$Rest = @($args)

$ErrorActionPreference = "Continue"
try { & "$env:SystemRoot\System32\chcp.com" 65001 | Out-Null } catch {}
try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch {}

$Here = Split-Path -Parent $MyInvocation.MyCommand.Path
$Activate = Join-Path $Here "activate.sh"

function Show-Fail {
    param([string[]]$Lines)
    Write-Host ""
    foreach ($l in $Lines) { Write-Host $l }
    Write-Host ""
    Read-Host "按回车关闭" | Out-Null
    exit 2
}

if (-not (Test-Path $Activate)) {
    Show-Fail @("[ERROR] 找不到 activate.sh（应该在 $Here）", "        请确认压缩包完整解压，不要只单独拷贝脚本。")
}

function Test-IsWsl {
    param([string]$Bash)
    $k = & $Bash -c "uname -r 2>/dev/null" 2>$null
    return (($k -join " ") -match "microsoft")
}

# ---------------- 找 bash ----------------
$cands = New-Object System.Collections.Generic.List[string]
if ($env:NEO5S_BASH) { $cands.Add($env:NEO5S_BASH) }

Get-Command bash -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.Source -and $_.Source -notmatch "\\System32\\bash\.exe$") { $cands.Add($_.Source) }
}

$fixed = @(
    "$env:ProgramFiles\Git\bin\bash.exe",
    "${env:ProgramFiles(x86)}\Git\bin\bash.exe",
    "$env:LOCALAPPDATA\Programs\Git\bin\bash.exe",
    "$env:USERPROFILE\scoop\apps\git\current\bin\bash.exe"
)
foreach ($p in $fixed) { if ($p -and (Test-Path $p)) { $cands.Add($p) } }

# 版本化工具箱：D:\DevEnv\Toolchains\Git\<ver>\bin\bash.exe
foreach ($root in @("D:\DevEnv\Toolchains\Git", "$env:ProgramFiles\Git", "$env:LOCALAPPDATA\Programs\Git")) {
    if (Test-Path $root) {
        Get-ChildItem -Path $root -Directory -ErrorAction SilentlyContinue | ForEach-Object {
            $b = Join-Path $_.FullName "bin\bash.exe"
            if (Test-Path $b) { $cands.Add($b) }
        }
    }
}

# 从 git.exe 反推：<root>\cmd\git.exe -> <root>\bin\bash.exe
Get-Command git -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.Source) {
        $root = Split-Path -Parent (Split-Path -Parent $_.Source)
        $b = Join-Path $root "bin\bash.exe"
        if (Test-Path $b) { $cands.Add($b) }
    }
}

$Bash = $null
foreach ($c in ($cands | Select-Object -Unique)) {
    if (-not (Test-Path $c)) { continue }
    if ($c -match "\\System32\\bash\.exe$") { continue }
    if (Test-IsWsl $c) { Write-Host "[launcher] 跳过 WSL 的 bash：$c"; continue }
    $Bash = $c
    break
}

if (-not $Bash) {
    Show-Fail @(
        "[ERROR] 没找到 Git Bash（bash.exe）。",
        "",
        "  这个包的核心是 bash 脚本，所以需要 Git for Windows：",
        "      winget install --id Git.Git -e --source winget",
        "  或者指定已有路径：",
        "      set NEO5S_BASH=C:\Program Files\Git\bin\bash.exe   （cmd）",
        "      $env:NEO5S_BASH = 'C:\Program Files\Git\bin\bash.exe'   （PowerShell）",
        "      .\activate.ps1",
        "",
        "  也可以用 activate.cmd（同样需要 Git Bash）。"
    )
}

Write-Host "[launcher] bash = $Bash"
Write-Host "[launcher] 执行 activate.sh $($Rest -join ' ')"
Write-Host ""

$env:MSYS_NO_PATHCONV = "1"
$env:ASSET_DIR = Join-Path $Here "assets"

Push-Location $Here
try {
    & $Bash $Activate @Rest
    $rc = $LASTEXITCODE
} finally {
    Pop-Location
}

if ($rc -ne 0) {
    Write-Host ""
    Write-Host "[launcher] 退出码 $rc"
    Write-Host "[launcher] 详细日志见 deploy\.work\run_*\"
    Read-Host "按回车关闭" | Out-Null
}
exit $rc
