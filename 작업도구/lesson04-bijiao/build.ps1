# 제4과 심화학습 「비교문」 5~8쪽 (有/没有 · 跟……一样 · 정리 · 짝 활동): PNG + 🔊 음성 + say.json
# 실행 (PowerShell, 사이트 폴더에서):
#   $env:SITE=(Get-Location).Path; & ([scriptblock]::Create([IO.File]::ReadAllText("$env:SITE\작업도구\lesson04-bijiao\build.ps1")))
$ErrorActionPreference = 'Stop'
$site = $env:SITE
$utf8 = New-Object Text.UTF8Encoding($false)
$png = "$site\files\lesson104-bijiao-ppt"; $audio = "$site\files\lesson104-bijiao-audio"
$tmp = Join-Path $env:TEMP 'lesson104bj'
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
$pill = '비교문'
$S = @(); foreach ($k in 1..4) { $S += @{ skip = $true } }   # 1~4쪽은 그대로
# 위 설명 칸 + 뜻풀이 구조 + 예문 4장
function Top($card, $formula, $color) { "<div class='card' style='position:absolute;left:67px;top:164px;width:1466px;height:74px;font-size:36px;font-weight:700;display:flex;align-items:center'>$card</div><div class='zh' style='position:absolute;left:67px;top:254px;width:1466px;text-align:center;font-size:46px;font-weight:700'>$formula</div>" }
function Cards($items, $color) {
  $i = 0; $o = ''
  foreach ($it in $items) { $top = 332 + $i * 122; $i++; $o += "<div class='row $color' style='top:${top}px;height:112px'><div class='l'><div class='zh'>$($it[0])</div><div class='py'>$($it[1])</div></div><div class='r'>$($it[2])</div></div>" }
  $o
}
function Tip($text) { "<div style='position:absolute;left:200px;top:820px;width:1330px;font-size:27px;line-height:1.35'>$text</div>" }
$tight = '<style>.row .l .zh{line-height:1.25}.row .py{line-height:1.2}.row .r{max-width:520px;font-size:30px}</style>'

$p = @('弟弟有我这么高。', '弟弟没有我这么高。', '汉语没有英语那么难。', '北京有首尔这么冷吗？')
$S += @{ say = $p; body = (Head '有 · 没有 — B만큼' '' $pill) + $tight +
  (Top "<span><span class='red'>B가 기준</span>이에요. A가 B의 정도에 이르면 <b class='zh'>有</b>, 못 미치면 <b class='zh'>没有</b>!</span>" "A + <span class='red'>有 / 没有</span> + B(기준) + <span class='teal'>这么 / 那么</span> + 형용사") +
  (Cards @(
    @($p[0], 'Dìdi yǒu wǒ zhème gāo.', '긍정: 동생은 키가 나만 해요'),
    @($p[1], 'Dìdi méiyǒu wǒ zhème gāo.', '<b class=red>부정</b>: 나만큼 크지 않아요'),
    @($p[2], 'Hànyǔ méiyǒu Yīngyǔ nàme nán.', '<b class=red>부정</b>: 영어만큼 어렵지 않아요'),
    @($p[3], "Běijīng yǒu Shǒu'ěr zhème lěng ma?", '질문: 서울만큼 추워요?')) '') +
  (Tip "가까운 기준은 <b class='zh'>这么</b>, 먼 기준은 <b class='zh'>那么</b>. 부정은 <b class='red zh'>没有</b> (✗ <span class='zh'>不有</span>).<br><span class='zh'>弟弟没有我高。= 我比弟弟高。</span> <b class='zh'>没有</b>는 <b class='zh'>比</b> 문장의 부정으로도 써요.") }

$p = @('我的书跟你的一样。', '我跟妈妈一样高。', '我跟妈妈不一样高。', '韩国跟中国一样大吗？')
$S += @{ say = $p; body = (Head '跟……一样 — 똑같아요' 'teal' $pill) + $tight +
  (Top "<span>A와 B가 <span class='red'>같아요</span>. 뒤에 형용사를 붙이면 <span class='red'>똑같이 ~해요</span>.</span>" "A + <span class='red'>跟</span> + B + <span class='red'>一样</span> + (형용사)") +
  (Cards @(
    @($p[0], 'Wǒ de shū gēn nǐ de yíyàng.', '형용사 없이: 네 것과 같아요'),
    @($p[1], 'Wǒ gēn māma yíyàng gāo.', '형용사: 키가 똑같아요'),
    @($p[2], 'Wǒ gēn māma bù yíyàng gāo.', '<b class=red>부정</b>: 키가 같지 않아요'),
    @($p[3], 'Hánguó gēn Zhōngguó yíyàng dà ma?', '질문: 크기가 같아요?')) 't') +
  (Tip "부정은 <b class='zh'>一样</b> 앞에 <b class='red zh'>不</b>를 써요. <b class='zh'>很·非常</b>은 함께 쓰지 않아요.<br><b class='zh'>跟</b> 대신 <b class='zh'>和</b>를 써도 돼요.　대답: <span class='zh'>不一样大，中国比韩国大得多。</span>") }

