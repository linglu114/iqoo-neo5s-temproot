@echo off
chcp 65001 >nul
setlocal EnableExtensions
echo ============================================================
echo   安装 vivo 官方 ADB 驱动（仅老系统 / adb 认不到手机时需要）
echo ============================================================
echo.
net session >nul 2>&1
if errorlevel 1 (
  echo [需要管理员] 正在请求提权...
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)
echo 正在把驱动包加入系统驱动库（pnputil）...
pnputil /add-driver "%~dp0adb\android_winusb.inf" /install
if errorlevel 1 (
  echo.
  echo [FAIL] pnputil 失败。若是 32 位系统或需要图形界面，请改用 vivo 官方安装包：
  echo        vivo_usb_driver.exe（在 vivo 降级工具解包目录里，19 MB）
  pause
  exit /b 1
)
echo.
echo 已加入驱动库。重启 adb 让驱动生效...
set "ADB=%~dp0..\platform-tools\adb.exe"
if not exist "%ADB%" set "ADB=adb"
"%ADB%" kill-server
"%ADB%" start-server
"%ADB%" devices
echo.
echo 如果列表里出现 device 就完成了；若仍为空，拔插一次数据线或换 USB 口。
pause
