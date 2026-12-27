[Reflection.Assembly]::LoadWithPartialName('System.Drawing') | Out-Null

$imgPath = "C:\Users\Dell\.gemini\antigravity-ide\brain\89941b1b-109f-49f1-bbef-b8f464956ae5\media__1784826255067.png"
$bmp = New-Object System.Drawing.Bitmap($imgPath)

Write-Host "Loaded image: $($bmp.Width) x $($bmp.Height)"

# ================= 1. STANDALONE HIGH-RES DOT PORTRAIT SVG =================
$resCols = 70
$resRows = 80

$scaledHiRes = New-Object System.Drawing.Bitmap($resCols, $resRows)
$g = [System.Drawing.Graphics]::FromImage($scaledHiRes)
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g.DrawImage($bmp, 0, 0, $resCols, $resRows)
$g.Dispose()

$standaloneWidth = 800
$standaloneHeight = 900
$margin = 50
$stepX = ($standaloneWidth - 2 * $margin) / $resCols
$stepY = ($standaloneHeight - 2 * $margin) / $resRows

$standaloneDots = @()

for ($y = 0; $y -lt $resRows; $y++) {
    for ($x = 0; $x -lt $resCols; $x++) {
        $pixel = $scaledHiRes.GetPixel($x, $y)
        $lum = (0.299 * $pixel.R + 0.587 * $pixel.G + 0.114 * $pixel.B) / 255.0

        # Invert background wall (lum ~0.55), subject hair/face details stand out!
        # In this photo: wall is light gray (~0.55), hair/t-shirt is dark (~0.1), skin tone is medium (~0.4)
        $val = 1.0 - $lum
        $val = [math]::Pow($val, 1.3)
        if ($val -lt 0.05) { $val = 0.0 }
        if ($val -gt 1.0) { $val = 1.0 }

        if ($val -gt 0.05) {
            $cx = [math]::Round($margin + ($x * $stepX), 1)
            $cy = [math]::Round($margin + ($y * $stepY), 1)
            $r = [math]::Round(0.8 + ($val * 4.2), 2)
            $opacity = [math]::Round(0.25 + ($val * 0.75), 2)
            $dur = [math]::Round(2.0 + (($x + $y) % 7) * 0.4, 1)

            $standaloneDots += "    <circle cx=""$cx"" cy=""$cy"" r=""$r"" opacity=""$opacity"" fill=""url(#dotGrad)""><animate attributeName=""opacity"" values=""$dotOpacity;1;$dotOpacity"" dur=""${dur}s"" repeatCount=""indefinite"" /></circle>"
        }
    }
}
$scaledHiRes.Dispose()

# Build Standalone SVG string
$standaloneSvg = @"
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 $standaloneWidth $standaloneHeight" width="100%" height="100%">
  <defs>
    <linearGradient id="bgGrad" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#030712" />
      <stop offset="50%" stop-color="#090D16" />
      <stop offset="100%" stop-color="#030712" />
    </linearGradient>

    <linearGradient id="dotGrad" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#22D3EE">
        <animate attributeName="stop-color" values="#22D3EE;#A855F7;#10B981;#22D3EE" dur="6s" repeatCount="indefinite" />
      </stop>
      <stop offset="50%" stop-color="#A855F7">
        <animate attributeName="stop-color" values="#A855F7;#10B981;#22D3EE;#A855F7" dur="6s" repeatCount="indefinite" />
      </stop>
      <stop offset="100%" stop-color="#10B981">
        <animate attributeName="stop-color" values="#10B981;#22D3EE;#A855F7;#10B981" dur="6s" repeatCount="indefinite" />
      </stop>
    </linearGradient>

    <radialGradient id="orbCyan" cx="50%" cy="50%" r="50%">
      <stop offset="0%" stop-color="#22D3EE" stop-opacity="0.25" />
      <stop offset="100%" stop-color="#22D3EE" stop-opacity="0" />
    </radialGradient>

    <filter id="softGlow" x="-20%" y="-20%" width="140%" height="140%">
      <feGaussianBlur stdDeviation="4" result="blur" />
      <feMerge>
        <feMergeNode in="blur" />
        <feMergeNode in="SourceGraphic" />
      </feMerge>
    </filter>
  </defs>

  <rect width="$standaloneWidth" height="$standaloneHeight" fill="url(#bgGrad)" rx="24" />
  <rect x="10" y="10" width="$($standaloneWidth - 20)" height="$($standaloneHeight - 20)" rx="20" fill="none" stroke="url(#dotGrad)" stroke-width="1.5" opacity="0.4" />

  <circle cx="400" cy="450" r="350" fill="url(#orbCyan)" />

  <g filter="url(#softGlow)">
