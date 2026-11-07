$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

$W = 1200; $H = 420
$bmp = New-Object System.Drawing.Bitmap($W, $H)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias

# Background diagonal gradient (dark navy -> indigo)
$rect = New-Object System.Drawing.Rectangle(0, 0, $W, $H)
$brush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
  $rect,
  [System.Drawing.Color]::FromArgb(11,15,26),
  [System.Drawing.Color]::FromArgb(30,27,75),
  45
)
$g.FillRectangle($brush, $rect)

# Glow circle top-right
$glowBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(60,56,189,248))
$g.FillEllipse($glowBrush, 820, -160, 500, 500)

function Draw-Text($txt, $size, $color, $x, $y, $bold) {
  $style = if ($bold) { [System.Drawing.FontStyle]::Bold } else { [System.Drawing.FontStyle]::Regular }
  $font = New-Object System.Drawing.Font("Segoe UI", $size, $style, [System.Drawing.GraphicsUnit]::Pixel)
  $b = New-Object System.Drawing.SolidBrush([System.Drawing.Color]$color)
  $g.DrawString($txt, $font, $b, $x, $y)
}

# Pill
$pillBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(40,56,189,248))
$pillPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(100,56,189,248), 2)
$g.FillRectangle($pillBrush, (New-Object System.Drawing.Rectangle(56, 52, 300, 36)))
# rounded corners fallback
Draw-Text "*  CYBERVIE.AI" 15 ([System.Drawing.Color]::FromArgb(224,242,254)) 72 58 $true

Draw-Text "Awesome" 72 ([System.Drawing.Color]::White) 50 100 $true
Draw-Text "AI Engineering" 72 ([System.Drawing.Color]::FromArgb(56,189,248)) 50 170 $true
Draw-Text "Learn - Build - Ship AI Systems" 22 ([System.Drawing.Color]::FromArgb(203,213,225)) 56 252 $true
Draw-Text "RAG - Agents - LLMs - MLOps - Evals - Fine-Tuning" 17 ([System.Drawing.Color]::FromArgb(148,163,184)) 56 284 $false
Draw-Text "Featured: Cybervie - cybervie.ai" 15 ([System.Drawing.Color]::FromArgb(56,189,248)) 56 306 $true

# Buttons
$btnBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(56,189,248))
$g.FillRectangle($btnBrush, (New-Object System.Drawing.Rectangle(56, 330, 150, 40)))
Draw-Text "100% OPEN SOURCE" 13 ([System.Drawing.Color]::Black) 66 340 $true

$btnPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(52,211,153), 2)
$g.DrawRectangle($btnPen, (New-Object System.Drawing.Rectangle(218, 330, 132, 40)))
Draw-Text "FREE FOREVER" 13 ([System.Drawing.Color]::FromArgb(52,211,153)) 236 340 $true

# Network nodes on right
$nodes = @(
  @(760,110), @(860,180), @(960,120), @(840,240), @(940,260), @(1010,220)
)
$linkPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(90,56,189,248), 2)
for ($i=0; $i -lt $nodes.Count - 1; $i++) {
  $g.DrawLine($linkPen, $nodes[$i][0], $nodes[$i][1], $nodes[$i+1][0], $nodes[$i+1][1])
}
foreach ($n in $nodes) {
  $c = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(56,189,248))
  $g.FillEllipse($c, $n[0]-7, $n[1]-7, 14, 14)
}

$out = "C:\AI-Agent-Lab\awesome-ai-engineering\assets\banner.png"
$bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $bmp.Dispose()
Write-Host "Saved $out"
