$sh = New-Object -ComObject WScript.Shell
$dirs = @("$env:USERPROFILEDesktop", "$env:PUBLICDesktop", "$env:APPDATAMicrosoftWindowsStart MenuPrograms", "$env:ProgramDataMicrosoftWindowsStart MenuPrograms")
foreach ($d in $dirs) {
  if (Test-Path $d) {
    Get-ChildItem -Path $d -Recurse -Filter *.lnk -ErrorAction SilentlyContinue | ForEach-Object {
      $lnk = $sh.CreateShortcut($_.FullName)
      if ($lnk.TargetPath -match 'downgrad|vivo|降级') {
        Write-Output ($_.Name + ' -> ' + $lnk.TargetPath)
      }
    }
  }
}
