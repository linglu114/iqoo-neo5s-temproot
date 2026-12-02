param([Parameter(Mandatory=$true)][string]$Path)
$err = $null
$tokens = $null
[void][System.Management.Automation.Language.Parser]::ParseFile($Path, [ref]$tokens, [ref]$err)
if ($err -and $err.Count -gt 0) {
    $err | ForEach-Object { Write-Host ("PARSE_ERROR: " + $_.Message) }
    exit 1
}
Write-Host "PS_SYNTAX_OK"
exit 0
