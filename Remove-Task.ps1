# TABARC-Code
param([Parameter(Mandatory=$true)][string]$Name)
schtasks /delete /tn "$Name" /f
