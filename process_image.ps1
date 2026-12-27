[Reflection.Assembly]::LoadWithPartialName('System.Drawing') | Out-Null

$imgPath = "C:\Users\Dell\.gemini\antigravity-ide\brain\89941b1b-109f-49f1-bbef-b8f464956ae5\media__1784825612789.png"
$bmp = New-Object System.Drawing.Bitmap($imgPath)

$targetCols = 46
$targetRows = 52

# Scale bitmap
$scaled = New-Object System.Drawing.Bitmap($targetCols, $targetRows)
$g = [System.Drawing.Graphics]::FromImage($scaled)
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g.DrawImage($bmp, 0, 0, $targetCols, $targetRows)
$g.Dispose()

# Grid positioning inside Left Card (Width 420, Height 550)
$startX = 62
$startY = 95
$stepX = 7.7
$stepY = 7.7

# Build SVG group for dark mode (cyan/purple/emerald glowing dots)
$svgDarkDots = @()
$svgLightDots = @()
$asciiLines = @()

$asciiRamp = " .:-=+*#%@"

for ($y = 0; $y -lt $targetRows; $y++) {
    $lineStr = ""
    for ($x = 0; $x -lt $targetCols; $x++) {
        $pixel = $scaled.GetPixel($x, $y)
        # Normalize color channels
        $r = $pixel.R
        $gCol = $pixel.G
        $b = $pixel.B
        
        # Calculate brightness (0 to 1)
        $lum = (0.299 * $r + 0.587 * $gCol + 0.114 * $b) / 255.0

        # Contrast enhancement & invert background if background is light
        # In original image, background wall is ~140 (light gray), hair is ~30 (dark).
        # We invert so subject (hair & face) glows bright, background is dark/transparent!
        $invLum = 1.0 - $lum
        
        # Boost contrast
        $val = [math]::Pow($invLum, 1.4)
        if ($val -lt 0.08) { $val = 0.0 }
        if ($val -gt 1.0) { $val = 1.0 }

        # ASCII Mapping
        $charIdx = [math]::Floor($val * ($asciiRamp.Length - 1))
        $char = $asciiRamp[$charIdx]
        $lineStr += $char

        $cx = [math]::Round($startX + ($x * $stepX), 1)
        $cy = [math]::Round($startY + ($y * $stepY), 1)

        if ($val -gt 0.06) {
            $dotRadius = [math]::Round(0.6 + ($val * 2.8), 2)
            $dotOpacity = [math]::Round(0.2 + ($val * 0.8), 2)

            # Randomize subtle animation delay for shimmer
            $dur = [math]::Round(2.5 + (($x + $y) % 5) * 0.6, 1)
            
            # Dark mode dot
            $darkDot = "<circle cx=""$cx"" cy=""$cy"" r=""$dotRadius"" opacity=""$dotOpacity"" fill=""url(#asciiGrad)""><animate attributeName=""opacity"" values=""$dotOpacity;1;$dotOpacity"" dur=""${dur}s"" repeatCount=""indefinite"" /></circle>"
            $svgDarkDots += $darkDot

            # Light mode dot
            $lightDot = "<circle cx=""$cx"" cy=""$cy"" r=""$dotRadius"" opacity=""$dotOpacity"" fill=""url(#asciiGrad)""><animate attributeName=""opacity"" values=""$dotOpacity;1;$dotOpacity"" dur=""${dur}s"" repeatCount=""indefinite"" /></circle>"
            $svgLightDots += $lightDot
        }
    }
    $asciiLines += $lineStr
}

$scaled.Dispose()
$bmp.Dispose()

$svgDarkDots | Out-File -FilePath "c:\em\web\reeme\dark_dots.svg.txt" -Encoding utf8
$svgLightDots | Out-File -FilePath "c:\em\web\reeme\light_dots.svg.txt" -Encoding utf8
$asciiLines | Out-File -FilePath "c:\em\web\reeme\ascii_face_inverted.txt" -Encoding utf8

Write-Host "Generated $($svgDarkDots.Count) glowing portrait dots!"
