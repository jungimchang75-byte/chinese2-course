# 제4과 심화학습 「정도보어」: 슬라이드 PNG + 🔊 음성(Windows Yaoyao) + say.json
# 실행 (PowerShell, 사이트 폴더에서):
#   $env:SITE=(Get-Location).Path; & ([scriptblock]::Create([IO.File]::ReadAllText("$env:SITE\작업도구\lesson02-chengdu\build.ps1")))
$ErrorActionPreference = 'Stop'
$site = $env:SITE
$utf8 = New-Object Text.UTF8Encoding($false)
$png = "$site\files\lesson102-chengdu-ppt"; $audio = "$site\files\lesson102-chengdu-audio"
$tmp = Join-Path $env:TEMP 'lesson102cd'
New-Item -ItemType Directory -Force $png, $audio, $tmp | Out-Null
$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1

$css = [regex]::Match([IO.File]::ReadAllText("$site\작업도구\lian\make_slides.py"), '(?s)CSS = """(.*?)"""').Groups[1].Value
$css += @'
.row .l{margin-left:34px;max-width:1100px}.row .r{max-width:420px;font-size:32px}
.row .l .zh{font-size:50px}.row .py{font-size:26px}
.row .l .qa{font-size:42px;line-height:1.4}
'@

function Head($title, $color, $pill) { "<div class='hd $color'><span class='pill $color zh'>$pill</span><h1>$title</h1></div>" }
# 카드 4장: 각 항목 = @(본문, 병음(없으면 ''), 오른쪽 표시, 🔊 문장)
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
$pill = '정도보어'
$S = @()   # @{ body; say = @(문장…) }
function W($text) { "<div style='position:absolute;left:67px;top:868px;width:1420px;font-size:22px;color:#6b7280;white-space:nowrap'>$text</div>" }
$wYao = '<b class=zh>* 要命</b> yàomìng 죽을 지경이다 [HSK7-9]'
$wBu = '<b class=zh>* 不得了</b> bùdéliǎo (정도가) 심하다 [HSK5]'
$wHuang = '<b class=zh>* 慌</b> huāng 견디기 힘들 만큼 ~하다 [HSK7-9]'
$wSi = '<b class=zh>* 死</b> sǐ 죽다 [HSK4]'
$gap = '　　'
function Note($text) { "<div style='position:absolute;left:200px;top:820px;width:1310px;font-size:30px'>$text</div>" }

