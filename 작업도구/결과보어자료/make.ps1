# 사용법: powershell -File make.ps1  (python make.py 로 html을 만든 뒤 Edge로 PDF 변환해 ../../files 에 저장)
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$out = Join-Path $here "..\..\files"
$edge = "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
$map = @{ "supplement" = "lesson101-resultcomp-supplement.pdf"; "practice" = "lesson101-resultcomp-practice.pdf"; "answers" = "lesson101-resultcomp-answers.pdf"; "answers_dl" = "lesson101-answers.pdf" }
foreach ($k in $map.Keys) {
  $src = "file:///" + ((Join-Path $here "$k.html") -replace "\\","/")
  $dst = [System.IO.Path]::GetFullPath((Join-Path $out $map[$k]))
  & $edge --headless --disable-gpu --no-pdf-header-footer --print-to-pdf="$dst" $src | Out-Null
  Start-Sleep -Seconds 3
  "{0} -> {1}" -f $k, (Test-Path $dst)
}