$($standaloneDots -join "`n")
  </g>

  <!-- Cyber Title Tag -->
  <text x="400" y="860" text-anchor="middle" font-family="'Fira Code', monospace" font-size="14" fill="#22D3EE" font-weight="700" letter-spacing="2">&gt;_ EPUN MANULA // CYBER PORTRAIT</text>
</svg>
"@

[System.IO.File]::WriteAllText("c:\em\web\reeme\dot_portrait.svg", $standaloneSvg, [System.Text.Encoding]::UTF8)
Write-Host "Standalone dot_portrait.svg successfully created!"


# ================= 2. HERO BANNER DOT MATRIX REPLACEMENT =================
$bannerCols = 46
$bannerRows = 52

$scaledBanner = New-Object System.Drawing.Bitmap($bannerCols, $bannerRows)
$g2 = [System.Drawing.Graphics]::FromImage($scaledBanner)
$g2.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g2.DrawImage($bmp, 0, 0, $bannerCols, $bannerRows)
$g2.Dispose()

$startX = 62
$startY = 95
$bStepX = 7.7
$bStepY = 7.7

$darkBannerDots = @()
$lightBannerDots = @()

for ($y = 0; $y -lt $bannerRows; $y++) {
    for ($x = 0; $x -lt $bannerCols; $x++) {
        $pixel = $scaledBanner.GetPixel($x, $y)
        $lum = (0.299 * $pixel.R + 0.587 * $pixel.G + 0.114 * $pixel.B) / 255.0

        $val = 1.0 - $lum
        $val = [math]::Pow($val, 1.3)
        if ($val -lt 0.05) { $val = 0.0 }
        if ($val -gt 1.0) { $val = 1.0 }

        if ($val -gt 0.05) {
            $cx = [math]::Round($startX + ($x * $bStepX), 1)
            $cy = [math]::Round($startY + ($y * $bStepY), 1)
            $r = [math]::Round(0.6 + ($val * 2.8), 2)
            $opacity = [math]::Round(0.2 + ($val * 0.8), 2)
            $dur = [math]::Round(2.5 + (($x + $y) % 5) * 0.6, 1)

            $darkBannerDots += "<circle cx=""$cx"" cy=""$cy"" r=""$r"" opacity=""$opacity"" fill=""url(#asciiGrad)""><animate attributeName=""opacity"" values=""$opacity;1;$opacity"" dur=""${dur}s"" repeatCount=""indefinite"" /></circle>"
            $lightBannerDots += "<circle cx=""$cx"" cy=""$cy"" r=""$r"" opacity=""$opacity"" fill=""url(#asciiGrad)""><animate attributeName=""opacity"" values=""$opacity;1;$opacity"" dur=""${dur}s"" repeatCount=""indefinite"" /></circle>"
        }
    }
}

$scaledBanner.Dispose()
$bmp.Dispose()

$darkBannerDots | Out-File -FilePath "c:\em\web\reeme\dark_dots.svg.txt" -Encoding utf8
$lightBannerDots | Out-File -FilePath "c:\em\web\reeme\light_dots.svg.txt" -Encoding utf8

Write-Host "Updated dots text files generated!"
