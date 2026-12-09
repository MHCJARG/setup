# ==============================================================================
# Script de Prueba - Instalacion unica de WinRAR
# ==============================================================================

# 1. Verificar permisos de Administrador
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "ERROR: Debes abrir PowerShell como ADMINISTRADOR antes de ejecutar este comando."
    return
}

Write-Host "=== Iniciando prueba de instalacion (WinRAR) ===" -ForegroundColor Cyan

# 2. Actualizar catalogo de Winget
Write-Host "`n[1/2] Actualizando fuentes de Winget..." -ForegroundColor Yellow
winget source update --disable-interactivity

# 3. Solo WinRAR para este test
$programas = @(
    @{ Nombre = "WinRAR"; Id = "RARLab.WinRAR" }
)

Write-Host "`n[2/2] Descargando e instalando WinRAR..." -ForegroundColor Yellow

foreach ($app in $programas) {
    Write-Host " -> Instalando $($app.Nombre)..." -ForegroundColor White
    winget install --id $app.Id -e --silent --accept-package-agreements --accept-source-agreements
}

Write-Host "`n=== Prueba finalizada ===" -ForegroundColor Green
Read-Host "Presiona Enter para salir"
