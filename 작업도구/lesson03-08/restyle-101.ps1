# 1과 동량보어·시량보어 슬라이드를 표준 글자 크기(중국어 50px = 30pt)로 다시 그려요.
# 내용은 2026-12-29의 그림을 옮긴 것이에요.
# 실행: $env:SITE='<사이트 폴더>'; $env:OUT='<그림 둘 폴더>'; & ([scriptblock]::Create([IO.File]::ReadAllText("$env:SITE\작업도구\lesson03-08\restyle-101.ps1")))
$ErrorActionPreference = 'Stop'
$site = $env:SITE; $out = $env:OUT; $utf8 = New-Object Text.UTF8Encoding($false)
$tmp = Join-Path $env:TEMP 'restyle101'; New-Item -ItemType Directory -Force $tmp, "$out\lesson101" | Out-Null
$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
$css = [regex]::Match([IO.File]::ReadAllText("$site\작업도구\lian\make_slides.py", [Text.Encoding]::UTF8), '(?s)CSS = """(.*?)"""').Groups[1].Value
$css += "`n.row{border-radius:20px}.row .l{margin-left:34px}.row .l .zh{font-size:50px;line-height:1.15;white-space:nowrap}.row .py{font-size:26px;white-space:nowrap}.row .r{max-width:600px;font-size:32px;word-break:keep-all}.lb{width:300px;font-size:34px;font-weight:700;margin-left:34px;flex:none}.box{position:absolute;left:184px;width:1232px;border:3px solid #c8553d;border-radius:18px;text-align:center}.c{position:absolute;left:67px;width:1466px}.f{font-family:'Microsoft YaHei','Malgun Gothic',sans-serif}"

function Sy($id, $t) { "<span class='sy' data-a='$id'>$t</span>" }
function Head($t, $color, $pill) { $p = if ($pill) { "<span class='pill $color'>$pill</span>" } else { '' }; "<div class='hd $color'>$p<h1 class='f'>$t</h1></div>" }
function Row($top, $h, $color, $left, $right) { "<div class='row $color' style='top:${top}px;height:${h}px'><div class='l'>$left</div><div class='r'>$right</div></div>" }
function ZP($zh, $py) { "<div class='zh'>$zh</div><div class='py'>$py</div>" }
function LRow($top, $h, $color, $label, $zh, $py, $note) {
  "<div class='row $color' style='top:${top}px;height:${h}px;justify-content:flex-start'><div class='lb'>$label</div><div class='l' style='margin-left:0'><div class='zh'>$zh</div><div class='py'>$py$note</div></div></div>"
}
function Concept($title, $color, $hex, $bg, $desc, $formula, $words, $ask, $ko, $ex) {
  $o = (Head $title $color '') + "<div class='c' style='top:160px;font-size:36px'>$desc</div>" +
    "<div class='box f' style='top:228px;height:112px;background:$bg;border-color:$hex;color:$hex;font-size:56px;font-weight:700;line-height:104px'>$formula</div>" +
    "<div class='c zh' style='top:350px;text-align:center;font-size:36px;color:#6b7280'>$words</div>" +
    "<div style='position:absolute;left:184px;top:412px;width:1232px;display:flex;align-items:center;gap:34px'><span class='tag' style='background:$hex'>묻는 말</span><span class='zh' style='font-size:50px;font-weight:700'>$ask</span><span style='margin-left:auto;font-size:32px;color:#6b7280'>$ko</span></div>"
  $i = 0
  foreach ($e in $ex) { $o += "<div class='box' style='top:$(508 + $i * 164)px;height:148px;text-align:left;background:#fff;border-color:$hex;border-width:2px;padding:20px 38px'><div class='zh' style='font-size:50px;line-height:1.3'>$($e[0])</div><div class='py'>$($e[1])</div></div>"; $i++ }
  $o
}
function Drill($title, $color, $bg, $hex, $words, $items) {
  $o = (Head $title $color '') + "<div class='c' style='top:156px;height:76px;background:$bg;border-radius:16px;color:$hex;font-weight:700;font-size:38px;line-height:72px;padding-left:40px'>보기:　<span class='zh' style='font-size:50px'>$words</span></div>"
  $i = 0
  foreach ($t in $items) { $o += "<div class='c zh' style='top:$(240 + $i * 75)px;height:69px;background:#fff;border:2px solid $hex;border-radius:14px;font-size:50px;line-height:62px;padding-left:40px'>$($i + 1). $t</div>"; $i++ }
  $o
}
$red = '#c8553d'; $teal = '#2f7d86'; $gold = '#b5832f'
$P = [ordered]@{}

