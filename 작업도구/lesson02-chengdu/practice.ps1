# 제2과 심화학습 「정도보어」 연습문제(입력·채점형)와 빈 문제지·정답 PDF
# 실행 (PowerShell, 사이트 폴더에서):
#   $env:SITE=(Get-Location).Path; & ([scriptblock]::Create([IO.File]::ReadAllText("$env:SITE\작업도구\lesson02-chengdu\practice.ps1")))
$ErrorActionPreference = 'Stop'
$site = $env:SITE
# 페이지 만드는 함수는 practice-form/make-practice.ps1 앞부분을 그대로 써요
$maker = [IO.File]::ReadAllText("$site\작업도구\practice-form\make-practice.ps1")
. ([scriptblock]::Create($maker.Substring(0, $maker.IndexOf("# ── 제1과 ──"))))

$gloss = '* 要命 yàomìng 죽을 지경이다 [HSK7-9] · * 不得了 bùdéliǎo (정도가) 심하다 [HSK5] · * 慌 huāng 견디기 힘들 만큼 ~하다 [HSK7-9] · * 死 sǐ 죽다 [HSK4]'
$sets = @(
  New-Part '1. 맞으면 ○, 틀리면 × (각 2점)' "정도보어가 바르게 쓰였는지 고르세요. 　$gloss" 2 'pick' @(
    (I '今天很热极了。（　）' '×' '极了 앞에는 很을 쓰지 않아요'),
    (I '我最近忙得很。（　）' '○'),
    (I '听说放假了，他高兴得慌。（　）' '×' '得慌은 불편한 느낌에만 써요'),
    (I '走了一天，我累死了。（　）' '○'),
    (I '这个菜好吃得很了。（　）' '×' '得很 뒤에는 了를 붙이지 않아요'),
    (I '妹妹爱小狗爱得不得了。（　）' '○')) '' @('○', '×') $null
  New-Part '2. 바르게 고쳐 쓰기 (각 2점)' '틀린 곳을 고쳐 문장을 다시 쓰세요.' 2 'write' @(
    (I '他的汉语非常好得很。' '他的汉语好得很。'),
    (I '这个电影有意思极。' '这个电影有意思极了。'),
    (I '我很饿死了。' @('我饿死了。', '我快饿死了。')),
    (I '妈妈喜欢花得不得了。' '妈妈喜欢花喜欢得不得了。')) '' $null $null
  New-Part '3. 순서 맞추기 (각 2점)' '바르게 배열하세요.' 2 'order' @(
    (I '热 / 今天 / 要命 / 得' '今天热得要命。'),
    (I '得 / 我 / 忙 / 最近 / 很' @('我最近忙得很。', '最近我忙得很。')),
    (I '极了 / 这个办法 / 好' '这个办法好极了。'),
    (I '他 / 得 / 高兴 / 不得了' '他高兴得不得了。')) '' $null $null
  New-Part '4. 중국어로 쓰기 (각 3점)' '괄호 안의 말을 써서 옮기세요.' 3 'write' @(
    (I '날씨가 추워 죽겠어요. (要命)' @('天气冷得要命。', '今天冷得要命。', '天气冷得要命！')),
    (I '나 배고파 죽겠어. (死了)' @('我饿死了。', '我快饿死了。')),
    (I '그 영화는 정말 재미있어요. (极了)' @('那个电影有意思极了。', '那部电影有意思极了。', '那个电影好看极了。', '那部电影好看极了。')),
    (I '저는 요즘 아주 바빠요. (得很)' @('我最近忙得很。', '最近我忙得很。'))) 'soft' $null $null
)
Write-Page 'lesson102-chengdu' '정도보어 연습문제' 2 $sets

# PDF: practice-form/make-pdf-lessons.ps1 을 이 한 종에만 돌려요 (Edge 는 시간 제한을 두고 실행)
$code = [IO.File]::ReadAllText("$site\작업도구\practice-form\make-pdf-lessons.ps1")
$code = [regex]::Replace($code, "foreach \(\`$name in 'lesson102-jianyu'[^)]*\)", "foreach (`$name in @('lesson102-chengdu'))")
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
