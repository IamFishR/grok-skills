# Installs/updates Rakesh's design skills for Grok Build (Windows)
$ErrorActionPreference = 'Stop'
$GH = if ($env:GROK_HOME) { $env:GROK_HOME } else { Join-Path $HOME '.grok' }
$SRC = Join-Path $GH 'grok-skills'
if (Test-Path (Join-Path $SRC '.git')) { git -C $SRC pull --ff-only -q }
else { gh repo clone IamFishR/grok-skills $SRC -- -q; if ($LASTEXITCODE) { git clone -q https://github.com/IamFishR/grok-skills.git $SRC } }
New-Item -ItemType Directory -Force (Join-Path $GH 'skills'),(Join-Path $GH 'rules') | Out-Null
Get-ChildItem (Join-Path $SRC 'skills') -Directory | ForEach-Object {
  $dst = Join-Path $GH "skills\$($_.Name)"; if (Test-Path $dst) { Remove-Item $dst -Recurse -Force }
  Copy-Item $_.FullName $dst -Recurse }
Get-ChildItem (Join-Path $SRC 'rules') -Filter *.md | ForEach-Object { Copy-Item $_.FullName (Join-Path $GH 'rules') -Force }
Write-Host "Design skills installed in $GH\skills and rules in $GH\rules"
