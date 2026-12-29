# 4~8과 문법설명의 2쪽(개념)과 문장 카드 쪽을 a.py·b.py 내용으로 다시 그려요 (Python 없이, Edge만)
# 실행: $env:SITE='<사이트 폴더>'; $env:MODE='base'(옛 크기, 비교용) 또는 'new'(표준 30pt); $env:OUT='<그림 둘 폴더>'
#   & ([scriptblock]::Create([IO.File]::ReadAllText("$env:SITE\작업도구\lesson03-08\restyle.ps1")))
# 결과: OUT\<묶음>\NN.png, OUT\rects.json (🔊 자리와 넘친 글자)
$ErrorActionPreference = 'Stop'
$site = $env:SITE; $out = $env:OUT; $utf8 = New-Object Text.UTF8Encoding($false)
$tmp = Join-Path $env:TEMP 'restyle'; New-Item -ItemType Directory -Force $tmp, $out | Out-Null
$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
$tool = "$site\작업도구"

# ── a.py·b.py 의 t(…) 호출을 JSON으로 ──
$T = @()
foreach ($f in 'a.py', 'b.py') {
  $src = [IO.File]::ReadAllText("$tool\lesson03-08\$f", [Text.Encoding]::UTF8)
  $tok = [regex]::Matches($src, '"(?:[^"\\]|\\.)*"|''(?:[^''\\]|\\.)*''|#[^\r\n]*|[A-Za-z_]\w*|\d+|\S') | ForEach-Object { $_.Value } | Where-Object { $_[0] -ne '#' }
  for ($i = 0; $i -lt $tok.Count - 2; $i++) {
    if (-not ($tok[$i] -ceq 't' -and $tok[$i + 1] -eq '(' -and $tok[$i + 2] -match '^\d+$')) { continue }
    $sb = New-Object Text.StringBuilder; $d = 0
    for ($j = $i + 1; $j -lt $tok.Count; $j++) {
      $x = $tok[$j]
      if ($x -eq '(' -or $x -eq '[') { $d++; [void]$sb.Append('[') }
      elseif ($x -eq ')' -or $x -eq ']') { $d--; if ($sb[$sb.Length - 1] -eq ',') { $sb.Length-- }; [void]$sb.Append(']') }
      elseif ($x[0] -eq "'") { [void]$sb.Append('"' + $x.Substring(1, $x.Length - 2).Replace('"', '\"') + '"') }
      else { [void]$sb.Append($x) }
      if ($d -eq 0) { break }
    }
    $T += , (ConvertFrom-Json $sb.ToString()); $i = $j
  }
}

