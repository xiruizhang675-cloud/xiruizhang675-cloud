param(
  [Parameter(Mandatory = $true)]
  [ValidateSet("A", "B", "C", "A-cyber-terminal", "B-realtime-hud", "C-retro-arcade")]
  [string]$Theme
)

$map = @{
  "A" = "A-cyber-terminal"
  "B" = "B-realtime-hud"
  "C" = "C-retro-arcade"
  "A-cyber-terminal" = "A-cyber-terminal"
  "B-realtime-hud"   = "B-realtime-hud"
  "C-retro-arcade"   = "C-retro-arcade"
}

$target = $map[$Theme]
$sourcePath = Join-Path $PSScriptRoot "themes\$target\README.md"
$destPath = Join-Path $PSScriptRoot "README.md"

if (-not (Test-Path $sourcePath)) {
  Write-Error "Theme not found: $sourcePath"
  exit 1
}

Copy-Item -Path $sourcePath -Destination $destPath -Force
Write-Host "Switched root README.md -> $target" -ForegroundColor Cyan
Write-Host "Run 'git add README.md && git commit -m `"chore(theme): switch to $target`" && git push' to publish." -ForegroundColor DarkGray
