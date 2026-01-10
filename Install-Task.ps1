# TABARC-Code
# Install a scheduled task without fighting the GUI

param(
  [Parameter(Mandatory=$true)][string]$Name,
  [Parameter(Mandatory=$true)][string]$Script,
  [switch]$AtLogon,
  [switch]$Daily,
  [string]$Time = "03:00",
  [switch]$RunHighest
)

if(-not (Test-Path $Script)){ throw "Script not found: $Script" }

$ps = "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe"
$args = "-NoProfile -ExecutionPolicy Bypass -File `"$Script`""
$trigger = if($AtLogon){ "/sc onlogon" } elseif($Daily){ "/sc daily /st $Time" } else { throw "Specify a schedule" }
$rl = if($RunHighest){ "/rl highest" } else { "" }

schtasks /create /tn "$Name" /tr "`"$ps $args`"" $trigger $rl /f
