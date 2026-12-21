# Usage: run "python make_slides.py" first (makes slides\NN.html), then in this folder:
#   powershell -File make_slides.ps1 -Here (Get-Location).Path
# Captures each slide with Edge at 1600x900 into ..\..\files\lesson101-gr-ppt\NN.png
# NOTE: the folder name has [ ] so every path must be used with -LiteralPath.
param([string]$Here = (Get-Location).Path)
$out = [System.IO.Path]::GetFullPath((Join-Path $Here "..\..\files\lesson101-gr-ppt"))
[System.IO.Directory]::CreateDirectory($out) | Out-Null
$edge = "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
$src = Join-Path $Here "slides"
Get-ChildItem -LiteralPath $src -Filter *.html | Sort-Object Name | ForEach-Object {
  $dst = Join-Path $out ($_.BaseName + ".png")
  $url = "file:///" + ($_.FullName -replace "\\", "/")
  & $edge --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=1 --window-size=1600,900 --screenshot="$dst" $url 2>$null | Out-Null
  Start-Sleep -Milliseconds 1500
  "{0} {1}" -f $_.BaseName, (Test-Path -LiteralPath $dst)
}
