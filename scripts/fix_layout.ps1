$p = 'C:\Users\user\.gemini\antigravity\scratch\stockpro-ziguinchor\scripts\generate_uasz_pptx.ps1'
$lines = [System.IO.File]::ReadAllLines($p, [System.Text.Encoding]::UTF8)
for ($i = 0; $i -lt $lines.Count; $i++) {
  $cur = $lines[$i]
  if ($cur -match '^Add-FramedImage') {
    if     ($cur -match 'diag_01') { $cur = $cur -replace ' 208 ', ' 190 ' }
    elseif ($cur -match 'diag_03') { $cur = $cur -replace ' 280 ', ' 262 ' }
    elseif ($cur -match 'diag_08') { $cur = $cur -replace ' 265 ', ' 250 ' }
    elseif ($cur -match 'diag_09') { $cur = $cur -replace ' 225 ', ' 205 ' }
    elseif ($cur -match 'diag_14') { $cur = $cur -replace ' 275 ', ' 258 ' }
    else { $cur = $cur -replace ' 412 ', ' 396 ' -replace ' 300 ', ' 284 ' -replace ' 398 ', ' 384 ' }
  }
  if ($cur -match 'Add-Text \$slide 30 515') {
    $cur = $cur -replace '\| Mame Diarra NDIAYE \(202300449\) & Mame Faty DIOP \(202101544\)', '| M. D. NDIAYE & M. F. DIOP'
  }
  $lines[$i] = $cur
}
[System.IO.File]::WriteAllLines($p, $lines, (New-Object System.Text.UTF8Encoding($true)))
Write-Host "done"