# 2쪽: 오늘 배울 것
function Part($cls, $hex, $tag, $name, $sub, $ask, $zh, $py, $ko) {
  "<div class='card $cls' style='height:700px;padding:30px 40px'><span class='tag' style='background:$hex'>$tag</span><div style='font-size:64px;font-weight:700;color:$hex;margin-top:18px'>$name</div><div style='font-size:34px;padding:10px 0 24px;border-bottom:2px solid $hex'>$sub</div><div class='zh' style='font-size:50px;font-weight:700;color:$hex;margin-top:26px'>$ask</div><div class='zh' style='font-size:54px;margin-top:40px;white-space:nowrap'>$zh</div><div class='py' style='margin-top:10px'>$py</div><div style='font-size:34px;margin-top:16px'>$ko</div></div>"
}
$P['2'] = (Head '오늘 배울 것' 'gold' 'Part 1 / 2') + "<div class='c' style='top:172px;display:grid;grid-template-columns:1fr 1fr;gap:34px'>" +
  (Part '' $red 'Part 1' '동량보어' '동작의 횟수 — 몇 번?' '几次？ 几遍？' (Sy 'a01' '我去过两次中国。') 'Wǒ qùguo liǎng cì Zhōngguó.' '저는 중국에 두 번 가 봤어요.') +
  (Part 't' $teal 'Part 2' '시량보어' '시간의 길이 — 얼마 동안?' '几个小时？ 多长时间？' (Sy 'a02' '我每天睡八个小时。') 'Wǒ měitiān shuì bā ge xiǎoshí.' '저는 매일 여덟 시간 자요.') + '</div>'

$P['4'] = Concept '뜻과 형식' '' $red '#fbebe5' '동작이 몇 번 일어났는지를 동사 뒤에 말해요.' '동사 + 수사 + 양사' '次 · 遍 · 趟 · 下' '几次？ 几遍？' '(몇 번?)' @(
  @((Sy 'a03' '你一个星期运动几次？'), 'Nǐ yí ge xīngqī yùndòng jǐ cì?'), @((Sy 'a04' '我一个星期运动三次。'), 'Wǒ yí ge xīngqī yùndòng sān cì.'))

$o = Head '이렇게 물어봐요' '' ''
$i = 0
foreach ($r in @(@('a05', '你一天吃几次饭？', 'Nǐ yì tiān chī jǐ cì fàn?', '하루에 밥을 몇 번 먹어요?'), @('a06', '你一个月看几次电影？', 'Nǐ yí ge yuè kàn jǐ cì diànyǐng?', '한 달에 영화를 몇 번 봐요?'), @('a07', '你一年旅行几次？', 'Nǐ yì nián lǚxíng jǐ cì?', '1년에 여행을 몇 번 가요?'), @('a08', '你一个星期打几次工？', 'Nǐ yí ge xīngqī dǎ jǐ cì gōng?', '일주일에 아르바이트를 몇 번 해요?'))) {
  $o += Row (172 + $i * 164) 148 '' (ZP (Sy $r[0] $r[1]) $r[2]) $r[3]; $i++ }
$P['5'] = $o

$o = Head '次 · 遍 · 趟 · 下' '' ''
$i = 0
foreach ($r in @(@('次', '일이 일어난 횟수. 가장 넓게 씀', 'a01', '我去过两次中国。', 'Wǒ qùguo liǎng cì Zhōngguó.'), @('遍', '처음부터 끝까지 한 번', 'a09', '这篇课文我读了三遍。', 'Zhè piān kèwén wǒ dú le sān biàn.'), @('趟', '갔다 오는 왕복 한 번', 'a10', '我去了一趟图书馆。', 'Wǒ qù le yí tàng túshūguǎn.'), @('下', '짧고 가벼운 시도', 'a11', '请等一下。', 'Qǐng děng yíxià.'))) {
  $o += "<div class='row $(if ($i % 2) { '' } else { 't' })' style='top:$(172 + $i * 164)px;height:148px;justify-content:flex-start;background:$(if ($i % 2) { '#fbebe5' } else { '#fff' });border-color:$red'><div class='zh' style='width:110px;flex:none;font-size:64px;font-weight:700;color:$red'>$($r[0])</div><div style='width:520px;flex:none;font-size:32px;word-break:keep-all'>$($r[1])</div><div class='l' style='margin-left:0'>$(ZP (Sy $r[2] $r[3]) $r[4])</div></div>"; $i++ }
