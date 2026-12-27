# 제3과 심화학습 「快(要)……了 · 就(要)……了」: 슬라이드 PNG + 🔊 음성(Windows Yaoyao) + say.json
# 실행 (PowerShell, 사이트 폴더에서):
#   $env:SITE=(Get-Location).Path; & ([scriptblock]::Create([IO.File]::ReadAllText("$env:SITE\작업도구\lesson03-le\build.ps1")))
$ErrorActionPreference = 'Stop'
$site = $env:SITE
$utf8 = New-Object Text.UTF8Encoding($false)
$png = "$site\files\lesson103-le-ppt"; $audio = "$site\files\lesson103-le-audio"
$tmp = Join-Path $env:TEMP 'lesson103le'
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
$pill = '快……了'
$S = @()   # @{ body; say = @(문장…) }

$S += @{ say = @(); body = @"
<div style='position:absolute;left:0;top:0;width:24px;height:900px;background:#c8553d'></div><div style='position:absolute;left:24px;top:0;width:24px;height:900px;background:#2f7d86'></div>
<div style='position:absolute;left:1166px;top:40px;width:420px;height:420px;border-radius:50%;background:#fbebe5'></div><div style='position:absolute;left:1300px;top:430px;width:360px;height:360px;border-radius:50%;background:#e3f1f2'></div>
<div class='zh' style='position:absolute;left:146px;top:180px;font-size:100px;font-weight:700;line-height:1.35'>快(要)……了<br>就(要)……了</div>
<div style='position:absolute;left:146px;top:490px;font-size:60px;font-weight:700'>곧 ~하려 해요 — 임박한 일</div>
<div style='position:absolute;left:146px;top:620px;font-size:38px;color:#6b7280'>교양중국어2 · 제3과 · 심화학습</div>
"@ }

$S += @{ say = @('快下雨了。', '明天就要考试了。'); body = (Head '어떠한 일이 임박했어요' '' $pill) + @"
<div class='card' style='position:absolute;left:67px;top:172px;width:1466px;height:200px;font-size:46px;font-weight:700;line-height:1.45'>어떤 일이나 상황이 <span class='red'>곧 일어나려고 함</span>을 나타내요.<br>문장 끝에는 <span class='red'>了</span>를 붙여요.</div>
<div class='zh' style='position:absolute;left:67px;top:404px;width:1466px;text-align:center;font-size:50px;font-weight:700'>주어 + <span class='red'>快(要) / 就(要)</span> + 동사·형용사 + <span class='teal'>了</span></div>
<div class='card w zh' style='position:absolute;left:67px;top:510px;width:1466px;height:340px;font-size:50px;line-height:1.3;padding:34px 70px'>快下雨了。<div class='py'>Kuài xià yǔ le.　곧 비가 오겠어요.</div><div style='height:30px'></div>明天就要考试了。<div class='py'>Míngtiān jiù yào kǎoshì le.　내일이면 곧 시험이에요.</div></div>
"@ }

$p = @('快下雨了，你出门的时候别忘了带伞。', '电影快要开始了，我们快进去吧。', '快考试了，大家都开始复习了。', '快要下雨了，我们回家吧。')
$S += @{ say = $p; body = (Head '快(要)……了 ① 곧 ~하려 해요' 'teal' $pill) + (Rows @(
  @($p[0], 'Kuài xià yǔ le, nǐ chūmén de shíhou bié wàngle dài sǎn.', '快……了'),
  @($p[1], 'Diànyǐng kuàiyào kāishǐ le, wǒmen kuài jìnqu ba.', '快要……了'),
  @($p[2], 'Kuài kǎoshì le, dàjiā dōu kāishǐ fùxí le.', '快……了'),
  @($p[3], 'Kuàiyào xià yǔ le, wǒmen huí jiā ba.', '快要……了')) 't') + (Note '<b class=zh>快……了</b>와 <b class=zh>快要……了</b>는 뜻이 같아요.') }

$p = @('快过年了，街上人越来越多。', '快十二点了，该睡觉了。', '快放暑假了，孩子们很开心。', '快到冬天了，天气越来越冷。')
$S += @{ say = $p; body = (Head '快(要)……了 ② 때가 다가와요' 'gold' $pill) + (Rows @(
  @($p[0], 'Kuài guònián le, jiē shang rén yuèláiyuè duō.', '명절'),
  @($p[1], "Kuài shí'èr diǎn le, gāi shuìjiào le.", '시각'),
  @($p[2], 'Kuài fàng shǔjià le, háizimen hěn kāixīn.', '방학'),
  @($p[3], 'Kuài dào dōngtiān le, tiānqì yuèláiyuè lěng.', '계절')) 'g') + (Note '<b class=zh>快</b> 뒤에는 <b class=zh>十二点</b>처럼 때를 나타내는 말도 올 수 있어요.') }

$p = @('马上就要考试了，大家都开始紧张起来。', '明天就要出发了，行李都收拾好了吗？', '一会儿就要上课了，快点回教室吧。', '再过十分钟就要下班了，把电脑关一下吧。')
$S += @{ say = $p; body = (Head '시간 말 + 就(要)……了 ①' '' $pill) + (Rows @(
  @($p[0], 'Mǎshàng jiù yào kǎoshì le, dàjiā dōu kāishǐ jǐnzhāng qǐlai.', '马上'),
  @($p[1], 'Míngtiān jiù yào chūfā le, xíngli dōu shōushi hǎo le ma?', '明天'),
  @($p[2], 'Yíhuìr jiù yào shàngkè le, kuài diǎn huí jiàoshì ba.', '一会儿'),
  @($p[3], 'Zài guò shí fēnzhōng jiù yào xiàbān le, bǎ diànnǎo guān yíxià ba.', '再过十分钟')) '') + (Note '앞에 시간을 나타내는 말이 있으면 <b class=red>就(要)……了</b>만 써요.') }

$p = @('今天晚上就要下雨了，别忘了带伞。', '这个月底就要交报告了，时间不多了。', '下个月我就要大学毕业了。', '火车再过十分钟就要开了，我们快上车吧。')
$S += @{ say = $p; body = (Head '시간 말 + 就(要)……了 ②' '' $pill) + (Rows @(
  @($p[0], 'Jīntiān wǎnshang jiù yào xià yǔ le, bié wàngle dài sǎn.', '今天晚上'),
  @($p[1], 'Zhège yuèdǐ jiù yào jiāo bàogào le, shíjiān bù duō le.', '这个月底'),
  @($p[2], 'Xià ge yuè wǒ jiù yào dàxué bìyè le.', '下个月'),
  @($p[3], 'Huǒchē zài guò shí fēnzhōng jiù yào kāi le, wǒmen kuài shàng chē ba.', '再过十分钟')) '') + (Note '<b class=zh>要</b>를 빼고 <b class=zh>就……了</b>만 써도 돼요. (<span class=zh>明天就考试了</span>)') }

$ok = "<span class='o'>○</span> "; $no = "<span class='x'>✗</span> "; $arrow = "&nbsp; → &nbsp;$ok"
$p = @('明天就要考试了。', '下个月我就要毕业了。', '一会儿就要上课了。')
$S += @{ say = $p; body = (Head '快要? 就要? 헷갈리지 않기' 'teal' $pill) + '<style>.row .l{max-width:none;white-space:nowrap}.row .l .qa{font-size:50px}.row .r{font-size:30px}</style>' + (Rows @(
  @("${no}明天快要考试了。$arrow$($p[0])", '', '明天'),
  @("${no}下个月我快要毕业了。$arrow$($p[1])", '', '下个月'),
  @("${no}一会儿快要上课了。$arrow$($p[2])", '', '一会儿'),
  @("${ok}快要考试了。　　${ok}就要考试了。", '', '시간 말 없음')) 't') + (Note '시간 말이 있으면 <b class=red>快要 ✗</b>, 시간 말이 없으면 둘 다 쓸 수 있어요.') }

$p = @('快过年了，你有什么打算？', '后天就要考试了，你复习得怎么样了？', '快下课了吗？', '电影开始了吗？')
$S += @{ say = $p; body = (Head '묻고 대답하기' 'gold' $pill) + '<style>.row .l{max-width:none}.row .l .qa{font-size:50px}</style>' + (Rows @(
  @($p[0], '', ''),
  @($p[1], '', ''),
  @($p[2], '', ''),
  @($p[3], '', '')) 'g') + (Note '번갈아 묻고 대답해 보세요.') }

$i = 0
$sum = foreach ($x in @(
  @('', "곧 일어날 일: <b class='zh'>快(要) / 就(要) …… 了</b>"),
  @('t', "<b class='zh'>快……了</b> 뒤: 동사·형용사, 때 (<span class='zh'>快十二点了</span>)"),
  @('g', "시간 말이 있으면 <b class='zh'>就(要)……了</b>만 (<span class='zh'>明天就要……</span>)"),
  @('', "문장 끝의 <b class='zh'>了</b>를 빠뜨리지 않아요"))) {
  "<div class='card $($x[0])' style='position:absolute;left:67px;top:$(172 + $i * 162)px;width:1466px;height:140px;font-size:50px;display:flex;align-items:center;gap:30px'><span class='tag $($x[0])'>$($i + 1)</span><span>$($x[1])</span></div>"; $i++ }
$S += @{ say = @(); body = (Head '한눈에 정리' '' $pill) + ($sum -join '') }

$p = @('快放假了，你想去哪儿？', '快过生日了，你想要什么礼物？', '考试快到了，你准备好了吗？', '你什么时候大学毕业？')
$marks = '①②③④'
$q = (0..3 | ForEach-Object { "$($marks[$_])　$($p[$_])" }) -join '<br>'
$S += @{ say = $p; body = (Head '짝 활동 — 묻고 답하기' 'teal' '연습') +
  "<div class='card w zh' style='position:absolute;left:67px;top:168px;width:1466px;height:570px;font-size:60px;line-height:2;padding:34px 60px'>$q</div>" +
  "<div class='card w' style='position:absolute;left:67px;top:756px;width:1400px;height:92px;font-size:32px;padding:22px 52px'>번갈아 묻고, <b class='zh'>快(要)……了 · 就(要)……了</b>를 써서 대답해요.</div>" }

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
$names = [ordered]@{}; $say = [ordered]@{}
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
[IO.File]::WriteAllText("$site\작업도구\lesson03-le\say.json", (ConvertTo-Json -InputObject @{ n = $S.Count; say = $say } -Depth 6 -Compress), $utf8)
"$($S.Count)장, 음성 $($names.Count)개"
