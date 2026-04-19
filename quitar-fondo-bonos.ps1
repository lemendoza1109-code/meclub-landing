Add-Type -AssemblyName System.Drawing

$dir = "$PSScriptRoot\assets\bonos"
$threshold = 20   # Pixels más oscuros que esto se hacen transparentes
$feather = 25    # Rango de suavizado (fade)

Write-Host "`n[MeClub] Quitando fondo negro de los bonos..." -ForegroundColor Cyan

for ($i = 1; $i -le 5; $i++) {

    $src = "$dir\bono$i.jpg"
    $dst = "$dir\bono$i.png"

    if (!(Test-Path $src)) {
        Write-Host "  [!] No encontrado: bono$i.jpg — ejecutá primero copiar-bonos.ps1" -ForegroundColor Yellow
        continue
    }

    $orig = [System.Drawing.Bitmap]::new($src)
    $bmp = [System.Drawing.Bitmap]::new($orig.Width, $orig.Height,
        [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)

    $rect = [System.Drawing.Rectangle]::new(0, 0, $orig.Width, $orig.Height)
    $srcLB = $orig.LockBits($rect, [System.Drawing.Imaging.ImageLockMode]::ReadOnly,
        [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $dstLB = $bmp.LockBits($rect, [System.Drawing.Imaging.ImageLockMode]::WriteOnly,
        [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)

    $bytes = $srcLB.Stride * $orig.Height
    $buf = New-Object byte[] $bytes
    [System.Runtime.InteropServices.Marshal]::Copy($srcLB.Scan0, $buf, 0, $bytes)

    for ($p = 0; $p -lt $buf.Length; $p += 4) {
        $b = $buf[$p]; $g = $buf[$p + 1]; $r = $buf[$p + 2]
        $brightness = [int]($r + $g + $b) / 3

        if ($brightness -le $threshold) {
            # Rango de suavizado para fondo negro
            $alpha = [Math]::Min(255, [Math]::Round(($brightness / $feather) * 255))
            $buf[$p + 3] = [byte][Math]::Max(0, $alpha)
        }
        # Else: píxel brillante → se mantiene completamente opaco (alpha = 255 del original)
    }

    [System.Runtime.InteropServices.Marshal]::Copy($buf, 0, $dstLB.Scan0, $bytes)
    $orig.UnlockBits($srcLB)
    $bmp.UnlockBits($dstLB)

    $bmp.Save($dst, [System.Drawing.Imaging.ImageFormat]::Png)
    $orig.Dispose()
    $bmp.Dispose()

    Write-Host "  [✓] bono$i.png guardado" -ForegroundColor Green
}

Write-Host "`n¡Listo! Los 5 PNG con fondo transparente están en assets/bonos/" -ForegroundColor Cyan
Write-Host "Recargá index.html en el navegador para ver el resultado.`n"
