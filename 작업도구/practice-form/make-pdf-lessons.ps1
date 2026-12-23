# 문장을 바꾼 연습문제 7종(2·3·4·6·7·8과)의 빈 문제지와 정답·해설 PDF를 다시 만들어요. (Edge 로 인쇄, Python 불필요)
# 연습문제 HTML 안의 문제·정답을 그대로 읽어요. 사이트 폴더에서:
#   $env:SITE = (Get-Location).Path; $c = Get-Content -Raw -Encoding UTF8 작업도구\practice-form\make-pdf-lessons.ps1; & ([scriptblock]::Create($c))
$ErrorActionPreference = 'Stop'
$site = $env:SITE
$utf8 = New-Object Text.UTF8Encoding($false)
$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
$tmp = Join-Path $env:TEMP 'pdflessons'
New-Item -ItemType Directory -Force $tmp | Out-Null

function Enc($s) { [Net.WebUtility]::HtmlEncode([string]$s) }
# 밑줄 표시(<u>)는 살려요
function Q($s) { (Enc $s).Replace('&lt;u&gt;', '<u>').Replace('&lt;/u&gt;', '</u>') }

foreach ($name in 'lesson102-jianyu', 'lesson102-de', 'lesson103-shide', 'lesson104-keneng', 'lesson106-dui', 'lesson107-yinggai', 'lesson108-guo') {
  $page = [IO.File]::ReadAllText((Join-Path $site "files\$name-practice.html"), [Text.Encoding]::UTF8)
  # 2과는 여러 줄로 쓴 JavaScript, 나머지는 한 줄 JSON 이라 Edge 로 실행해 JSON 으로 뽑아요
  $scripts = ([regex]::Matches($page, '(?s)<script>(.*?)</script>') | ForEach-Object { $_.Groups[1].Value }) -join "`n;`n"
  $probe = Join-Path $tmp "$name-probe.html"
  [IO.File]::WriteAllText($probe, "<!DOCTYPE html><meta charset='utf-8'><body><script>$scripts;document.body.textContent='@@'+encodeURIComponent(JSON.stringify(window.PRACTICE))+'@@';</script>", $utf8)
  $dom = Join-Path $tmp "$name-dom.txt"
  Start-Process -FilePath $edge -ArgumentList @('--headless', '--disable-gpu', "--user-data-dir=$tmp\profile", '--dump-dom', ([Uri]$probe).AbsoluteUri) -RedirectStandardOutput $dom -Wait
  $json = [regex]::Match([IO.File]::ReadAllText($dom), '<body>@@(.*?)@@').Groups[1].Value
  if (-not $json) { throw "문제를 읽지 못했어요: $name" }
  $data = [Uri]::UnescapeDataString($json) | ConvertFrom-Json
  $total = 0; foreach ($p in $data.parts) { $total += $p.pts * $p.qs.Count }

  foreach ($mode in 'practice', 'answers') {
    $title = $data.title; if ($mode -eq 'answers') { $title += ' · 정답과 해설' }
    $b = New-Object Text.StringBuilder
    [void]$b.Append("<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><title>$(Enc $title)</title><style>
@page { size: A4; margin: 16mm 15mm; }
body { font-family: 'Malgun Gothic', 'Microsoft YaHei', sans-serif; font-size: 11pt; color: #222; margin: 0; }
h1 { color: #b64431; font-size: 20pt; margin: 0 0 4px; }
.sub, .note { color: #776b60; font-size: 9.5pt; margin: 0 0 6px; }
.name { text-align: right; font-size: 10pt; }
h2 { background: #f6ece3; border-left: 9px solid #b64431; padding: 6px 12px; font-size: 12pt; margin: 16px 0 6px; break-after: avoid; }
ol { margin: 0; padding-left: 24px; }
li { margin: 0 0 7px; break-inside: avoid; }
.line { border-bottom: 1px solid #999; height: 24px; }
.ans { color: #b64431; font-weight: 700; }
.why { color: #776b60; font-size: 9.5pt; margin-left: 8px; }
</style></head><body><h1>$(Enc $title)</h1><p class='sub'>$(Enc $data.sub)</p>")
    if ($mode -eq 'practice') { [void]$b.Append("<p class='name'>학번 ____________ &nbsp; 이름 ____________ &nbsp; 점수 ______ / $total</p>") }
    for ($pi = 0; $pi -lt $data.parts.Count; $pi++) {
      $p = $data.parts[$pi]; $k = $data.answers[$pi]
      $note = [string]$p.note
      if ($mode -eq 'answers' -and $k.grade -eq 'open') { $note += ' (예시 답)' }
      if ($p.choices) { $note += ' 보기: ' + ($p.choices -join ' · ') }
      [void]$b.Append("<h2>$(Enc $p.title)</h2><p class='note'>$(Enc $note)</p><ol>")
      for ($i = 0; $i -lt $p.qs.Count; $i++) {
        [void]$b.Append("<li>$(Q $p.qs[$i])")
        if ($mode -eq 'practice') {
          if ($p.type -ne 'pick') { [void]$b.Append("<div class='line'></div>") }
        } else {
          $a = @($k.a[$i])[0]
          $why = ''; if ($k.why) { $why = [string]@($k.why)[$i] }
          [void]$b.Append("<br><span class='ans'>$(Enc $a)</span><span class='why'>$(Enc $why)</span>")
        }
        [void]$b.Append('</li>')
      }
      [void]$b.Append('</ol>')
    }
    [void]$b.Append('</body></html>')
    $html = Join-Path $tmp "$name-$mode.html"
    [IO.File]::WriteAllText($html, $b.ToString(), $utf8)
    $out = Join-Path $tmp "$name-$mode.pdf"
    if (Test-Path $out) { Remove-Item $out }
    Start-Process -FilePath $edge -ArgumentList @('--headless', '--disable-gpu', '--no-pdf-header-footer', "--user-data-dir=$tmp\profile", "--print-to-pdf=`"$out`"", ([Uri]$html).AbsoluteUri) -Wait
    if (-not (Test-Path $out)) { throw "PDF를 만들지 못했어요: $name-$mode.pdf" }
    Copy-Item $out (Join-Path $site "files\$name-$mode.pdf") -Force
    "만듦: files\$name-$mode.pdf ($total점)"
  }
}
