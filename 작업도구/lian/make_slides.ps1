# 사용법: python make_slides.py 로 slides\NN.html 을 만든 뒤, 이 폴더에서
#   powershell -File make_slides.ps1 -Here (Get-Location).Path
# Edge로 1600x900 캡처 → ..\..\files\lesson101-lian-ppt\NN.png  (폴더 이름에 [ ]가 있어 -LiteralPath 사용)
param([string]$Here = (Get-Location).Path)
$out = [System.IO.Path]::GetFullPath((Join-Path $Here "..\..\files\lesson101-lian-ppt"))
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
