# Remove o bloqueio: restaura o backup do hosts, ou apaga so o bloco deste projeto se nao houver backup.
# Rode como administrador:  powershell -ExecutionPolicy Bypass -File .\desinstalar.ps1

$ErrorActionPreference = "Stop"
$hosts  = "$env:SystemRoot\System32\drivers\etc\hosts"
$backup = "$hosts.backup-antes-blitz"

$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) { Write-Host "Rode este script como administrador." -ForegroundColor Red; exit 1 }

if (Test-Path $backup) {
    Copy-Item $backup $hosts -Force
    Write-Host "Arquivo hosts restaurado a partir do backup."
} else {
    $dentro = $false
    $limpo = Get-Content $hosts | Where-Object {
        if ($_ -eq "# --- blitz-adblock-hosts inicio ---") { $dentro = $true; return $false }
        if ($_ -eq "# --- blitz-adblock-hosts fim ---")    { $dentro = $false; return $false }
        -not $dentro
    }
    Set-Content -Path $hosts -Value $limpo -Encoding ASCII
    Write-Host "Bloco do blitz-adblock-hosts removido do arquivo hosts."
}
ipconfig /flushdns | Out-Null
Write-Host "Pronto. Reinicie o Blitz." -ForegroundColor Green
