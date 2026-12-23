# 1과 동량보어·시량보어의 빈 문제지와 정답·해설 PDF를 만들어요. (Edge 로 인쇄, Python 불필요)
# make-practice.ps1 을 먼저 돌린 뒤, 사이트 폴더에서:
#   $env:SITE = (Get-Location).Path; $c = Get-Content -Raw -Encoding UTF8 작업도구\practice-form\make-pdf101.ps1; & ([scriptblock]::Create($c))
$ErrorActionPreference = 'Stop'
$site = $env:SITE
$utf8 = New-Object Text.UTF8Encoding($false)
$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
$tmp = Join-Path $env:TEMP 'pdf101'
New-Item -ItemType Directory -Force $tmp | Out-Null

function Enc($s) { [Net.WebUtility]::HtmlEncode([string]$s) }

$sets = @(
  @{ file = 'lesson101'; blank = 'lesson101-practice.pdf'; answers = 'lesson101-dongliang-answers.pdf'; color = '#b64431'; tint = '#fbece5'
     sub = '동작의 횟수 (몇 번?)'
     core = @('형식: 동사 + 수사 + 양사 (次 · 遍 · 趟 · 下) / 묻는 말: 几次？ 几遍？', '일반 명사: 동사 + 횟수 + 명사 → 我一个月看三次电影。', '인칭대명사: 동사 + 대명사 + 횟수 → 我找过他两次。', '장소: 횟수 앞·뒤 모두 가능 → 我去过两次北京。 / 我去过北京两次。') },
  @{ file = 'lesson101-shiliang'; blank = 'lesson101-shiliang-practice.pdf'; answers = 'lesson101-shiliang-answers.pdf'; color = '#2f7f86'; tint = '#e6f2f3'
     sub = '시간의 길이 (얼마 동안?)'
     core = @('형식: 동사 + 수사 + 시간 단어 / 묻는 말: 几个小时？ 多长时间？ 多久？', '个를 붙이는 말: 小时 · 星期 · 月 / 붙이지 않는 말: 天 · 年 · 分钟', '일반 명사: 동사 + 시량 + (的) + 명사 → 我学了两年(的)汉语。', '동사 + 목적어 + 동사 + 시량 → 我学汉语学了两年。', '인칭대명사: 동사 + 대명사 + 시량 → 我等了他一个小时。') }
)

foreach ($s in $sets) {
  $page = [IO.File]::ReadAllText((Join-Path $site "files\$($s.file)-practice.html"), [Text.Encoding]::UTF8)
  $data = [regex]::Match($page, 'window\.PRACTICE = (.*);\r?\n').Groups[1].Value | ConvertFrom-Json
  $keys = [regex]::Match($page, 'window\.PRACTICE\.answers = (.*);\r?\n').Groups[1].Value | ConvertFrom-Json
  foreach ($mode in 'blank', 'answers') {
    $title = $data.title; if ($mode -eq 'answers') { $title += ' · 정답과 해설' }
    $b = New-Object Text.StringBuilder
    [void]$b.Append("<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><title>$(Enc $title)</title><style>
@page { size: A4; margin: 16mm 15mm; }
body { font-family: 'Malgun Gothic', 'Microsoft YaHei', sans-serif; font-size: 11pt; color: #222; margin: 0; }
h1 { color: $($s.color); font-size: 20pt; margin: 0 0 4px; }
.sub { color: #666; margin: 0 0 8px; }
.name { text-align: right; margin: 0 0 8px; }
.core { background: $($s.tint); border-radius: 6px; padding: 8px 12px; line-height: 1.7; }
h2 { color: $($s.color); font-size: 12.5pt; margin: 16px 0 6px; break-after: avoid; }
ol { margin: 0; padding-left: 22px; }
li { margin: 0 0 6px; break-inside: avoid; }
.line { border-bottom: 1px solid #999; height: 22px; }
table { width: 100%; border-collapse: collapse; }
th, td { border: 1px solid #c9b9a3; padding: 4px 7px; vertical-align: top; text-align: left; }
th { background: #f1ebe1; }
td.no { width: 28px; text-align: center; }
tr { break-inside: avoid; }
th:first-child { white-space: nowrap; }
.ans { color: $($s.color); font-weight: 700; }
</style></head><body><h1>$(Enc $title)</h1><p class='sub'>교양중국어2 · 제1과 · $(Enc $s.sub)</p>")
    if ($mode -eq 'blank') { [void]$b.Append("<p class='name'>이름: ______________　학번: ______________</p>") }
    [void]$b.Append("<div class='core'><b>핵심 정리</b><br>" + (($s.core | ForEach-Object { Enc $_ }) -join '<br>') + "</div>")
    for ($pi = 0; $pi -lt $data.parts.Count; $pi++) {
      $p = $data.parts[$pi]; $k = $keys[$pi]
      [void]$b.Append("<h2>$(Enc $p.title)</h2>")
      if ($mode -eq 'blank') {
        $note = [string]$p.note
        if ($p.choices) { $note = '보기: ' + ($p.choices -join ' · ') }
        [void]$b.Append("<p class='sub'>$(Enc $note)</p><ol>")
        foreach ($q in $p.qs) {
          if ($p.type -eq 'pick') { [void]$b.Append("<li>$(Enc ($q -replace '（　）', '______'))</li>") }
          else { [void]$b.Append("<li>$(Enc $q)<div class='line'></div></li>") }
        }
        [void]$b.Append('</ol>')
      } else {
        $head = '정답'; if ($k.grade -eq 'open') { $head = '예시 답' }
        [void]$b.Append("<table><tr><th>번호</th><th>문제</th><th>$head</th><th>해설</th></tr>")
        for ($i = 0; $i -lt $p.qs.Count; $i++) {
          $a = ((@($k.a[$i]) | ForEach-Object { Enc $_ }) -join '<br>')
          [void]$b.Append("<tr><td class='no'>$($i + 1)</td><td>$(Enc $p.qs[$i])</td><td class='ans'>$a</td><td>$(Enc $k.why[$i])</td></tr>")
        }
        [void]$b.Append('</table>')
      }
    }
    [void]$b.Append('</body></html>')
    $html = Join-Path $tmp "$($s.file)-$mode.html"
    [IO.File]::WriteAllText($html, $b.ToString(), $utf8)
    $out = Join-Path $tmp $s[$mode]
    if (Test-Path $out) { Remove-Item $out }
    $args = @('--headless', '--disable-gpu', '--no-pdf-header-footer', "--user-data-dir=$tmp\profile", "--print-to-pdf=`"$out`"", ([Uri]$html).AbsoluteUri)
    Start-Process -FilePath $edge -ArgumentList $args -Wait
    if (-not (Test-Path $out)) { throw "PDF를 만들지 못했어요: $($s[$mode])" }
    Copy-Item $out (Join-Path $site "files\$($s[$mode])") -Force
    "만듦: files\$($s[$mode])"
  }
}
