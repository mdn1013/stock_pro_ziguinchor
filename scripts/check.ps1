$p = 'C:\Users\user\.gemini\antigravity\scratch\stockpro-ziguinchor\scripts\generate_uasz_pptx.ps1'
$txt = [System.IO.File]::ReadAllText($p, [System.Text.Encoding]::UTF8)
[System.IO.File]::WriteAllText($p, $txt, (New-Object System.Text.UTF8Encoding($true)))
$t = $null; $e = $null
[System.Management.Automation.Language.Parser]::ParseFile($p, [ref]$t, [ref]$e) | Out-Null
Write-Host "ParseErrors:" $e.Count
