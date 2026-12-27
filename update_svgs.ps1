# Read dot matrix files
$darkDotsContent = [System.IO.File]::ReadAllText("c:\em\web\reeme\dark_dots.svg.txt")
$lightDotsContent = [System.IO.File]::ReadAllText("c:\em\web\reeme\light_dots.svg.txt")

# Read current dark.svg and light.svg
$darkSvg = [System.IO.File]::ReadAllText("c:\em\web\reeme\dark.svg")
$lightSvg = [System.IO.File]::ReadAllText("c:\em\web\reeme\light.svg")

# Replace the ASCII group in dark.svg with the dot matrix group
$darkRepl = @"
  <!-- ASCII / Halftone Dot Matrix Portrait of EPUN MANULA -->
  <g class="ascii-float">
    <!-- Ambient Cyber Grid inside Left Box -->
    <g stroke="rgba(34, 211, 238, 0.06)" stroke-width="0.5">
      <line x1="50" y1="120" x2="430" y2="120" />
      <line x1="50" y1="200" x2="430" y2="200" />
      <line x1="50" y1="280" x2="430" y2="280" />
      <line x1="50" y1="360" x2="430" y2="360" />
      <line x1="50" y1="440" x2="430" y2="440" />
      <line x1="120" y1="80" x2="120" y2="510" />
      <line x1="240" y1="80" x2="240" y2="510" />
      <line x1="360" y1="80" x2="360" y2="510" />
    </g>

    <!-- Halftone Point-Cloud Portrait Dots -->
    <g filter="url(#softGlow)">
      $darkDotsContent
    </g>

    <!-- Overlay Cyber Frame for Portrait -->
    <rect x="52" y="85" width="376" height="425" rx="12" fill="none" stroke="url(#asciiGrad)" stroke-width="1" opacity="0.4" />
    
    <!-- Cyber Corner Markers -->
    <path d="M 52 105 L 52 85 L 72 85" fill="none" stroke="#22D3EE" stroke-width="2" />
    <path d="M 408 85 L 428 85 L 428 105" fill="none" stroke="#22D3EE" stroke-width="2" />
    <path d="M 52 490 L 52 510 L 72 510" fill="none" stroke="#22D3EE" stroke-width="2" />
    <path d="M 408 510 L 428 510 L 428 490" fill="none" stroke="#22D3EE" stroke-width="2" />

    <!-- Scanning Radar Sweep Line -->
    <line x1="52" y1="85" x2="428" y2="85" stroke="#22D3EE" stroke-width="1.5" opacity="0.8" filter="url(#softGlow)">
      <animate attributeName="y1" values="85;510;85" dur="6s" repeatCount="indefinite" />
      <animate attributeName="y2" values="85;510;85" dur="6s" repeatCount="indefinite" />
      <animate attributeName="opacity" values="0.8;0.3;0.8" dur="6s" repeatCount="indefinite" />
    </line>
  </g>
"@

$lightRepl = @"
  <!-- ASCII / Halftone Dot Matrix Portrait of EPUN MANULA -->
  <g class="ascii-float">
    <!-- Ambient Cyber Grid inside Left Box -->
    <g stroke="rgba(37, 99, 235, 0.08)" stroke-width="0.5">
      <line x1="50" y1="120" x2="430" y2="120" />
      <line x1="50" y1="200" x2="430" y2="200" />
      <line x1="50" y1="280" x2="430" y2="280" />
      <line x1="50" y1="360" x2="430" y2="360" />
      <line x1="50" y1="440" x2="430" y2="440" />
      <line x1="120" y1="80" x2="120" y2="510" />
      <line x1="240" y1="80" x2="240" y2="510" />
      <line x1="360" y1="80" x2="360" y2="510" />
    </g>

    <!-- Halftone Point-Cloud Portrait Dots -->
    <g filter="url(#softGlow)">
      $lightDotsContent
    </g>

    <!-- Overlay Cyber Frame for Portrait -->
    <rect x="52" y="85" width="376" height="425" rx="12" fill="none" stroke="url(#asciiGrad)" stroke-width="1" opacity="0.4" />
    
    <!-- Cyber Corner Markers -->
    <path d="M 52 105 L 52 85 L 72 85" fill="none" stroke="#2563EB" stroke-width="2" />
    <path d="M 408 85 L 428 85 L 428 105" fill="none" stroke="#2563EB" stroke-width="2" />
    <path d="M 52 490 L 52 510 L 72 510" fill="none" stroke="#2563EB" stroke-width="2" />
    <path d="M 408 510 L 428 510 L 428 490" fill="none" stroke="#2563EB" stroke-width="2" />

    <!-- Scanning Radar Sweep Line -->
    <line x1="52" y1="85" x2="428" y2="85" stroke="#2563EB" stroke-width="1.5" opacity="0.8" filter="url(#softGlow)">
      <animate attributeName="y1" values="85;510;85" dur="6s" repeatCount="indefinite" />
      <animate attributeName="y2" values="85;510;85" dur="6s" repeatCount="indefinite" />
      <animate attributeName="opacity" values="0.8;0.3;0.8" dur="6s" repeatCount="indefinite" />
    </line>
  </g>
"@

# Perform regex replacement for left portrait area
$regex = "(?s)<!-- ASCII Portrait Content Area -->.*?<!-- Left Card Bottom Terminal Prompt -->"

$newDarkSvg = $darkSvg -replace $regex, "<!-- ASCII Portrait Content Area -->`n$darkRepl`n`n  <!-- Left Card Bottom Terminal Prompt -->"
$newLightSvg = $lightSvg -replace $regex, "<!-- ASCII Portrait Content Area -->`n$lightRepl`n`n  <!-- Left Card Bottom Terminal Prompt -->"

# Save updated SVGs
[System.IO.File]::WriteAllText("c:\em\web\reeme\dark.svg", $newDarkSvg, [System.Text.Encoding]::UTF8)
[System.IO.File]::WriteAllText("c:\em\web\reeme\light.svg", $newLightSvg, [System.Text.Encoding]::UTF8)

Write-Host "Updated dark.svg and light.svg with custom dot-matrix portrait!"
