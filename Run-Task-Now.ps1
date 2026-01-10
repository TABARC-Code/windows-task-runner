# TABARC-Code
param([Parameter(Mandatory=$true)][string]$Name)
schtasks /run /tn "$Name"