$S += @{ say = @(); body = @"
<div style='position:absolute;left:0;top:0;width:24px;height:900px;background:#c8553d'></div><div style='position:absolute;left:24px;top:0;width:24px;height:900px;background:#2f7d86'></div>
<div style='position:absolute;left:1166px;top:40px;width:420px;height:420px;border-radius:50%;background:#fbebe5'></div><div style='position:absolute;left:1300px;top:430px;width:360px;height:360px;border-radius:50%;background:#e3f1f2'></div>
<div class='zh' style='position:absolute;left:146px;top:180px;font-size:100px;font-weight:700;line-height:1.35'>정도보어<br>热得要命！</div>
<div style='position:absolute;left:146px;top:490px;font-size:60px;font-weight:700'>몹시 ~해요 — 정도를 나타내는 말</div>
<div style='position:absolute;left:146px;top:620px;font-size:38px;color:#6b7280'>교양중국어2 · 제4과 · 심화학습</div>
"@ }

$S += @{ say = @('好极了！', '热得要命。'); body = (Head '얼마나 ~한지를 뒤에서 말해요' '' $pill) + @"
<div class='card' style='position:absolute;left:67px;top:172px;width:1466px;height:200px;font-size:46px;font-weight:700;line-height:1.45'>형용사나 마음을 나타내는 동사 <span class='red'>뒤에</span> 써서<br><span class='red'>정도가 아주 심함</span>을 나타내요.</div>
<div class='zh' style='position:absolute;left:67px;top:388px;width:1466px;text-align:center;font-size:42px;font-weight:700;line-height:1.5'>① 형용사·동사 + <span class='red'>极了 / 死了 / 坏了</span><br>② 형용사·동사 + <span class='teal'>得</span> + <span class='red'>很 / 要命 / 不得了 / 慌</span></div>
<div class='card w zh' style='position:absolute;left:67px;top:532px;width:1466px;height:300px;font-size:50px;line-height:1.3;padding:30px 70px'>好极了！<div class='py'>Hǎo jí le!　정말 좋아요!</div><div style='height:24px'></div>热得要命。<div class='py'>Rè de yàomìng.　더워 죽겠어요.</div></div>
"@ + (W "$wYao$gap$wBu$gap$wHuang") }

$p = @('这个办法好极了！', '走了一天，我累死了。', '快喝点儿水吧，你一定渴坏了。', '这个电影有意思极了。')
$S += @{ say = $p; body = (Head '得 없이 — 极了 · 死了 · 坏了' 'teal' $pill) + (Rows @(
  @($p[0], 'Zhège bànfǎ hǎo jí le!', '极了'),
  @($p[1], 'Zǒule yì tiān, wǒ lèi sǐ le.', '死了'),
  @($p[2], 'Kuài hē diǎnr shuǐ ba, nǐ yídìng kě huài le.', '坏了'),
  @($p[3], 'Zhège diànyǐng yǒu yìsi jí le.', '极了')) 't') + (Note '<b class=red>了</b>까지 한 덩어리예요. <b class=zh>死了·坏了</b>는 말할 때 많이 써요.') + (W $wSi) }

$p = @('我最近忙得很。', '他的汉语好得很。', '今天热得要命。', '我的头疼得要命。')
$S += @{ say = $p; body = (Head '得很 · 得要命' '' $pill) + (Rows @(
  @($p[0], 'Wǒ zuìjìn máng de hěn.', '아주'),
  @($p[1], 'Tā de Hànyǔ hǎo de hěn.', '아주'),
  @($p[2], 'Jīntiān rè de yàomìng.', '죽을 지경'),
  @($p[3], 'Wǒ de tóu téng de yàomìng.', '죽을 지경')) '') + (Note '<b class=zh>得很</b> 뒤에는 <b class=red>了</b>를 붙이지 않아요.') + (W $wYao) }

$p = @('他高兴得不得了。', '妹妹爱这只小狗爱得不得了。', '我没吃早饭，现在饿得慌。', '站了一天，腿累得慌。')
$S += @{ say = $p; body = (Head '得不得了 · 得慌' 'gold' $pill) + (Rows @(
  @($p[0], 'Tā gāoxìng de bùdéliǎo.', '아주 심함'),
  @($p[1], 'Mèimei ài zhè zhī xiǎogǒu ài de bùdéliǎo.', '아주 심함'),
  @($p[2], 'Wǒ méi chī zǎofàn, xiànzài è de huang.', '괴로움'),
  @($p[3], 'Zhànle yì tiān, tuǐ lèi de huang.', '괴로움')) 'g') + (Note '목적어가 있으면 동사를 한 번 더! <b class=red>得慌</b>은 불편한 느낌에만 써요.') + (W "$wBu$gap$wHuang") }

$ok = "<span class='o'>○</span> "; $no = "<span class='x'>✗</span> "; $arrow = "&nbsp; → &nbsp;$ok"
$p = @('今天热极了。', '我累死了。', '我最近忙得很。', '这个菜好吃得很。')
$S += @{ say = $p; body = (Head '헷갈리지 않기' 'teal' $pill) + '<style>.row .l{max-width:none;white-space:nowrap}.row .l .qa{font-size:50px}.row .r{font-size:30px}</style>' + (Rows @(
  @("${no}今天很热极了。$arrow$($p[0])", '', '很 ✗'),
  @("${no}我累得死了。$arrow$($p[1])", '', '得 ✗'),
  @("${no}我最近忙得很了。$arrow$($p[2])", '', '了 ✗'),
  @("${no}这个菜很好吃得很。$arrow$($p[3])", '', '很 ✗')) 't') + (Note '정도보어를 쓸 때는 앞에 <b class=zh>很·非常·太</b>를 함께 쓰지 않아요.') }

$p = @('今天天气怎么样？', '你最近忙不忙？', '走了这么多路，你累不累？', '听说明天放假，你高兴吗？')
$S += @{ say = $p; body = (Head '묻고 대답하기' 'gold' $pill) + '<style>.row .l{max-width:none}.row .l .qa{font-size:50px}</style>' + (Rows @(
  @($p[0], '', ''),
  @($p[1], '', ''),
  @($p[2], '', ''),
  @($p[3], '', '')) 'g') + (Note '정도보어를 써서 번갈아 묻고 대답해 보세요.') }

$i = 0
$sum = foreach ($x in @(
  @('', "<b class='zh'>极了 · 死了 · 坏了</b>는 得 없이 바로 붙여요"),
  @('t', "<b class='zh'>得很 · 得要命 · 得不得了</b>는 得를 써요"),
  @('g', "<b class='zh'>得慌</b>은 괴롭거나 불편할 때만"),
  @('', "앞에 <b class='zh'>很 · 非常 · 太</b>를 쓰지 않아요"))) {
  "<div class='card $($x[0])' style='position:absolute;left:67px;top:$(172 + $i * 162)px;width:1466px;height:140px;font-size:50px;display:flex;align-items:center;gap:30px'><span class='tag $($x[0])'>$($i + 1)</span><span>$($x[1])</span></div>"; $i++ }
$S += @{ say = @(); body = (Head '한눈에 정리' '' $pill) + ($sum -join '') }

# ── 그림 찍기 + 🔊 자리 재기 ──
$js = @'
<script>document.fonts.ready.then(function(){var want=__WANT__,s='',m=[],w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT),n;
while(n=w.nextNode()){if(n.parentNode.tagName==='SCRIPT')continue;for(var i=0;i<n.data.length;i++){if(!/\s/.test(n.data[i])){s+=n.data[i];m.push([n,i]);}}}
var out=want.map(function(t){var k=s.indexOf(t.replace(/\s/g,''));if(k<0)return null;var r=document.createRange();r.setStart(m[k][0],m[k][1]);r.setEnd(m[k][0],m[k][1]+1);var b=r.getBoundingClientRect();return [Math.round(b.left),Math.round(b.top+b.height/2)];});
var p=document.createElement('pre');p.id='rects';p.style.display='none';p.textContent=JSON.stringify(out);document.body.appendChild(p);});</script>
'@
function Invoke-Edge($extra, $url) {
  $psi = New-Object Diagnostics.ProcessStartInfo
  $psi.FileName = $edge; $psi.UseShellExecute = $false; $psi.RedirectStandardOutput = $true; $psi.RedirectStandardError = $true; $psi.StandardOutputEncoding = [Text.Encoding]::UTF8
  $psi.Arguments = "--headless --disable-gpu `"--user-data-dir=$tmp\profile`" --hide-scrollbars --force-device-scale-factor=1 --window-size=1600,900 --virtual-time-budget=4000 $extra $url"
  $pr = [Diagnostics.Process]::Start($psi); $o = $pr.StandardOutput.ReadToEndAsync(); $null = $pr.StandardError.ReadToEndAsync()
  if (-not $pr.WaitForExit(40000)) { $pr.Kill() }
  $o.Result
}
# 이미 만든 음성은 번호를 고정해요(문장을 바꿔도 번호가 밀리지 않게). 새 문장은 f21부터.
$names = [ordered]@{}; $say = [ordered]@{}
foreach ($t in @('好极了！', '热得要命。', '这个办法好极了！', '走了一天，我累死了。', '快喝点儿水吧，你一定渴坏了。', '这个电影有意思极了。', '我最近忙得很。', '他的汉语好得很。', '今天热得要命。', '我的头疼得要命。', '他高兴得不得了。', '妹妹爱这只小狗爱得不得了。', '我没吃早饭，现在饿得慌。', '站了一天，腿累得慌。', '今天热极了。', '这个菜好吃得很。', '今天天气怎么样？', '你最近忙不忙？', '走了这么多路，你累不累？', '听说明天放假，你高兴吗？')) { $names[$t] = 'f{0:d2}' -f ($names.Count + 1) }
for ($n = 1; $n -le $S.Count; $n++) {
  $want = @($S[$n - 1].say); $pg = if ($n -gt 1) { "<div class='pg'>$n</div>" } else { '' }
  $wantJson = if ($want.Count) { ConvertTo-Json -InputObject $want -Compress } else { '[]' }
  $html = "<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><style>$css</style></head><body>$($S[$n-1].body)$pg$($js.Replace('__WANT__', $wantJson))</body></html>"
  $h = Join-Path $tmp ('{0:d2}.html' -f $n); [IO.File]::WriteAllText($h, $html, $utf8)
  $url = ([Uri]$h).AbsoluteUri
  $out = "$tmp\{0:d2}.png" -f $n; if (Test-Path $out) { Remove-Item $out }
  $null = Invoke-Edge "`"--screenshot=$out`"" $url
  if (-not (Test-Path $out)) { throw "그림을 만들지 못했어요: $n" }
  Copy-Item $out ("$png\{0:d2}.png" -f $n) -Force
  if ($want.Count) {
    $dom = Invoke-Edge '--dump-dom' $url
    $rects = [Net.WebUtility]::HtmlDecode([regex]::Match($dom, '(?s)<pre id="rects"[^>]*>(.*?)</pre>').Groups[1].Value) | ConvertFrom-Json
    $list = @()
    for ($k = 0; $k -lt $want.Count; $k++) {
      if (-not $rects[$k]) { throw "문장을 못 찾음: $n $($want[$k])" }
      if (-not $names.Contains($want[$k])) { $names[$want[$k]] = 'f{0:d2}' -f ($names.Count + 1) }
      $list += , @($rects[$k][0], $rects[$k][1], $names[$want[$k]])
    }
    $say["$n"] = $list
  }
}

# ── 음성 (Windows 중국어 음성 → mp3) ──
Add-Type -AssemblyName System.Runtime.WindowsRuntime
$null = [Windows.Media.SpeechSynthesis.SpeechSynthesizer, Windows.Media, ContentType = WindowsRuntime]
$null = [Windows.Storage.StorageFile, Windows.Storage, ContentType = WindowsRuntime]
$null = [Windows.Media.Transcoding.MediaTranscoder, Windows.Media, ContentType = WindowsRuntime]
$null = [Windows.Media.MediaProperties.MediaEncodingProfile, Windows.Media, ContentType = WindowsRuntime]
$ext = [System.WindowsRuntimeSystemExtensions].GetMethods()
$mOp = ($ext | Where-Object { $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' })[0]
$mProg = ($ext | Where-Object { $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncActionWithProgress`1' })[0]
function Wait-Op($op, $type) { $t = $mOp.MakeGenericMethod($type).Invoke($null, @($op)); $t.Wait(); $t.Result }
$syn = New-Object Windows.Media.SpeechSynthesis.SpeechSynthesizer
$syn.Voice = [Windows.Media.SpeechSynthesis.SpeechSynthesizer]::AllVoices | Where-Object DisplayName -eq 'Microsoft Yaoyao'
$folder = Wait-Op ([Windows.Storage.StorageFolder]::GetFolderFromPathAsync($tmp)) ([Windows.Storage.StorageFolder])
foreach ($text in $names.Keys) {
  $id = $names[$text]
  if (Test-Path -LiteralPath "$audio\$id.mp3") { continue }
  $st = Wait-Op ($syn.SynthesizeTextToStreamAsync($text)) ([Windows.Media.SpeechSynthesis.SpeechSynthesisStream])
  $net = [System.IO.WindowsRuntimeStreamExtensions]::AsStreamForRead($st)
  $fs = [IO.File]::Create("$tmp\$id.wav"); $net.CopyTo($fs); $fs.Close()
  $src = Wait-Op ([Windows.Storage.StorageFile]::GetFileFromPathAsync("$tmp\$id.wav")) ([Windows.Storage.StorageFile])
  $dst = Wait-Op ($folder.CreateFileAsync("$id.mp3", [Windows.Storage.CreationCollisionOption]::ReplaceExisting)) ([Windows.Storage.StorageFile])
  $prof = [Windows.Media.MediaProperties.MediaEncodingProfile]::CreateMp3([Windows.Media.MediaProperties.AudioEncodingQuality]::Medium)
  $tc = New-Object Windows.Media.Transcoding.MediaTranscoder
  $pre = Wait-Op ($tc.PrepareFileTranscodeAsync($src, $dst, $prof)) ([Windows.Media.Transcoding.PrepareTranscodeResult])
  if (-not $pre.CanTranscode) { throw "mp3 변환 실패: $($pre.FailureReason)" }
  $task = $mProg.MakeGenericMethod([double]).Invoke($null, @($pre.TranscodeAsync())); $task.Wait()
  Copy-Item "$tmp\$id.mp3" "$audio\$id.mp3" -Force
}
[IO.File]::WriteAllText("$site\작업도구\lesson02-chengdu\say.json", (ConvertTo-Json -InputObject @{ n = $S.Count; say = $say } -Depth 6 -Compress), $utf8)
"$($S.Count)장, 음성 $($names.Count)개"
