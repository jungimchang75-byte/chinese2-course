# 1과(결과보어·连……都/也) 슬라이드 가운데 중국어가 50px(30pt)보다 작던 쪽을 다시 그려요.
# 원본 HTML(결과보어자료\slides, lian\slides)은 그대로 두고, 여기서 고쳐서 그림만 만들어요.
# 실행: $env:SITE='<사이트 폴더>'; $env:OUT='<그림 둘 폴더>'; & ([scriptblock]::Create([IO.File]::ReadAllText("$env:SITE\작업도구\lesson03-08\restyle-01.ps1")))
$ErrorActionPreference = 'Stop'
$site = $env:SITE; $out = $env:OUT; $utf8 = New-Object Text.UTF8Encoding($false)
$tmp = Join-Path $env:TEMP 'restyle1'; New-Item -ItemType Directory -Force $tmp, $out | Out-Null
$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1

function Sy($id, $t) { "<span class='sy' data-a='$id'>$t</span>" }
# 한 줄에 중국어, 그 아래 작은 글씨
function Line($i, $color, $zh, $sub, $h) { "<div class='row sp $color' style='top:$(172 + $i * ($h + 12))px;height:${h}px'><div class='l'><div class='zh'>$zh</div><div class='py' style='font-size:28px'>$sub</div></div></div>" }
# 오른쪽 뜻을 병음 옆으로 옮겨 중국어가 한 줄에 들어가게
function MoveRight($h) {
  $h = [regex]::Replace($h, "</div></div><div class='r'>(.*?)</div></div>", '　<span style="color:#2b2f3a">$1</span></div></div></div>')
  $h.Replace('font-size:40px;line-height:1.15', 'font-size:50px;line-height:1.15').Replace('</style>', '.row .l{max-width:1340px}.row .py{font-size:26px}</style>')
}
function NewBody($h, $body) { $a = $h.IndexOf('<body>') + 6; $z = $h.IndexOf("<div class='pg'>"); $h.Substring(0, $a) + $body + $h.Substring($z) }
function Head($h) { [regex]::Match($h, "(?s)<body>(<div class='hd.*?</h1></div>)").Groups[1].Value }