$css = [regex]::Match([IO.File]::ReadAllText("$tool\lian\make_slides.py", [Text.Encoding]::UTF8), '(?s)CSS = """(.*?)"""').Groups[1].Value
$css += "`n.row .l{margin-left:34px}`n.card.w{padding-left:90px !important}`n.card:has(.ko){padding-left:76px !important}`n.row .r{max-width:520px}.row .l{max-width:900px}"
$big = 44; $desc = 44
if ($env:MODE -eq 'new') {
  $css += "`n.row .l{max-width:1100px}.row .l .zh{font-size:50px}.row .py{font-size:26px}.row .r{max-width:420px;font-size:32px}.card.w .py{font-size:28px}"
  $big = 50; $desc = 46
}
$js = @'
<script>document.fonts.ready.then(function(){var want=__WANT__,s='',m=[],w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT),n;
while(n=w.nextNode()){if(n.parentNode.tagName==='SCRIPT')continue;for(var i=0;i<n.data.length;i++){if(!/\s/.test(n.data[i])){s+=n.data[i];m.push([n,i]);}}}
var out=want.map(function(t){var k=s.indexOf(t.replace(/\s/g,''));if(k<0)return null;var r=document.createRange();r.setStart(m[k][0],m[k][1]);r.setEnd(m[k][0],m[k][1]+1);var b=r.getBoundingClientRect();return [Math.round(b.left),Math.round(b.top+b.height/2)];});
var bad=[];document.querySelectorAll('.row').forEach(function(x){var z=x.querySelector('.zh'),r=x.querySelector('.r');if(!z||!r)return;var g=document.createRange();g.selectNodeContents(z);var a=g.getBoundingClientRect(),b=r.getBoundingClientRect();if(a.height>90||a.right>b.left-10||x.scrollHeight>x.clientHeight+2)bad.push(z.textContent);});
var c=document.querySelector('.card.w');if(c&&c.scrollHeight>c.clientHeight+2)bad.push('예문 상자 넘침');
var p=document.createElement('pre');p.id='rects';p.style.display='none';p.textContent=JSON.stringify({r:out,bad:bad});document.body.appendChild(p);});</script>
'@
function Invoke-Edge($extra, $url) {
  $psi = New-Object Diagnostics.ProcessStartInfo
  $psi.FileName = $edge; $psi.UseShellExecute = $false; $psi.RedirectStandardOutput = $true; $psi.RedirectStandardError = $true; $psi.StandardOutputEncoding = [Text.Encoding]::UTF8
  $psi.Arguments = "--headless --disable-gpu `"--user-data-dir=$tmp\profile`" --hide-scrollbars --force-device-scale-factor=1 --window-size=1600,900 --virtual-time-budget=4000 $extra $url"
  $pr = [Diagnostics.Process]::Start($psi); $o = $pr.StandardOutput.ReadToEndAsync(); $null = $pr.StandardError.ReadToEndAsync()
  if (-not $pr.WaitForExit(40000)) { $pr.Kill() }
  $o.Result
}
function Head($title, $color, $pill) { "<div class='hd $color'><span class='pill $color zh'>$pill</span><h1>$title</h1></div>" }

$report = [ordered]@{}
foreach ($s in $T) {
  $week, $slot, $key, $name, $title, $sub, $dsc, $pattern, $ex, $rows, $summ, $pairs = $s[0..11]
  if ($week -lt 104) { continue }
  if ($env:ONLY -and $env:ONLY -ne $key) { continue }
  $pill = ($name.Replace('경험의 ', '') -split '\s+')[0]; if ($pill.Length -gt 8) { $pill = $pill.Substring(0, 8) }
  $pages = [ordered]@{}
  $e = @(); $exs = @()
  foreach ($x in @($ex)) { $p = $x.Split('|'); $e += "$($p[0])<div class='py'>$($p[1])　$($p[2])</div>"; $exs += $p[0] }
  $pages['2'] = @{ want = $exs; body = (Head $title '' $pill) + "<div class='card' style='position:absolute;left:67px;top:172px;width:1466px;height:200px;font-size:${desc}px;font-weight:700;line-height:1.4'>$dsc</div>" +
    "<div class='zh' style='position:absolute;left:67px;top:404px;width:1466px;text-align:center;font-size:50px;font-weight:700'>$pattern</div>" +
    "<div class='card w zh' style='position:absolute;left:67px;top:516px;width:1466px;height:320px;font-size:${big}px;line-height:1.5;padding:26px 50px'>$($e -join '')</div>" }
  $n = 0
  foreach ($row in $rows) {
    $color = @('t', 'g', '')[$n % 3]; $hc = @('teal', 'gold', '')[$n % 3]
    $b = Head $row[0] $hc $pill; $k = 0; $want = @()
    foreach ($it in $row[1]) {
      $p = $it.Split('|'); $want += $p[0]
      $b += "<div class='row $color' style='top:$(172 + $k * 164)px;height:148px'><div class='l'><div class='zh'>$($p[0])</div><div class='py'>$($p[1])</div></div><div class='r'>$($p[2])</div></div>"; $k++
    }
    $b += "<div style='position:absolute;left:200px;top:836px;width:1330px;font-size:30px'>$($row[2])</div>"
    $pages["$($n + 3)"] = @{ want = $want; body = $b }; $n++
  }
  $set = "lesson$week-$key"; New-Item -ItemType Directory -Force "$out\$set" | Out-Null
  $rep = [ordered]@{}
  foreach ($no in $pages.Keys) {
    $wj = ConvertTo-Json -InputObject @($pages[$no].want) -Compress
    $html = "<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><style>$css</style></head><body>$($pages[$no].body)<div class='pg'>$no</div>$($js.Replace('__WANT__', $wj))</body></html>"
    $h = Join-Path $tmp 'p.html'; [IO.File]::WriteAllText($h, $html, $utf8); $url = ([Uri]$h).AbsoluteUri
    $png = "$tmp\p.png"; if (Test-Path $png) { Remove-Item $png }
    $null = Invoke-Edge "`"--screenshot=$png`"" $url
    if (-not (Test-Path $png)) { throw "그림 실패 $set $no" }
    [IO.File]::Copy($png, "$out\$set\0$no.png", $true)
    $dom = Invoke-Edge '--dump-dom' $url
    $rep[$no] = [Net.WebUtility]::HtmlDecode([regex]::Match($dom, '(?s)<pre id="rects"[^>]*>(.*?)</pre>').Groups[1].Value)
  }
  $report[$set] = $rep
  "$set $($pages.Count)"
}
[IO.File]::WriteAllText("$out\rects.json", (ConvertTo-Json -InputObject $report -Depth 4), $utf8)