$P['6'] = $o

$P['7'] = (Head '목적어가 있을 때의 어순' '' '') +
  (LRow 172 180 '' "일반 명사<div style='font-size:26px;font-weight:400;word-break:keep-all'>동사+횟수+명사</div>" (Sy 'a12' '我一个月看三次电影。') 'Wǒ yí ge yuè kàn sān cì diànyǐng.' '') +
  (LRow 368 180 '' "인칭대명사<div style='font-size:26px;font-weight:400;word-break:keep-all'>동사+대명사+횟수</div>" (Sy 'a13' '我找过他两次。') 'Wǒ zhǎoguo tā liǎng cì.' '') +
  "<div class='row' style='top:564px;height:260px;justify-content:flex-start'><div class='lb'>장소<div style='font-size:26px;font-weight:400;word-break:keep-all'>횟수 앞·뒤 모두 가능</div></div><div class='l' style='margin-left:0'>$(ZP (Sy 'a14' '我去过两次北京。') 'Wǒ qùguo liǎng cì Běijīng.')<div style='height:18px'></div>$(ZP '我去过北京两次。' 'Wǒ qùguo Běijīng liǎng cì.')</div></div>"

$P['8'] = (Head '함께 알아 둘 것' '' '') + "<div class='c' style='top:168px;font-size:40px'><span class='zh'>过</span>(경험)는 동사 바로 뒤에 붙이고, 횟수는 그 다음에 써요.</div>" +
  "<div class='box f' style='top:264px;height:140px;background:#fbebe5;color:$red;font-size:62px;font-weight:700;line-height:130px'>동사 + 过 + 횟수</div>" +
  "<div class='box' style='top:482px;height:156px;text-align:left;background:#fff;border-width:2px;padding:24px 38px'><div class='zh' style='font-size:54px;line-height:1.3'>$(Sy 'a15' '你去过几次中国？')</div><div class='py'>Nǐ qùguo jǐ cì Zhōngguó?</div></div>"

$P['9'] = Drill '연습 A. 알맞은 양사 넣기' '' '#fbebe5' $red '次 · 遍 · 趟 · 下' @('这篇课文我读了三____，还是不太熟。', '我一个星期去两____图书馆。', '请你等一____，我马上来。', '我昨天去了一____银行。', '老师，请再说一____。', '你去过几____中国？', '你一个月看几____电影？', '我们休息一____吧。')

$P['11'] = Concept '뜻과 형식' 'teal' $teal '#e3f1f2' '동작이 얼마나 오래 이어졌는지를 동사 뒤에 말해요.' '동사 + 수사 + 시간 단어' '个小时 · 天 · 年 · 分钟 …' '几个小时？ 多长时间？ 多久？' '(얼마 동안?)' @(
  @((Sy 'a16' '你每天睡几个小时？'), 'Nǐ měitiān shuì jǐ ge xiǎoshí?'), @((Sy 'a02' '我每天睡八个小时。'), 'Wǒ měitiān shuì bā ge xiǎoshí.'))

$o = Head '이렇게 물어봐요' 'teal' ''
$i = 0
foreach ($r in @(@('a17', '你每天学习几个小时/钟头？', 'Nǐ měitiān xuéxí jǐ ge xiǎoshí / zhōngtóu?', '매일 몇 시간 공부해요?'), @('a18', '你每天看视频看多长时间？', 'Nǐ měitiān kàn shìpín kàn duō cháng shíjiān?', '매일 영상을 얼마나 오래 봐요?'), @('a19', '你每天坐多长时间(的)车？', 'Nǐ měitiān zuò duō cháng shíjiān (de) chē?', '매일 차를 얼마나 오래 타요?'), @('a20', '你每天走多长时间的路？', 'Nǐ měitiān zǒu duō cháng shíjiān de lù?', '매일 얼마나 오래 걸어요?'))) {
  $o += Row (172 + $i * 164) 148 't' (ZP (Sy $r[0] $r[1]) $r[2]) $r[3]; $i++ }
