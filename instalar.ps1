# ==============================================================================
# Script de Aprovisionamiento Inicial - Lesko Sistemas
# Programas: Google Drive for Desktop, Google Chrome, Adobe Reader, TeamViewer Host
# ==============================================================================

# 1. Verificar permisos de Administrador
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "Este script debe ejecutarse como Administrador. Cerrando..."
    Exit
}

Write-Host "=== Iniciando instalacion de programas base ===" -ForegroundColor Cyan

# 2. Actualizar catalogo de Winget
Write-Host "`n[1/2] Actualizando fuentes de Winget..." -ForegroundColor Yellow
winget source update --disable-interactivity

# 3. Lista exacta de programas solicitados
$programas = @(
    @{ Nombre = "Google Chrome";             Id = "Google.Chrome" },
    @{ Nombre = "Google Drive for Desktop";  Id = "Google.GoogleDrive" },
    @{ Nombre = "Adobe Acrobat Reader";      Id = "Adobe.Acrobat.Reader.64-bit" },
    @{ Nombre = "TeamViewer Host";           Id = "TeamViewer.TeamViewer.Host" }
)

Write-Host "`n[2/2] Descargando e instalando aplicaciones..." -ForegroundColor Yellow

foreach ($app in $programas) {
    Write-Host " -> Instalando $($app.Nombre)..." -ForegroundColor White
    winget install --id $app.Id -e --silent --accept-package-agreements --accept-source-agreements
}

Write-Host "`n=== Instalacion finalizada ===" -ForegroundColor Green
