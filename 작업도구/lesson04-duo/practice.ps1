# 제4과 심화학습 「多(남짓)」 연습문제(입력·채점형)와 빈 문제지·정답 PDF
# 실행 (PowerShell, 사이트 폴더에서):
#   $env:SITE=(Get-Location).Path; & ([scriptblock]::Create([IO.File]::ReadAllText("$env:SITE\작업도구\lesson04-duo\practice.ps1")))
$ErrorActionPreference = 'Stop'
$site = $env:SITE
$maker = [IO.File]::ReadAllText("$site\작업도구\practice-form\make-practice.ps1")
. ([scriptblock]::Create($maker.Substring(0, $maker.IndexOf("# ── 제1과 ──"))))

$sets = @(
  New-Part '1. 맞으면 ○, 틀리면 × (각 2점)' '多의 자리가 바른지 고르세요.' 2 'pick' @(
    (I '我等了一个小时多。（　）' '×' '一个多小时: 多는 个와 小时 사이에 와요'),
    (I '我学汉语学了十多个月。（　）' '○'),
    (I '他来韩国一年多了。（　）' '○'),
    (I '我们班有二十个多学生。（　）' '×' '학생은 쪼갤 수 없어요: 二十多个学生'),
    (I '我睡了八个多小时。（　）' '○'),
    (I '他学了三多个月。（　）' '×' '1~9는 양사 뒤: 三个多月')) '' @('○', '×') $null
  New-Part '2. 바르게 고쳐 쓰기 (각 2점)' '틀린 곳을 고쳐 문장을 다시 쓰세요.' 2 'write' @(
    (I '我看了一个小时多电视。' '我看了一个多小时电视。'),
    (I '他学汉语学了一个月多。' @('他学汉语学了一个多月。', '他学汉语学了一个多月了。')),
    (I '我们班有三十个多学生。' '我们班有三十多个学生。'),
    (I '他在北京住了两个星期多。' '他在北京住了两个多星期。')) '' $null $null
  New-Part '3. 순서 맞추기 (각 2점)' '바르게 배열하세요.' 2 'order' @(
    (I '我 / 多 / 等了 / 小时 / 一个' '我等了一个多小时。'),
    (I '他 / 年 / 在北京 / 十多 / 住了' '他在北京住了十多年。'),
    (I '有 / 多 / 个 / 我们班 / 学生 / 二十' '我们班有二十多个学生。'),
    (I '我 / 星期 / 两个 / 学了 / 多' '我学了两个多星期。')) '' $null $null
  New-Part '4. 중국어로 쓰기 (각 3점)' '多를 써서 옮기세요.' 3 'write' @(
    (I '저는 중국어를 1년 남짓 배웠어요.' @('我学汉语学了一年多。', '我学了一年多汉语。', '我学汉语学了一年多了。', '我学了一年多汉语了。')),
    (I '저는 한 시간 남짓 기다렸어요.' @('我等了一个多小时。', '我等了一个多小时了。')),
    (I '우리 반에는 학생이 30여 명 있어요.' '我们班有三十多个学生。'),
    (I '그는 여기에서 10여 년 살았어요.' @('他在这儿住了十多年。', '他在这里住了十多年。', '他在这儿住了十多年了。', '他在这里住了十多年了。'))) 'soft' $null $null
)
Write-Page 'lesson104-duo' '多(남짓) 연습문제' 4 $sets

# PDF: lesson02-chengdu/practice.ps1 의 PDF 부분을 이 한 종에 돌려요
$base = [IO.File]::ReadAllText("$site\작업도구\lesson02-chengdu\practice.ps1")
$tail = $base.Substring($base.IndexOf('# PDF: practice-form')).Replace('lesson102-chengdu', 'lesson104-duo')
. ([scriptblock]::Create($tail))