$P['12'] = $o

$o = Head '시간 단어' 'teal' ''
$i = 0
foreach ($r in @(@('1시간 / 2시간', '一个小时(钟头) / 两个小时(钟头)', 'yí ge xiǎoshí (zhōngtóu) / liǎng ge xiǎoshí (zhōngtóu)'), @('10분', '十分钟', 'shí fēnzhōng'), @('하루, 이틀', '一天 / 两天', 'yì tiān / liǎng tiān'), @('1주일 / 2주일', '一个星期 / 两个星期', 'yí ge xīngqī / liǎng ge xīngqī'), @('1개월 / 2개월', '一个月 / 两个月', 'yí ge yuè / liǎng ge yuè'), @('1년 / 2년', '一年 / 两年', 'yì nián / liǎng nián'))) {
  $o += LRow (164 + $i * 115) 105 't' $r[0] $r[1] $r[2] ''; $i++ }
$P['13'] = $o

function Kind($title, $big, $ex) { "<div class='card t' style='height:440px;text-align:center;padding:36px 20px'><div style='font-size:42px;font-weight:700;color:$teal'>$title</div><div class='zh' style='font-size:76px;font-weight:700;margin-top:36px;white-space:nowrap'>$big</div><div class='zh' style='font-size:50px;color:#4b5261;margin-top:36px;line-height:1.35'>$ex</div></div>" }
$P['14'] = (Head '个를 붙일까, 말까?' 'teal' '') + "<div class='c' style='top:168px;display:grid;grid-template-columns:1fr 1fr;gap:34px'>" +
  (Kind '个를 붙이는 말' '小时 • 星期 • 月' '一个小时 · 一个星期<br>一个月') + (Kind '个를 붙이지 않는 말' '天 • 年 • 分钟' '两天 · 三年 · 十分钟') + '</div>' +
  "<div class='c' style='top:628px;height:220px;background:#fcf1dd;border-radius:18px;padding:16px 40px;font-size:32px'>시점은 길이가 아니에요:<div class='zh' style='font-size:50px;line-height:1.35'>两点<span style='font-size:30px'>(2시)</span> ≠ 两个小时<span style='font-size:30px'>(2시간)</span><br>星期一<span style='font-size:30px'>(월요일)</span> ≠ 一个星期<span style='font-size:30px'>(일주일)</span></div></div>"

$P['15'] = (Head '목적어가 있을 때의 어순' 'teal' '') +
  (LRow 172 200 't' "일반 명사<div style='font-size:26px;font-weight:400;word-break:keep-all'>동사+시량+(的)+명사</div>" (Sy 'a21' '我学了两年(的)汉语。') 'Wǒ xué le liǎng nián (de) Hànyǔ.' '') +
  (LRow 390 200 't' "일반 명사<div style='font-size:26px;font-weight:400;word-break:keep-all'>목적어+동사 반복+시량</div>" (Sy 'a22' '我学汉语学了两年。') 'Wǒ xué Hànyǔ xué le liǎng nián.' '') +
  (LRow 608 200 't' "인칭대명사<div style='font-size:26px;font-weight:400;word-break:keep-all'>동사+대명사+시량</div>" (Sy 'a23' '我等了他一个小时。') 'Wǒ děng le tā yí ge xiǎoshí.' '')

$P['16'] = Drill '연습 A. 알맞은 시간 단어 넣기' 'teal' '#e3f1f2' $teal '个小时 · 天 · 年 · 分钟 · 个月' @('他每天睡八____。', '我感冒了三____，现在好多了。', '我学汉语学了半____了。', '我昨天等了他二十____。', '这个手机我用了两____。', '我每天走十____去学校。', '她来中国三____了。', '我们上课上了两____。')

