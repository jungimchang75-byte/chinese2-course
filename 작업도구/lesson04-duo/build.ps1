# 제4과 심화학습 「多(남짓)」: 슬라이드 PNG + 🔊 음성(Windows Yaoyao) + say.json
# 실행 (PowerShell, 사이트 폴더에서):
#   $env:SITE=(Get-Location).Path; & ([scriptblock]::Create([IO.File]::ReadAllText("$env:SITE\작업도구\lesson04-duo\build.ps1")))
# 그림·음성을 만드는 아래쪽 부분은 lesson02-chengdu/build.ps1 것을 그대로 가져다 써요
$ErrorActionPreference = 'Stop'
$site = $env:SITE
$utf8 = New-Object Text.UTF8Encoding($false)
$png = "$site\files\lesson104-duo-ppt"; $audio = "$site\files\lesson104-duo-audio"
$tmp = Join-Path $env:TEMP 'lesson104duo'
New-Item -ItemType Directory -Force $png, $audio, $tmp | Out-Null
$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1

$css = [regex]::Match([IO.File]::ReadAllText("$site\작업도구\lian\make_slides.py"), '(?s)CSS = """(.*?)"""').Groups[1].Value
$css += @'
.row .l{margin-left:34px;max-width:1100px}.row .r{max-width:420px;font-size:32px}
.row .l .zh{font-size:50px}.row .py{font-size:26px}
.row .l .qa{font-size:42px;line-height:1.4}
'@

function Head($title, $color, $pill) { "<div class='hd $color'><span class='pill $color zh'>$pill</span><h1>$title</h1></div>" }
function Rows($items, $color) {
  $i = 0; $o = ''
  foreach ($it in $items) {
    $top = 172 + $i * 164; $i++
    $main = if ($it[1]) { "<div class='zh'>$($it[0])</div><div class='py'>$($it[1])</div>" } else { "<div class='zh qa'>$($it[0])</div>" }
    $o += "<div class='row $color' style='top:${top}px;height:148px'><div class='l'>$main</div><div class='r'>$($it[2])</div></div>"
  }
  $o
}
function Note($text) { "<div style='position:absolute;left:200px;top:836px;width:1310px;font-size:30px'>$text</div>" }
$pill = '多'
$S = @()

