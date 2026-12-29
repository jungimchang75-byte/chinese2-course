# 제3과 「是……的」 문장 카드 쪽(3·4·5쪽)을 표준 글자 크기로 다시 그려요 (CLAUDE.md '문법설명 슬라이드 글자 크기')
# 실행: $env:SITE='<사이트 폴더>'; & ([scriptblock]::Create([IO.File]::ReadAllText("$env:SITE\작업도구\lesson03-08\rows-shide.ps1")))
# 끝에 🔊 자리(x, y)가 나오면 weeks/advanced.js 의 "103" say 에 옮기고 "v" 를 1 올려요.
$ErrorActionPreference = 'Stop'
$site = $env:SITE
$utf8 = New-Object Text.UTF8Encoding($false)
$tmp = Join-Path $env:TEMP 'lesson103shide'
New-Item -ItemType Directory -Force $tmp | Out-Null
$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
$css = [regex]::Match([IO.File]::ReadAllText("$site\작업도구\lian\make_slides.py"), '(?s)CSS = """(.*?)"""').Groups[1].Value
$css += @'
.row .l{margin-left:34px;max-width:1100px}.row .r{max-width:520px;font-size:32px}
.row .l .zh{font-size:50px}.row .py{font-size:26px}
'@

function Page($title, $color, $items, $note) {
  $o = "<div class='hd $color'><span class='pill $color zh'>是……的</span><h1>$title</h1></div>"
  $i = 0
  foreach ($it in $items) {
    $top = 172 + $i * 164; $i++
    $card = @{ teal = 't'; gold = 'g' }[$color]
    $o += "<div class='row $card'style='top:${top}px;height:148px'><div class='l'><div class='zh'>$($it[0])</div><div class='py'>$($it[1])</div></div><div class='r'>$($it[2])</div></div>"
  }
  $o + "<div style='position:absolute;left:200px;top:836px;width:1310px;font-size:30px'>$note</div>"
}

$S = [ordered]@{}
$S['3'] = @{ say = @('你是什么时候开始工作的？', '你们是在哪儿认识的？', '你今天是怎么来学校的？', '这件衣服是谁给你买的？'); body = Page '강조하는 것' 'teal' @(
  @('你是什么时候开始工作的？', 'Nǐ shì shénme shíhou kāishǐ gōngzuò de?', '시간'),
  @('你们是在哪儿认识的？', 'Nǐmen shì zài nǎr rènshi de?', '장소'),
  @('你今天是怎么来学校的？ = 来的学校？', 'Nǐ jīntiān shì zěnme lái xuéxiào de?', '방법'),
  @('这件衣服是谁给你买的？', 'Zhè jiàn yīfu shì shéi gěi nǐ mǎi de?', '주체')) '묻는 말(什么时候·在哪儿·怎么·谁)을 是 뒤에 놓아요.' }
$S['4'] = @{ say = @('我是在大学认识他的。', '我今天是坐公共汽车来的。', '是我妈妈给我买的。', '是三万韩元买的。'); body = Page '대답하기' 'gold' @(
  @('我是在大学认识他的。', 'Wǒ shì zài dàxué rènshi tā de.', '대학에서 만났어요.'),
  @('我今天是坐公共汽车来的。', 'Wǒ jīntiān shì zuò gōnggòng qìchē lái de.', '버스를 타고 왔어요.'),
  @('是我妈妈给我买的。', 'Shì wǒ māma gěi wǒ mǎi de.', '엄마가 사 주셨어요.'),
  @('是三万韩元买的。', 'Shì sānwàn hányuán mǎi de.', '3만 원에 샀어요.')) '是는 생략할 수 있지만 的는 빠뜨리지 않아요.' }
$S['5'] = @{ say = @('我是上个暑假去的北京。', '我是在韩国学的汉语。', '我不是坐飞机来的。'); body = Page '목적어와 부정' '' @(
  @('我是上个暑假去的北京。', 'Wǒ shì shàng ge shǔjià qù de Běijīng.', '지난 여름방학에 갔어요.'),
  @('我是在韩国学的汉语。', 'Wǒ shì zài Hánguó xué de Hànyǔ.', '한국에서 배웠어요.'),
  @('我不是坐飞机来的。', 'Wǒ bú shì zuò fēijī lái de.', '비행기로 온 게 아니에요.')) "的는 목적어 앞에 올 수 있고, 부정은 <b class='zh'>不是……的</b>예요." }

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
foreach ($n in $S.Keys) {
  $wantJson = ConvertTo-Json -InputObject $S[$n].say -Compress
  $html = "<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><style>$css</style></head><body>$($S[$n].body)<div class='pg'>$n</div>$($js.Replace('__WANT__', $wantJson))</body></html>"
  $h = Join-Path $tmp "$n.html"; [IO.File]::WriteAllText($h, $html, $utf8)
  $url = ([Uri]$h).AbsoluteUri
  $out = "$tmp\$n.png"; if (Test-Path $out) { Remove-Item $out }
  $null = Invoke-Edge "`"--screenshot=$out`"" $url
  if (-not (Test-Path $out)) { throw "그림을 만들지 못했어요: $n" }
  [IO.File]::Copy($out, "$site\files\lesson103-shide-ppt\0$n.png", $true)
  $dom = Invoke-Edge '--dump-dom' $url
  "$n : " + [regex]::Match($dom, '(?s)<pre id="rects"[^>]*>(.*?)</pre>').Groups[1].Value
}