$td = "border-bottom:2px solid #eadfcf;padding:0 20px"
$rows = ''
$i = 0
foreach ($n in '看视频', '打工 또는 学习', '睡觉') { $rows += "<tr style='height:74px;background:$(if ($i % 2) { '#fff' } else { '#fcf1dd' })'><td class='f' style='$td;font-weight:700'>$n</td><td style='$td'></td><td style='$td'></td><td style='$td'></td></tr>"; $i++ }
$P['17'] = (Head '나의 일주일' 'gold' '마무리') + "<table class='c' style='top:164px;border-collapse:collapse;font-size:34px'><tr style='height:64px;background:$gold;color:#fff;font-weight:700'><td style='width:300px;padding:0 20px'>활동</td><td style='width:300px;padding:0 20px'>일주일에 몇 번</td><td style='width:280px;padding:0 20px'>한 번에 얼마나</td><td style='padding:0 20px'>문장</td></tr><tr style='height:74px;background:#fff'><td class='f' style='$td;font-weight:700'>运动 (예)</td><td style='$td'>3번</td><td style='$td'>1시간</td><td style='$td;color:#6b7280'>아래 예문</td></tr>$rows</table>" +
  "<div class='c' style='top:548px;height:176px;background:#fff;border:2px solid #eadfcf;border-radius:18px;padding:14px 40px'><div style='font-size:28px;color:#6b7280'>예문</div><div class='zh' style='font-size:50px;line-height:1.3'>$(Sy 'a24' '我一个星期运动三次，每次运动一个小时。')</div></div>" +
  "<div class='c' style='top:738px;height:112px;background:#fcf1dd;border-radius:18px;padding-left:40px;font-size:34px;line-height:100px'>1분 말하기: <span class='zh' style='font-size:50px'>我的一个星期</span> — 동량보어 3번, 시량보어 3번 이상</div>"

$probe = "<script>setTimeout(function(){var bad=[];document.querySelectorAll('.card,.box,.c,.row').forEach(function(c){if(c.scrollHeight>c.clientHeight+3||c.scrollWidth>c.clientWidth+3)bad.push(c.textContent.slice(0,10))});document.querySelectorAll('.row').forEach(function(x){var a=x.querySelector('.zh'),r=x.querySelector('.r');if(a&&r&&a.getBoundingClientRect().right>r.getBoundingClientRect().left-10)bad.push('overlap')});var r=[],id=[];document.querySelectorAll('.sy').forEach(function(e){var b=e.getClientRects()[0];r.push([Math.round(b.left),Math.round(b.top+b.height/2)]);id.push(e.getAttribute('data-a'))});var q=document.createElement('pre');q.id='res';q.style.display='none';q.textContent=JSON.stringify({r:r,ids:id,bad:bad});document.body.appendChild(q)},600)</script>"
$rep = [ordered]@{}
foreach ($no in $P.Keys) {
  $html = "<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><style>$css</style></head><body>$($P[$no])<div class='pg'>$no</div>$probe</body></html>"
  $p1 = Join-Path $tmp 'p.html'; [IO.File]::WriteAllText($p1, $html, $utf8); $url = ([Uri]$p1).AbsoluteUri
  $png = "$tmp\p.png"; if (Test-Path $png) { Remove-Item $png }
  foreach ($extra in "`"--screenshot=$png`"", '--dump-dom') {
    $psi = New-Object Diagnostics.ProcessStartInfo
    $psi.FileName = $edge; $psi.UseShellExecute = $false; $psi.RedirectStandardOutput = $true; $psi.RedirectStandardError = $true; $psi.StandardOutputEncoding = [Text.Encoding]::UTF8
    $psi.Arguments = "--headless --disable-gpu `"--user-data-dir=$tmp\profile`" --hide-scrollbars --force-device-scale-factor=1 --window-size=1600,900 --virtual-time-budget=4000 $extra $url"
    $pr = [Diagnostics.Process]::Start($psi); $o = $pr.StandardOutput.ReadToEndAsync(); $null = $pr.StandardError.ReadToEndAsync()
    if (-not $pr.WaitForExit(40000)) { $pr.Kill() }
    $dom = $o.Result
  }
  [IO.File]::Copy($png, ("$out\lesson101\{0:d2}.png" -f [int]$no), $true)
  $rep[$no] = [Net.WebUtility]::HtmlDecode([regex]::Match($dom, '(?s)<pre id="res"[^>]*>(.*?)</pre>').Groups[1].Value)
}
[IO.File]::WriteAllText("$out\rects101.json", (ConvertTo-Json -InputObject $rep -Depth 4), $utf8)
foreach ($n in $rep.Keys) { $o1 = $rep[$n] | ConvertFrom-Json; "p$n say=$(@($o1.ids) -join ',') bad=$($o1.bad -join ' / ')" }