$S += @{ say = @(); body = @"
<div style='position:absolute;left:0;top:0;width:24px;height:900px;background:#c8553d'></div><div style='position:absolute;left:24px;top:0;width:24px;height:900px;background:#2f7d86'></div>
<div style='position:absolute;left:1166px;top:40px;width:420px;height:420px;border-radius:50%;background:#fbebe5'></div><div style='position:absolute;left:1300px;top:430px;width:360px;height:360px;border-radius:50%;background:#e3f1f2'></div>
<div class='zh' style='position:absolute;left:146px;top:180px;font-size:100px;font-weight:700;line-height:1.35'>수량 + 多<br>一个多月</div>
<div style='position:absolute;left:146px;top:490px;font-size:60px;font-weight:700'>~여, ~남짓 — 多의 자리</div>
<div style='position:absolute;left:146px;top:620px;font-size:38px;color:#6b7280'>교양중국어2 · 제4과 · 심화학습</div>
"@ }

$S += @{ say = @('一个多月', '十多个月'); body = (Head '多는 「~여, ~남짓」' '' $pill) + @"
<div class='card' style='position:absolute;left:67px;top:172px;width:1466px;height:176px;font-size:44px;font-weight:700;line-height:1.4;padding-top:22px;padding-bottom:0'>말한 수보다 <span class='red'>조금 더</span> 있음을 나타내요.<br>多는 <span class='red'>자리에 따라</span> 뜻이 달라요.</div>
<div class='zh' style='position:absolute;left:67px;top:364px;width:1466px;text-align:center;font-size:44px;font-weight:700;line-height:1.6'>① 수 + 양사 + <span class='red'>多</span> + 명사　<span style='color:#6b7280'>(1, 2 … 10)</span><br>② 수 + <span class='teal'>多</span> + 양사 + 명사　<span style='color:#6b7280'>(10, 20, 100 …)</span></div>
<div class='card w zh' style='position:absolute;left:67px;top:532px;width:1466px;height:300px;font-size:50px;line-height:1.3;padding:30px 70px'>一个多月<div class='py'>yí ge duō yuè　한 달 남짓</div><div style='height:24px'></div>十多个月<div class='py'>shí duō ge yuè　10여 개월</div></div>
"@ }

$p = @('我学汉语学了一个多月。', '我等了他一个多小时。', '他在北京住了两个多星期。', '这本书八块多钱。')
$S += @{ say = $p; body = (Head '① 양사 뒤 — 수 + 양사 + 多 + 명사' 'teal' $pill) + (Rows @(
  @($p[0], 'Wǒ xué Hànyǔ xuéle yí ge duō yuè.', '한 달 남짓'),
  @($p[1], 'Wǒ děngle tā yí ge duō xiǎoshí.', '한 시간 남짓'),
  @($p[2], 'Tā zài Běijīng zhùle liǎng ge duō xīngqī.', '2주 남짓'),
  @($p[3], 'Zhè běn shū bā kuài duō qián.', '8위안 남짓')) 't') + (Note '多는 <b class=red>양사(个·块)와 명사 사이</b>에! 남는 부분이 <b>한 단위가 안 돼요.</b>') }

$p = @('我学汉语学了十多个月。', '我坐了十多个小时飞机。', '我们班有二十多个学生。', '这本书三十多块钱。')
$S += @{ say = $p; body = (Head '② 수 뒤 — 수 + 多 + 양사 + 명사' '' $pill) + (Rows @(
  @($p[0], 'Wǒ xué Hànyǔ xuéle shí duō ge yuè.', '10여 개월'),
  @($p[1], 'Wǒ zuòle shí duō ge xiǎoshí fēijī.', '10여 시간'),
  @($p[2], 'Wǒmen bān yǒu èrshí duō ge xuésheng.', '20여 명'),
  @($p[3], 'Zhè běn shū sānshí duō kuài qián.', '30여 위안')) '') + (Note '<b class=red>10, 20, 100</b>처럼 <b>0으로 끝나는 수</b>에만 써요. (<b class=zh>✗ 三多个月</b>)') }

$p = @('十多个月', '十个多月', '十多个小时', '十个多小时')
$S += @{ say = $p; body = (Head '10은 두 자리 다 돼요 — 뜻이 달라요' 'gold' $pill) + (Rows @(
  @($p[0], 'shí duō ge yuè', '11, 12 … 개월'),
  @($p[1], 'shí ge duō yuè', '10개월 + 며칠'),
  @($p[2], 'shí duō ge xiǎoshí', '11, 12 … 시간'),
  @($p[3], 'shí ge duō xiǎoshí', '10시간 + 몇 분')) 'g') + (Note '<b class=zh>人·学生</b>처럼 쪼갤 수 없는 것은 <b class=zh>十多个人</b>만 돼요.') }

$p = @('他在中国住了一年多。', '他在中国住了十年多。', '他在中国住了十多年。', '我们走了三天多。')
$S += @{ say = $p; body = (Head '年 · 天은 그 자체가 양사' 'teal' $pill) + (Rows @(
  @($p[0], 'Tā zài Zhōngguó zhùle yì nián duō.', '1년 남짓'),
  @($p[1], 'Tā zài Zhōngguó zhùle shí nián duō.', '10년 + 몇 달'),
  @($p[2], 'Tā zài Zhōngguó zhùle shí duō nián.', '11, 12 … 년'),
  @($p[3], 'Wǒmen zǒule sān tiān duō.', '사흘 남짓')) 't') + (Note '<b class=zh>年·天</b> 앞에는 <b class=zh>个</b>가 없어요. 그래서 <b class=zh>年·天</b> 뒤에 <b class=red>多</b>가 와요.') }

$ok = "<span class='o'>○</span> "; $no = "<span class='x'>✗</span> "; $arrow = "&nbsp; → &nbsp;$ok"
$p = @('一个多小时', '一个多月', '两个多星期', '三十多个学生')
$S += @{ say = $p; body = (Head '多를 명사 뒤에 두면 안 돼요!' '' $pill) + '<style>.row .l{max-width:none;white-space:nowrap}.row .l .qa{font-size:50px}.row .r{font-size:30px}</style>' + (Rows @(
  @("${no}一个小时多$arrow$($p[0])", '', '명사 뒤 ✗'),
  @("${no}一个月多$arrow$($p[1])", '', '명사 뒤 ✗'),
  @("${no}两个星期多$arrow$($p[2])", '', '명사 뒤 ✗'),
  @("${no}三十个多学生$arrow$($p[3])", '', '사람 ✗')) '') + (Note '<b class=zh>小时·月·星期</b>는 명사! 多는 <b class=red>양사 个와 명사 사이</b>에 넣어요.') }

$p = @('你学汉语学了多长时间了？', '你每天睡几个小时？', '你们班有多少个学生？', '你在这儿住了几年了？')
$S += @{ say = $p; body = (Head '묻고 대답하기' 'gold' $pill) + '<style>.row .l{max-width:none}.row .l .qa{font-size:50px}</style>' + (Rows @(
  @($p[0], '', ''),
  @($p[1], '', ''),
  @($p[2], '', ''),
  @($p[3], '', '')) 'g') + (Note '<b class=zh>多</b>를 써서 번갈아 묻고 대답해 보세요.') }

$i = 0
$sum = foreach ($x in @(
  @('', "<b class='zh'>一个多月</b> — 1~9는 양사 뒤에"),
  @('t', "<b class='zh'>十多个月</b>(10여) ≠ <b class='zh'>十个多月</b>(10개월 남짓)"),
  @('g', "<b class='zh'>一年多 · 十年多 · 十多年</b> — 年·天에는 个가 없어요"),
  @('', "<b class='zh'>✗ 一个小时多</b> → <b class='zh'>○ 一个多小时</b>"))) {
  "<div class='card $($x[0])' style='position:absolute;left:67px;top:$(172 + $i * 162)px;width:1466px;height:140px;font-size:50px;display:flex;align-items:center;gap:30px'><span class='tag $($x[0])'>$($i + 1)</span><span>$($x[1])</span></div>"; $i++ }
$S += @{ say = @(); body = (Head '한눈에 정리' '' $pill) + ($sum -join '') }

# ── 공통 부분(그림 찍기·음성 만들기) ──
$base = [IO.File]::ReadAllText("$site\작업도구\lesson02-chengdu\build.ps1")
$tail = $base.Substring($base.IndexOf('# ── 그림 찍기'))
$tail = [regex]::Replace($tail, '(?m)^# 이미 만든 음성은.*\r?\n', '')
$tail = [regex]::Replace($tail, '(?m)^foreach \(\$t in @\(''好极了.*\r?\n', '')
$tail = $tail.Replace("'f{0:d2}'", "'d{0:d2}'").Replace('lesson02-chengdu\say.json', 'lesson04-duo\say.json')
. ([scriptblock]::Create($tail))
