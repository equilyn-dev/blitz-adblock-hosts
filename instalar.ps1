# Bloqueia os anuncios do Blitz adicionando blitz-ads.txt ao arquivo hosts do Windows.
# Rode como administrador:  powershell -ExecutionPolicy Bypass -File .\instalar.ps1

$ErrorActionPreference = "Stop"
$hosts  = "$env:SystemRoot\System32\drivers\etc\hosts"
$backup = "$hosts.backup-antes-blitz"
$lista  = Join-Path $PSScriptRoot "blitz-ads.txt"
$inicio = "# --- blitz-adblock-hosts inicio ---"
$fim    = "# --- blitz-adblock-hosts fim ---"

$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) { Write-Host "Rode este script como administrador." -ForegroundColor Red; exit 1 }

if (-not (Test-Path $backup)) {
    Copy-Item $hosts $backup
    Write-Host "Backup criado em $backup"
}

# Ja bloqueados no hosts (para nao duplicar)
$existentes = @{}
Get-Content $hosts | ForEach-Object {
    if ($_ -match '^\s*0\.0\.0\.0\s+(\S+)') { $existentes[$matches[1].ToLower()] = $true }
}

$novos = Get-Content $lista |
    Where-Object { $_ -match '^\s*0\.0\.0\.0\s+(\S+)' } |
    ForEach-Object { ($_ -split '\s+')[1].ToLower() } |
    Where-Object { -not $existentes.ContainsKey($_) } |
    Sort-Object -Unique

if (-not $novos) { Write-Host "Todos os dominios ja estao bloqueados."; exit 0 }

$linhas = @("", $inicio) + ($novos | ForEach-Object { "0.0.0.0 $_" }) + $fim
Add-Content -Path $hosts -Value $linhas -Encoding ASCII
ipconfig /flushdns | Out-Null

Write-Host "$($novos.Count) dominios bloqueados. Feche o Blitz por completo (bandeja do sistema) e abra de novo." -ForegroundColor Green
