# 제3과 심화학습 「快(要)……了」 연습문제(입력·채점형)와 빈 문제지·정답 PDF
# 실행 (PowerShell, 사이트 폴더에서):
#   $env:SITE=(Get-Location).Path; & ([scriptblock]::Create([IO.File]::ReadAllText("$env:SITE\작업도구\lesson03-le\practice.ps1")))
$ErrorActionPreference = 'Stop'
$site = $env:SITE
# 페이지 만드는 함수는 practice-form/make-practice.ps1 앞부분을 그대로 써요
$maker = [IO.File]::ReadAllText("$site\작업도구\practice-form\make-practice.ps1")
. ([scriptblock]::Create($maker.Substring(0, $maker.IndexOf("# ── 제1과 ──"))))

$sets = @(
  New-Part '1. 맞으면 ○, 틀리면 × (각 2점)' '快·就가 바르게 쓰였는지 고르세요.' 2 'pick' @(
    (I '明天快要考试了。（　）' '×' '시간 말 明天 → 就要'),
    (I '快过年了。（　）' '○'),
    (I '下个月我快毕业了。（　）' '×' '下个月 → 就'),
    (I '一会儿就要上课了。（　）' '○'),
    (I '再过十分钟快要下班了。（　）' '×' '再过十分钟 → 就要'),
    (I '春天快到了。（　）' '○')) '' @('○', '×') $null
  New-Part '2. 바르게 고쳐 쓰기 (각 2점)' '틀린 곳을 고쳐 문장을 다시 쓰세요.' 2 'write' @(
    (I '马上快要考试了。' @('马上就要考试了。', '马上就考试了。')),
    (I '后天快要出发了。' @('后天就要出发了。', '后天就出发了。')),
    (I '下个月她快结婚了。' @('下个月她就要结婚了。', '下个月她就结婚了。')),
    (I '这个星期五快要放假了。' @('这个星期五就要放假了。', '这个星期五就放假了。'))) '' $null $null
  New-Part '3. 순서 맞추기 (각 2점)' '바르게 배열하세요.' 2 'order' @(
    (I '要 / 开始 / 电影 / 了 / 快' '电影快要开始了。'),
    (I '就要 / 火车 / 开 / 了 / 再过十分钟' @('火车再过十分钟就要开了。', '再过十分钟火车就要开了。')),
    (I '睡觉 / 快 / 了 / 该 / 十二点 / 了' '快十二点了，该睡觉了。'),
    (I '交 / 这个月底 / 报告 / 就要 / 了' '这个月底就要交报告了。')) '' $null $null
  New-Part '4. 중국어로 쓰기 (각 3점)' '快(要)……了 또는 就(要)……了로 쓰세요.' 3 'write' @(
    (I '벌써 아홉 시가 되었어요. 곧 수업이 시작해요.' @('已经九点了，快要上课了。', '已经九点了，快上课了。', '已经九点了，就要上课了。', '已经九点了，要上课了。')),
    (I '곧 시험이에요. 여러분 복습 잘하세요.' @('快要考试了，大家好好儿复习吧。', '快考试了，大家好好儿复习吧。', '就要考试了，大家好好儿复习吧。', '快要考试了，大家好好复习吧。')),
    (I '내일이면 곧 개학이에요. 너무 좋아요!' @('明天就要开学了，太好了！', '明天就开学了，太好了！')),
    (I '나는 내년에 곧 대학을 졸업해요.' @('我明年就要大学毕业了。', '明年我就要大学毕业了。', '我明年就大学毕业了。'))) 'soft' $null $null
)
Write-Page 'lesson103-le' '快(要)……了 연습문제' 3 $sets

# PDF: practice-form/make-pdf-lessons.ps1 을 이 한 종에만 돌려요 (Edge 는 시간 제한을 두고 실행)
$code = [IO.File]::ReadAllText("$site\작업도구\practice-form\make-pdf-lessons.ps1")
$code = [regex]::Replace($code, "foreach \(\`$name in 'lesson102-jianyu'[^)]*\)", "foreach (`$name in @('lesson103-le'))")
$code = $code.Replace('Start-Process -FilePath $edge -ArgumentList', 'Invoke-Edge').Replace(' -RedirectStandardOutput $dom -Wait', ' $dom')
$code = [regex]::Replace($code, ' -Wait(?=\r?\n)', ' $$null')
$helper = @'
function Invoke-Edge($argList, $outFile) {
  $psi = New-Object Diagnostics.ProcessStartInfo; $psi.FileName = $edge; $psi.UseShellExecute = $false
  $psi.RedirectStandardOutput = $true; $psi.RedirectStandardError = $true; $psi.StandardOutputEncoding = [Text.Encoding]::UTF8
  $psi.Arguments = ($argList | ForEach-Object { if ($_ -match ' ' -and $_ -notmatch '"') { "`"$_`"" } else { $_ } }) -join ' '
  $p = [Diagnostics.Process]::Start($psi); $task = $p.StandardOutput.ReadToEndAsync(); $null = $p.StandardError.ReadToEndAsync()
  if (-not $p.WaitForExit(30000)) { $p.Kill() }
  if ($outFile) { [IO.File]::WriteAllText($outFile, $task.Result) }
}
function Enc($s)
'@
$code = $code.Replace('function Enc($s)', $helper)
& ([scriptblock]::Create($code))