$todo = [ordered]@{
  'lesson101-gr'   = @{ dir = '작업도구\결과보어자료\slides'; pages = '04', '05', '08', '11', '12' }
  'lesson101-lian' = @{ dir = '작업도구\lian\slides'; pages = '03', '04', '05', '06', '07', '09' }
}
$report = [ordered]@{}
foreach ($set in $todo.Keys) {
  New-Item -ItemType Directory -Force "$out\$set" | Out-Null
  $rep = [ordered]@{}
  foreach ($no in $todo[$set].pages) {
    $h = [IO.File]::ReadAllText("$site\$($todo[$set].dir)\$no.html", [Text.Encoding]::UTF8)
    switch ("$set $no") {
      'lesson101-gr 04' { $h = [regex]::Replace($h, "(<div class='zh' style='font-size:)40px(;line-height:1.3'>)(.*?)</div>", { param($m) $m.Groups[1].Value + '50px' + $m.Groups[2].Value + $m.Groups[3].Value.Replace(' · ', '<br>') + '</div>' }); $h = $h.Replace('height:640px', 'height:684px') }
      'lesson101-gr 05' {
        $h = $h.Replace("font-size:40px;line-height:1.3", "font-size:50px;line-height:1.3;white-space:nowrap").Replace('height:480px', 'height:470px')
        $a = $h.IndexOf("<div class='card w'"); $z = $h.IndexOf("<div class='pg'>")
        $box = "<div class='card w' style='position:absolute;left:67px;top:656px;width:1466px;height:192px;padding:10px 36px'><div class='zh' style='font-size:50px;line-height:1.3'><b>错</b> 说错 · 听错 · 走错　　<b>见</b> 看见 · 听见<br><b>清楚</b> 听清楚 · 看清楚</div><div style='font-size:26px;color:#6b7280'>错 틀리게 ~하다 &nbsp;·&nbsp; 见 눈에 보이다 · 귀에 들리다 &nbsp;·&nbsp; 清楚 분명하게 ~하다</div></div>"
        $h = $h.Substring(0, $a) + $box + $h.Substring($z)
      }
      'lesson101-gr 08' { $h = $h.Replace('font-size:44px;line-height:1.5', 'font-size:50px;line-height:1.45') }
      'lesson101-gr 11' { $h = $h.Replace('font-size:44px', 'font-size:50px') }
      'lesson101-gr 12' { $h = $h.Replace('font-size:44px', 'font-size:50px') }
      'lesson101-lian 03' { $h = MoveRight $h }
      'lesson101-lian 04' { $h = MoveRight $h }
      'lesson101-lian 06' { $h = MoveRight $h }
      'lesson101-lian 05' {
        $bu = "<span class='tag' style='margin-right:72px;vertical-align:6px'>不</span>"; $mei = "<span class='tag t' style='margin-right:72px;vertical-align:6px'>没</span>"
        $b = (Head $h) +
          (Line 0 '' ($bu + (Sy 'l10' '他平时不爱说话，连在家里都不说话。')) '평소 말이 없어서 집에서도 말을 안 해요. (습관 · 상태 · 능력)' 140) +
          (Line 1 '' ($bu + (Sy 'l11' '他最近对学习没兴趣，连在教室里都不学习。')) '요즘 공부에 흥미가 없어서 교실에서도 공부를 안 해요.' 140) +
          (Line 2 't' ($mei + (Sy 'l12' '早上起晚了，我连早饭都没吃就去上班了。')) '아침에 늦게 일어나서 아침도 못 먹고 출근했어요. (이미 일어난 일)' 140) +
          (Line 3 't' ($mei + (Sy 'l13' '今天太忙了，我连今天的作业都没做。')) '오늘 너무 바빠서 오늘 숙제도 못 했어요.' 140) +
          "<div style='position:absolute;left:67px;top:788px;width:1380px;font-size:30px;line-height:1.45'><b>都/也 바로 뒤에 不 또는 没</b> · 이미 일어난 일은 <b class='teal'>没</b>, 습관·상태는 <b class='red'>不</b><br>认识의 부정은 늘 <b class='red'>不认识</b></div>"
        $h = NewBody $h $b
      }
      'lesson101-lian 07' {
        $b = (Head $h) +
          (Line 0 't' ('这本书很简单，<span style="display:inline-block;width:64px"></span>' + (Sy 'l17' '连刚开始学汉语的学生都看得懂。')) '이 책은 쉬워서 막 배우기 시작한 학생도 알아볼 수 있어요.' 156) +
          (Line 1 't' ('这本书很简单，<span style="display:inline-block;width:64px"></span>' + (Sy 'l18' '连刚开始学汉语的学生也看得懂。')) '都 대신 <b>也</b>를 써도 뜻이 같아요.' 156) +
          (Line 2 '' ("<span class='x'>✗</span> 我连一句汉语不会说。　<span class='o'>○</span> " + (Sy 'l19' '我连一句汉语也不会说。')) '连을 썼다면 <b>都나 也</b>를 꼭 짝으로 써요. (동사구 바로 앞)' 156) +
          (Line 3 'g' (Sy 'l20' '今天特别忙，我连午饭也在办公室吃。') '오늘은 너무 바빠서 점심도 사무실에서 먹었어요. 주어 뒤에 连을 써도 돼요. (我连午饭也……)' 156)
        $h = NewBody $h $b
      }
      'lesson101-lian 09' {
        $h = $h.Replace('height:230px;padding:26px 36px', 'height:240px;padding:14px 30px').Replace('font-size:38px;line-height:1.45', 'font-size:50px;line-height:1.38').Replace('top:664px;width:1466px;height:170px;padding:26px 44px', 'top:678px;width:1466px;height:180px;padding:8px 44px').Replace('gap:22px', 'gap:18px')
      }
    }
    # 🔊 자리와 넘침 검사
    $probe = "<script>setTimeout(function(){var bad=[];document.querySelectorAll('.card').forEach(function(c){if(c.scrollHeight>c.clientHeight+2||c.scrollWidth>c.clientWidth+2)bad.push('card '+c.textContent.slice(0,10))});document.querySelectorAll('.row').forEach(function(x){var z=x.querySelector('.zh'),p=x.querySelector('.py');if(x.scrollHeight>x.clientHeight+2||z.getBoundingClientRect().height>90||z.getBoundingClientRect().right>1520||(p&&p.getBoundingClientRect().height>50))bad.push(z.textContent.slice(0,10))});var r=[],id=[];document.querySelectorAll('.sy').forEach(function(e){var b=e.getClientRects()[0];r.push([Math.round(b.left),Math.round(b.top+b.height/2)]);id.push(e.getAttribute('data-a'))});var q=document.createElement('pre');q.id='res';q.style.display='none';q.textContent=JSON.stringify({r:r,ids:id,bad:bad});document.body.appendChild(q)},600)</script>"
    $p = Join-Path $tmp 'p.html'; [IO.File]::WriteAllText($p, $h.Replace('</body>', "$probe</body>"), $utf8); $url = ([Uri]$p).AbsoluteUri
    $png = "$tmp\p.png"; if (Test-Path $png) { Remove-Item $png }
    foreach ($extra in "`"--screenshot=$png`"", '--dump-dom') {
      $psi = New-Object Diagnostics.ProcessStartInfo
      $psi.FileName = $edge; $psi.UseShellExecute = $false; $psi.RedirectStandardOutput = $true; $psi.RedirectStandardError = $true; $psi.StandardOutputEncoding = [Text.Encoding]::UTF8
      $psi.Arguments = "--headless --disable-gpu `"--user-data-dir=$tmp\profile`" --hide-scrollbars --force-device-scale-factor=1 --window-size=1600,900 --virtual-time-budget=4000 $extra $url"
      $pr = [Diagnostics.Process]::Start($psi); $o = $pr.StandardOutput.ReadToEndAsync(); $null = $pr.StandardError.ReadToEndAsync()
      if (-not $pr.WaitForExit(40000)) { $pr.Kill() }
      $dom = $o.Result
    }
    [IO.File]::Copy($png, "$out\$set\$no.png", $true)
    $rep["$([int]$no)"] = [Net.WebUtility]::HtmlDecode([regex]::Match($dom, '(?s)<pre id="res"[^>]*>(.*?)</pre>').Groups[1].Value)
  }
  $report[$set] = $rep
}
[IO.File]::WriteAllText("$out\rects.json", (ConvertTo-Json -InputObject $report -Depth 4), $utf8)
foreach ($s1 in $report.Keys) { foreach ($n in $report[$s1].Keys) { $o1 = $report[$s1][$n] | ConvertFrom-Json; "$s1 p$n say=$(@($o1.ids) -join ',') bad=$($o1.bad -join ' / ')" } }
