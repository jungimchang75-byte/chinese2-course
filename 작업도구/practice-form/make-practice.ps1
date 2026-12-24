# 입력·채점형 연습문제(files/lessonNNN-…-practice.html)를 만들어요. 제1과, 제3~8과. (제2과 3종은 손으로 만든 파일)
# 3~8과 문제·정답은 ../lesson03-08/a.py · b.py 에서 읽고, 제1과는 아래 lesson101.ps1 에 있어요.
# 실행 (PowerShell, 사이트 폴더에서):
#   $env:SITE = (Get-Location).Path; $c = Get-Content -Raw -Encoding UTF8 작업도구\practice-form\make-practice.ps1; & ([scriptblock]::Create($c))
$ErrorActionPreference = 'Stop'
$site = $env:SITE
$ver = '1.37.0'
$utf8 = New-Object Text.UTF8Encoding($false)
function Read-Utf8($rel) { [IO.File]::ReadAllText((Join-Path $site $rel), [Text.Encoding]::UTF8) }

# 문제 묶음 하나: type = pick(고르기) | order(단어 단추) | write(입력), grade = '' | soft | open
function New-Part($title, $note, $pts, $type, $items, $grade, $choices, $extra) {
  $qs = @(); $a = @(); $why = @()
  foreach ($i in $items) { $qs += $i.q; $a += , @($i.a); $why += [string]$i.why }
  $part = [ordered]@{ title = $title; note = $note; pts = $pts; type = $type; qs = @($qs) }
  if ($choices) { $part.choices = @($choices) }
  if ($extra) { $part.extra = @($extra) }
  $key = [ordered]@{ a = @($a); why = @($why) }
  if ($grade) { $key.grade = $grade }
  @{ part = $part; key = $key }
}
function I($q, $a, $why = '') { @{ q = $q; a = @($a); why = $why } }

function Write-Page($file, $title, $lesson, $sets) {
  $data = [ordered]@{ key = $file; title = $title; sub = "교양중국어2 · 심화학습 · 제${lesson}과"; pdf = "$file-practice.pdf"; parts = @($sets | ForEach-Object { $_.part }) }
  $keys = @($sets | ForEach-Object { $_.key })
  $json = ConvertTo-Json -InputObject $data -Depth 8 -Compress
  $ans = ConvertTo-Json -InputObject $keys -Depth 8 -Compress
  $html = @"
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$title | 교양중국어2</title>
<link rel="stylesheet" href="practice-form.css?v=$ver">
</head>
<body>
<main id="app"></main>
<script>
/* 작업도구/practice-form/make-practice.ps1 이 만든 파일이에요. 문제를 고칠 때는 원본을 고치고 다시 만들어요. */
window.PRACTICE = $json;
window.PRACTICE.answers = $ans;
</script>
<script src="practice-form.js?v=$ver"></script>
</body>
</html>
"@
  [IO.File]::WriteAllText((Join-Path $site "files\$file-practice.html"), ($html -replace "`r`n", "`n"), $utf8)
}

# ── 제1과 ──
& ([scriptblock]::Create((Read-Utf8 '작업도구\practice-form\lesson101.ps1')))

# ── 제3~8과: a.py / b.py 의 t(...) 를 읽어요 ──
function ConvertFrom-Tcall($text) {
  # 문자열 밖의 ( ) 를 [ ] 로 바꾸고 # 주석을 지워 JSON 으로 읽어요
  $sb = New-Object Text.StringBuilder; $depth = 0; $str = $false; $esc = $false; $comment = $false
  foreach ($ch in $text.ToCharArray()) {
    if ($comment) { if ($ch -eq "`n") { $comment = $false } else { continue } }
    if ($str) {
      [void]$sb.Append($ch)
      if ($esc) { $esc = $false } elseif ($ch -eq '\') { $esc = $true } elseif ($ch -eq '"') { $str = $false }
      continue
    }
    if ($ch -eq '"') { $str = $true; [void]$sb.Append($ch) }
    elseif ($ch -eq '#') { $comment = $true }
    elseif ($ch -eq '(' -or $ch -eq '[') { $depth++; [void]$sb.Append('[') }
    elseif ($ch -eq ')' -or $ch -eq ']') { $depth--; [void]$sb.Append(']'); if ($depth -eq 0) { break } }
    else { [void]$sb.Append($ch) }
  }
  $sb.ToString() | ConvertFrom-Json
}

# 보기가 정해진 빈칸 문제: "키:묶음번호" → 고를 말
$banks = @{
  'ba:1' = '在 到 给 成'; 'quxiang:0' = '进来 进去 回来 回去 出去'; 'yiwen:0' = '什么 谁 哪儿 什么时候'; 'jiucai:0' = '就 才'
  'fuju:0' = '虽然 但是 不但 而且'; 'chule:0' = '还 都'; 'dui:0' = '对 往'; 'yinggai:0' = '应该 该 不得'; 'deliao:0' = '得了 不了'
  'zhiyao:0' = '就 才'; 'zhiyao:1' = '只要 只有'
}
# 단어 배열형 "넣어 만들기" 에 더 주는 단추
$extras = @{ 'shide' = @('是', '的'); 'guo' = @('过'); 'yueyue' = @('越', '越') }
# 원본 해설에 없는 인정 답
$more = @{ '我已经把这件事告诉妈妈了。' = @('妈妈已经把这件事告诉我了。'); '爸爸去过三次香港。' = @('爸爸去过香港三次。'); '请把这本书拿去吧。' = @('请把这本书拿走吧。'); '我是跟张老师学的汉语。' = @('我是跟张老师学汉语的。') }

$count = 0
foreach ($src in '작업도구\lesson03-08\a.py', '작업도구\lesson03-08\b.py') {
  $code = (Read-Utf8 $src) -replace "`r", ''
  foreach ($m in [regex]::Matches($code, '(?m)^t(?=\(10\d,)')) {
    $t = ConvertFrom-Tcall $code.Substring($m.Index + 1)
    $week = $t[0]; $key = $t[2]; $name = $t[3]
    $sets = @()
    for ($k = 0; $k -lt $t.Count - 12; $k++) {
      $p = $t[12 + $k]; $title = $p[0]; $note = $p[1]; $pts = $p[2]
      $items = @(foreach ($line in $p[3]) {
        $f = $line.Split('|'); $a = @($f[1])
        if ($f[2] -match '^([\u4e00-\u9fff，。？]+)도 가능') { $a += $Matches[1] }
        if ($more.ContainsKey($f[1])) { $a += $more[$f[1]] }
        @{ q = $f[0]; a = $a; why = $f[2] }
      })
      $type = 'write'; $grade = 'soft'; $choices = $null; $extra = $null
      $bank = $banks["${key}:$k"]
      $slash = $p[3][0].Split('|')[0].Contains(' / ')
      if ($bank) { $type = 'pick'; $grade = ''; $choices = $bank.Split(' ') }
      elseif ($title -match '답하기') { $grade = 'open' }
      elseif ($slash -and $title -match '순서|배열') { $type = 'order'; $grade = '' }
      elseif ($slash -and $title -match '만들기') { $type = 'order'; $grade = ''; $extra = $extras[$key] }
      elseif ($title -match '고치기|부정형') { $grade = '' }
      $sets += New-Part $title $note $pts $type $items $grade $choices $extra
    }
    Write-Page "lesson$week-$key" "$name 연습문제" ($week - 100) $sets
    $count++
  }
}
"제3~8과 $count 종을 만들었어요"
