$sourcePath = "C:\Users\lemen\.gemini\antigravity\brain\b8237030-28c6-4be1-b459-11d68b6746a6"
$destPath = "$PSScriptRoot\assets\bonos"

$map = @{
    "bono1.png" = "media__1776616980519.jpg" # Bono 1 - Comunidad en Telegram (This one was uploaded as jpg)
    "bono2.png" = "media__1776616980413.png" # Bono 2 - GPTs del Creador Inteligente
    "bono3.png" = "media__1776616980336.png" # Bono 3 - Biblioteca de Prompts
    "bono4.png" = "media__1776616980253.png" # Bono 4 - Calendario de Contenido
    "bono5.png" = "media__1776616980186.png" # Bono 5 - Podcast Semanal
}

Write-Host "Moviendo las imagenes nuevas a assets/bonos..."

foreach ($key in $map.Keys) {
    $src = Join-Path $sourcePath $map[$key]
    $dst = Join-Path $destPath $key
    if (Test-Path $src) {
        Copy-Item $src -Destination $dst -Force
        Write-Host "✔ Copiado $key"
    } else {
        Write-Host "✕ No se encontro: $src"
    }
}

Write-Host "`n¡Listo! Las imagenes se han actualizado en tu proyecto."
Write-Host "Presiona cualquier tecla para salir..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
