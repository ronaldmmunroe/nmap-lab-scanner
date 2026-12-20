param(
[Parameter(Mandatory = $true)]
[string]$Target
)

$OutDir = "reports"
if (-not (Test-Path $OutDir)) {
New-Item -ItemType Directory -Path $OutDir | Out-Null
}

$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$BasePath = Join-Path $OutDir "scan_${Timestamp}"

Write-Host "[*] Running service/version scan on $Target..."
nmap -sV -sC -T4 -oN "${BasePath}.txt" -oX "${BasePath}.xml" $Target

Write-Host "[+] Done. Saved ${BasePath}.txt and ${BasePath}.xml"