$i = 0
$sum = foreach ($x in @(
  @('', "<b class='zh'>A 比 B + 형용사</b>"),
  @('t', "차이는 뒤에: <b class='zh'>两岁 · 一点儿 · 得多</b>"),
  @('g', "<b class='zh'>很</b> 대신 <b class='zh'>更 · 还</b>"),
  @('', "<b class='zh'>A 有 / 没有 B 这么 · 那么</b> ~ (B만큼)"),
  @('t', "<b class='zh'>A 跟 B (不)一样</b> ~ (같다 / 같지 않다)"))) {
  "<div class='card $($x[0])' style='position:absolute;left:67px;top:$(168 + $i * 138)px;width:1466px;height:122px;font-size:48px;display:flex;align-items:center;gap:30px'><span class='tag $($x[0])'>$($i + 1)</span><span>$($x[1])</span></div>"; $i++ }
$S += @{ say = @(); body = (Head '한눈에 정리' '' $pill) + ($sum -join '') }

# 짝 활동 2쪽: 比 · 有/没有 · 跟……一样를 2문제씩 (선생님 요청, 2026-12-29)
function Pair($title, $items, $tip) {
  $marks = '①②③④⑤⑥'; $o = ''
  for ($i = 0; $i -lt 6; $i++) {
    $c = @{ '比' = ''; '有·没有' = 't'; '一样' = 'g' }[$items[$i][1]]
    $o += "<div class='row $c' style='top:$(166 + $i * 108)px;height:100px'><div class='l' style='max-width:none'><div class='zh qa'>$($marks[$i])　$($items[$i][0])</div></div><div class='r zh'>$($items[$i][1])</div></div>"
  }
  "$(Head $title 'teal' '연습')<style>.row .l .qa{font-size:50px;white-space:nowrap}</style>$o<div style='position:absolute;left:200px;top:826px;width:1330px;font-size:28px'>$tip</div>"
}
$items = @(@('你跟你爸爸谁高？', '比'), @('汉语有英语那么难吗？', '有·没有'), @('你做的菜跟你妈妈做的一样好吃吗？', '一样'), @('坐地铁比坐公共汽车方便吗？', '比'), @('首尔有北京这么冷吗？', '有·没有'), @('你的手机跟同学的一样吗？', '一样'))
$S += @{ say = @($items | ForEach-Object { $_[0] }); body = (Pair '짝 활동 ① — 묻고 답하기' $items "오른쪽에 적힌 말을 써서 대답해요.　예: <span class='zh'>我爸爸比我高一点儿。</span>") }
$items = @(@('今天比昨天冷吗？', '比'), @('你的朋友有你这么喜欢运动吗？', '有·没有'), @('你跟你爸爸一样高吗？', '一样'), @('在国内生活比在国外生活方便吗？', '比'), @('你有你妈妈那么会做菜吗？', '有·没有'), @('汉语跟英语一样难学吗？', '一样'))
$S += @{ say = @($items | ForEach-Object { $_[0] }); body = (Pair '짝 활동 ② — 묻고 답하기' $items "오른쪽에 적힌 말을 써서 대답해요.　예: <span class='zh'>我没有我妈妈那么会做菜。</span>") }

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
$names = [ordered]@{ '汉语没有英语那么难。' = 's10'; '我跟妈妈一样高。' = 's11'; '韩国跟中国一样大吗？' = 's12'; '你跟你爸爸一样高吗？' = 's13'; '汉语跟英语一样难学吗？' = 's14'; '你做的菜跟你妈妈做的一样好吃吗？' = 's15'; '在国内生活方便还是在国外生活方便？' = 's16' }; $say = [ordered]@{}; $nextId = 17
for ($n = 5; $n -le $S.Count; $n++) {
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
      if (-not $names.Contains($want[$k])) { $names[$want[$k]] = 's{0:d2}' -f $nextId; $nextId++ }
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
[IO.File]::WriteAllText("$site\작업도구\lesson04-bijiao\say.json", (ConvertTo-Json -InputObject @{ n = $S.Count; say = $say } -Depth 6 -Compress), $utf8)
"$($S.Count)장, 음성 $($names.Count)개"
