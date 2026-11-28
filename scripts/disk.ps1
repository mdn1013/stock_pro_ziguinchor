Remove-Item -Force "C:\Users\user\Downloads\Presentation_Soutenance_UASZ_StockPro.*" -ErrorAction SilentlyContinue
Remove-Item -Force "C:\Users\user\Desktop\stockpro\docs\Presentation_Soutenance_UASZ_StockPro.*" -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force "C:\Users\user\.gemini\antigravity\brain\cb530461-57ab-4f21-a95a-a1bdd799d3dd\scratch\slides_preview" -ErrorAction SilentlyContinue
Write-Host "FreeMB:" ([math]::Round((Get-PSDrive C).Free / 1MB, 1))
