# 2과(着·겸어문·得)와 3과 把자문의 2~6쪽을 표준 글자 크기(중국어 50px = 30pt)로 다시 그려요.
# 내용은 2026-12-29의 그림을 옮긴 것이에요. {x}=빨강 강조, [x]=청록 강조
# 실행: $env:SITE='<사이트 폴더>'; $env:OUT='<그림 둘 폴더>'; & ([scriptblock]::Create([IO.File]::ReadAllText("$env:SITE\작업도구\lesson03-08\restyle-02-ba.ps1")))
$ErrorActionPreference = 'Stop'
$site = $env:SITE; $out = $env:OUT; $utf8 = New-Object Text.UTF8Encoding($false)
$tmp = Join-Path $env:TEMP 'restyle2'; New-Item -ItemType Directory -Force $tmp, $out | Out-Null
$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
$css = [regex]::Match([IO.File]::ReadAllText("$site\작업도구\lian\make_slides.py", [Text.Encoding]::UTF8), '(?s)CSS = """(.*?)"""').Groups[1].Value
$css += "`n.row .l{margin-left:34px;max-width:1340px}.row .l .zh{font-size:50px}.row .py{font-size:26px}.row .r{max-width:600px;font-size:32px;word-break:keep-all}.card.w{padding-left:90px !important}.card.w .py{font-size:28px}.gp{display:inline-block;width:62px}"

function M($s) { $s -replace '\{([^}]*)\}', '<span class="hl">$1</span>' -replace '\[([^\]]*)\]', '<span class="hl2">$1</span>' }
function Plain($s) { ($s -replace '<[^>]+>', '') -replace '[\{\}\[\]]', '' }
function Head($title, $color, $pill) { "<div class='hd $color'><span class='pill $color zh'>$pill</span><h1>$title</h1></div>" }
# 카드: 각 항목 = "본문|병음|오른쪽"
function Rows($items, $color, $top, $h) {
  $o = ''; $i = 0
  foreach ($it in $items) {
    $p = $it.Split('|')
    $o += "<div class='row $color' style='top:$($top + $i * ($h + $(if ($h -lt 130) { 10 } else { 16 })))px;height:${h}px'><div class='l'><div class='zh'>$(M $p[0])</div><div class='py'>$($p[1])</div></div><div class='r'>$(M $p[2])</div></div>"; $i++
  }
  $o
}
function Foot($t, $x) { "<div style='position:absolute;left:${x}px;top:836px;width:1380px;font-size:30px'>$(M $t)</div>" }
function Concept($title, $pill, $desc, $pattern, $psize, $box) {
  (Head $title '' $pill) + "<div class='card' style='position:absolute;left:67px;top:172px;width:1466px;height:200px;font-size:46px;font-weight:700;line-height:1.35'>$desc</div>" +
  "<div class='zh' style='position:absolute;left:67px;top:404px;width:1466px;text-align:center;font-size:${psize}px;font-weight:700'>$pattern</div>" +
  "<div class='card w zh' style='position:absolute;left:67px;top:516px;width:1466px;height:330px;font-size:50px;line-height:1.3;padding:22px 50px'>$box</div>"
}
function Ex($zh, $py) { "<div>$(M $zh)</div><div class='py'>$py</div>" }
$R = "<span class='red'>"; $E = '</span>'

$S = [ordered]@{}
# ── 2과 着 ──
$z = [ordered]@{}
$z['2'] = @{ want = @('门开着。', '他穿着一件红色的大衣。'); body = Concept '着 란?' '着' "동작을 한 뒤 생긴 ${R}상태가 그대로 계속${E}되고<br>있음을 나타내요. 동사 바로 뒤에 붙여요." "주어 + 동사 + ${R}着${E} + (목적어)" 62 ((Ex '门<span class="red">开着</span>。' 'Mén kāizhe.　문이 열려 있어요.') + (Ex '他<span class="red">穿着</span>一件红色的大衣。' 'Tā chuānzhe yí jiàn hóngsè de dàyī.　그는 빨간 외투를 입고 있어요.')) }
$a = @('门[没]开{着}。|Mén méi kāizhe.|문이 열려 있지 않아요.', '他[没]穿{着}大衣。|Tā méi chuānzhe dàyī.|그는 외투를 입고 있지 않아요.', '门开{着}[吗]？|Mén kāizhe ma?|문이 열려 있어요?', '灯开{着}[没有]？|Dēng kāizhe méiyǒu?|불이 켜져 있어요, 안 켜져 있어요?')
$z['3'] = @{ rows = $a; body = (Head '부정과 의문' 'teal' '着') + (Rows $a 't' 172 148) + (Foot '부정에는 {不}가 아니라 [没(有)]를 써요.' 67) }
$a = @('桌子上放{着}两杯咖啡。|Zhuōzi shang fàngzhe liǎng bēi kāfēi.|책상 위에 커피 두 잔이 놓여 있어요.', '墙上挂{着}一幅画儿。|Qiáng shang guàzhe yì fú huàr.|벽에 그림 한 폭이 걸려 있어요.', '教室里坐{着}很多学生。|Jiàoshì li zuòzhe hěn duō xuésheng.|교실에 학생들이 많이 앉아 있어요.', '门口停{着}一辆车。|Ménkǒu tíngzhe yí liàng chē.|문 앞에 차 한 대가 서 있어요.')
$z['5'] = @{ rows = $a; body = (Head '존재문: 어디에 무엇이 ~해 있다' '' '장소+着') + (Rows $a '' 172 148) + (Foot "<b>장소 + 동사 + 着 + 수량 + 명사</b>　<span class='py'>(장소 앞에 在를 쓰지 않아요)</span>" 67) }
$a = @('老师笑{着}说：“谢谢。”|Lǎoshī xiàozhe shuō: “Xièxie.”|선생님은 웃으며 “고마워요” 하고 말했어요.', '老师站{着}上课。|Lǎoshī zhànzhe shàngkè.|선생님은 서서 수업해요.', '别躺{着}看书。|Bié tǎngzhe kàn shū.|누워서 책 보지 마세요.', '咱们走{着}去吧。|Zánmen zǒuzhe qù ba.|우리 걸어서 가요.')
$z['6'] = @{ rows = $a; body = (Head '동작의 방식: ~한 채로 ~하다' 'teal' 'V1着V2') + (Rows $a 't' 172 148) + (Foot '<b>동사1 + 着 (방식) + 동사2 (주된 동작)</b>' 67) }
$S['lesson102'] = $z
# ── 겸어문 ──
$j = [ordered]@{}; $G = "<span class='gp'></span>"
$j['2'] = @{ want = @('我请他来。'); body = Concept '겸어문이란?' '兼语' "앞 동사의 ${R}목적어${E}가 뒤 동사의 ${R}주어${E}를 겸하는(兼) 문장이에요.<br>‘누가 누구에게 ~하라고 하다’를 한 문장으로 말해요." "주어 + ${R}请 / 叫 / 让${E} + <span class='teal'>겸어</span> + 동사구" 56 ((Ex '我 {请} [他] 来。' 'Wǒ qǐng tā lái.　나는 그에게 와 달라고 해요.') + "<div style='font-size:40px;color:#7a808c;margin-top:14px'>他는 请의 <b>목적어</b>이면서 来의 <b>주어</b></div>") }
$a = @("妈妈叫我 + 我吃饭 → $G 妈妈叫[我]吃饭。|Māma jiào wǒ chī fàn.　<span style='color:#2b2f3a'>엄마가 나에게 밥 먹으라고 해요.</span>|", "爸爸叫我 + 我学汉语 → $G 爸爸叫[我]学汉语。|Bàba jiào wǒ xué Hànyǔ.　<span style='color:#2b2f3a'>아빠가 나에게 중국어를 배우라고 해요.</span>|", "爸爸让弟弟 + 弟弟游泳 → $G 爸爸让[弟弟]游泳。|Bàba ràng dìdi yóuyǒng.　<span style='color:#2b2f3a'>아빠가 남동생에게 수영을 하게 해요.</span>|", "同屋让我 + 我做饭 → $G 同屋让[我]做饭。|Tóngwū ràng wǒ zuò fàn.　<span style='color:#2b2f3a'>룸메이트가 나에게 밥을 하라고 해요.</span>|")
$j['3'] = @{ want = @('妈妈叫我吃饭。', '爸爸叫我学汉语。', '爸爸让弟弟游泳。', '同屋让我做饭。'); body = (Head '두 문장을 하나로' 'teal' '兼语') + (Rows $a 't' 172 148) + (Foot '겹치는 말(我·弟弟)은 {한 번만} 써요.' 67) }
$a = @("{让}： $G 不好意思，让你久等了。|Bù hǎoyìsi, ràng nǐ jiǔ děng le.|让 — ~하게 하다 (허락·결과)", "{叫}： $G 老师叫我回答问题。|Lǎoshī jiào wǒ huídá wèntí.|叫 — 시키다 (말로 지시)", "{请}： $G 我想请老师来我家吃饭。|Wǒ xiǎng qǐng lǎoshī lái wǒ jiā chī fàn.|请 — 청하다·초대하다 (공손)")
$j['4'] = @{ want = @('不好意思，让你久等了。', '老师叫我回答问题。', '我想请老师来我家吃饭。'); body = (Head '어떤 동사를 쓸까?' 'gold' '兼语') + (Rows $a 'g' 172 148) + (Foot '윗사람에게 부탁할 때는 <b>让</b>보다 {请}이 어울려요.' 67) }
$a = @('吃饭的时候妈妈{不让}弟弟看手机。|Chī fàn de shíhou māma bú ràng dìdi kàn shǒujī.|밥 먹을 때는 휴대폰을 못 보게 해요.', '老师{没叫}我回答问题。|Lǎoshī méi jiào wǒ huídá wèntí.|선생님은 나에게 대답하라고 안 했어요.', '我{没请}他来。|Wǒ méi qǐng tā lái.|나는 그를 초대하지 않았어요.', '妈妈{没让}弟弟看电视。|Māma méi ràng dìdi kàn diànshì.|엄마는 동생에게 TV를 못 보게 했어요.')
$j['5'] = @{ rows = $a; body = (Head '부정: 不 · 没 는 어디에?' '' '兼语') + (Rows $a '' 172 148) + (Foot '부정어는 <b>첫 번째 동사(让·叫·请) 앞</b>에 놓아요.' 67) }
$x = "<span class='x'>✗</span>"; $o = "<span class='o'>○</span>"
$a = @("$x 妈妈让了我吃饭。 → $o $G 妈妈让我吃饭了。|Māma ràng wǒ chī fàn le.　<span style='color:#2b2f3a'>让·叫 바로 뒤에 了를 안 써요</span>|", "$x 老师让回答问题我。 → $o $G 老师让我回答问题。|Lǎoshī ràng wǒ huídá wèntí.　<span style='color:#2b2f3a'>겸어는 두 동사 사이</span>|", '医生让他每天晚上去公园散半个小时步。|Yīshēng ràng tā měitiān wǎnshang qù gōngyuán sàn bàn ge xiǎoshí bù.|')
$j['6'] = @{ want = @('妈妈让我吃饭了。', '老师让我回答问题。', '医生让他每天晚上去公园散半个小时步。'); body = (Head '주의할 점' 'gold' '兼语') + (Rows $a 'g' 172 148) }
$S['lesson102-jy'] = $j
# ── 得 ──
$d = [ordered]@{}
$d['2'] = @{ want = @('他学习得很好。', '他过得很好。'); body = Concept '상태보어란?' '得' "동작을 ${R}어떻게, 어느 정도로${E} 하는지<br>동사 뒤에서 ${R}평가·묘사${E}해요. 동사와 평가를 得로 이어요." "주어 + 동사 + ${R}得${E} + 정도 표현(형용사)" 56 ((Ex '他学习{得}很好。' 'Tā xuéxí de hěn hǎo.　그는 공부를 잘해요.') + (Ex '他过{得}很好。' 'Tā guò de hěn hǎo.　그는 잘 지내요.')) }
$a = @('他学习得{很好}。|Tā xuéxí de hěn hǎo.|공부를 잘해요.', '他学习得{非常好}。|Tā xuéxí de fēicháng hǎo.|공부를 아주 잘해요.', '他学习得{太好了}。|Tā xuéxí de tài hǎo le.|공부를 정말 잘해요!', '他学习得{好极了}。|Tā xuéxí de hǎo jí le.|공부를 더없이 잘해요.')
$d['3'] = @{ rows = $a; body = (Head '긍정 — 정도를 더 세게' 'teal' '得') + (Rows $a 't' 172 148) + (Foot '형용사만 홀로 쓰면 비교하는 느낌이 나서, 보통 <b>很</b> 같은 말을 함께 써요.' 67) }
$a = @('他学习得{不}好。 / {不太}好。|Tā xuéxí de bù hǎo. / bú tài hǎo.|부정: 得 <b>뒤에</b> 不', '他学习得好{吗}？|Tā xuéxí de hǎo ma?|잘해요?', '他学习得{好不好}？|Tā xuéxí de hǎo bu hǎo?|잘해요, 못해요?', '他学习得{怎么样}？|Tā xuéxí de zěnmeyàng?|어떻게 해요?')
$d['4'] = @{ rows = $a; body = (Head '부정과 의문' '' '得') + (Rows $a '' 172 148) + (Foot "$x 他不学习得好。　$o 他学习得不好。" 67) }
$a = @('他[唱歌]唱得很好听。|Tā chàng gē chàng de hěn hǎotīng.|노래를 아주 잘해요.', '他[歌]唱得很好听。|Tā gē chàng de hěn hǎotīng.|앞 동사는 생략할 수 있어요.', '我[说汉语]说得不太流利。|Wǒ shuō Hànyǔ shuō de bú tài liúlì.|중국어가 유창하지 않아요.')
$d['5'] = @{ rows = $a; body = (Head '목적어가 있으면 동사를 한 번 더' 'gold' '得') + "<div class='zh' style='position:absolute;left:67px;top:176px;width:1466px;text-align:center;font-size:50px;font-weight:700'>주어 + (동사) + 목적어 + ${R}동사 + 得${E} + 형용사</div>" + (Rows $a 'g' 270 140) + (Foot "$x 他唱歌得很好听。" 67) }
$a = @('你每天{起床起}得早不早？|Nǐ měitiān qǐchuáng qǐ de zǎo bu zǎo?|일찍 일어나요?', '你每天{睡觉睡}得晚吗？|Nǐ měitiān shuìjiào shuì de wǎn ma?|늦게 자요?', '你{跳舞跳}得好看吗？|Nǐ tiàowǔ tiào de hǎokàn ma?|춤을 멋지게 춰요?', '你{游泳游}得怎么样？|Nǐ yóuyǒng yóu de zěnmeyàng?|수영 실력이 어때요?')
$d['6'] = @{ rows = $a; body = (Head '이합사도 동사를 반복해요' 'teal' '得') + (Rows $a 't' 172 148) + (Foot '<b>起床 = 起 + 床</b>처럼 이미 목적어를 품은 말이라 앞 글자만 반복해요.' 67) }
$S['lesson102-de'] = $d
# ── 把자문 ──
$b = [ordered]@{}
$b['2'] = @{ want = @('他把房间打扫得很干净。'); body = Concept '把字句' '把자문' "<span style='color:#1f55c0'>정해진 대상(목적어)에 ${R}어떤 처리를 해서${E}<br>어떤 ${R}결과·변화${E}가 생겼는지를 강조해요.</span>" "주어 + ${R}把${E} + 목적어 + 동사 + <span class='teal'>부가성분</span>" 50 ((Ex '他把房间打扫得很干净。' 'Tā bǎ fángjiān dǎsǎo de hěn gānjìng.　그는 방을 깨끗이 청소했어요.') + "<div style='position:absolute;right:46px;top:36px;font-size:32px'>부가성분: 상태보어</div>") }
$a = @('你把这个字写错了。|Nǐ bǎ zhège zì xiěcuò le.|결과보어', '请把书拿过来。|Qǐng bǎ shū ná guòlái.|방향보어', '他把箱子搬上楼去了。|Tā bǎ xiāngzi bānshàng lóu qu le.|방향보어', '学生们把桌子搬出去了。|Xuéshengmen bǎ zhuōzi bān chūqu le.|방향보어')
$b['3'] = @{ rows = $a; body = (Head '동사 뒤에 꼭 부가성분 ①' 'teal' '把자문') + (Rows $a 't' 172 148) + (Foot '<b class="red">我把咖啡喝。</b>처럼 동사만 쓰면 틀려요.' 200) }
$a = @('他把这杯咖啡喝了。|Tā bǎ zhè bēi kāfēi hē le.|了', '你怎么把女朋友的生日忘了？|Nǐ zěnme bǎ nǚpéngyou de shēngrì wàng le?|了', '你把这篇课文看看。|Nǐ bǎ zhè piān kèwén kànkan.|동사 중첩', '请你把房间打扫打扫。|Qǐng nǐ bǎ fángjiān dǎsǎo dǎsǎo.|동사 중첩', '你把功课给我。|Nǐ bǎ gōngkè gěi wǒ.|간접목적어')
$b['4'] = @{ rows = $a; body = (Head '동사 뒤에 꼭 부가성분 ②' 'teal' '把자문') + (Rows $a 't' 172 122) + (Foot '{동사 중첩}이나 {간접목적어}도 부가성분이 돼요.' 200) }
$a = @('你把功课放在哪儿了？|Nǐ bǎ gōngkè fàngzài nǎr le?|', '请你把可乐放在冰箱里。|Qǐng nǐ bǎ kělè fàngzài bīngxiāng li.|', '妈妈把他带到动物园了。|Māma bǎ tā dàidào dòngwùyuán le.|', '他把我送到飞机场了。|Tā bǎ wǒ sòngdào fēijīchǎng le.|')
$b['5'] = @{ rows = $a; body = (Head '동사 + 在 · 到' 'gold' '把자문') + (Rows $a 'g' 172 148) + (Foot '{在·到} + 장소: 목적어를 {둔 곳}이나 {도착한 곳}을 말해요.' 200) }
$a = @('我把功课交给了老师。|Wǒ bǎ gōngkè jiāogěi le lǎoshī.|', '麻烦你把盐递给我吧。|Máfan nǐ bǎ yán dìgěi wǒ ba.|', '你能不能把中文翻译成英文？|Nǐ néng bu néng bǎ Zhōngwén fānyì chéng Yīngwén?|', '他把美元换成人民币了。|Tā bǎ měiyuán huànchéng Rénmínbì le.|')
$b['6'] = @{ rows = $a; body = (Head '동사 + 给 · 成' 'gold' '把자문') + (Rows $a 'g' 172 148) + (Foot '{给} + 받는 사람 · {成} + 바뀐 결과' 200) }
$S['lesson103-ba'] = $b

# ── 3과 是……的 · 방향보어 개념 쪽 ──
$q = [ordered]@{}
$q['2'] = @{ want = @('我们是去年冬天认识的。'); body = Concept '是……的' '是……的' "이미 일어난 일에서 ${R}언제 · 어디서 · 어떻게 · 누가${E}를<br>콕 집어 ${R}강조${E}할 때 써요." "주어/화제 + ${R}是${E} + 강조할 말 + 동사 + ${R}的${E}" 50 (Ex '我们是去年冬天认识的。' 'Wǒmen shì qùnián dōngtiān rènshi de.　우리는 작년 겨울에 알게 됐어요.') }
$S['lesson103-shide'] = $q
$q = [ordered]@{}
$q['2'] = @{ want = @('外边儿冷，你快进来吧。'); body = Concept '趋向补语' '방향보어' "동사 뒤에 붙어 ${R}어느 방향으로${E} 움직이는지 알려 줘요.<br>말하는 사람 쪽이면 来, 멀어지면 去." "동사(上•下•进•出•回•过•起) + ${R}来${E} / <span class='teal'>去</span>" 50 (Ex '外边儿冷，你快进来吧。' 'Wàibianr lěng, nǐ kuài jìnlai ba.　(안에서) 추우니 어서 들어와요.') }
$S['lesson103-quxiang'] = $q

$js = @'
<script>document.fonts.ready.then(function(){var want=__WANT__,s='',m=[],w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT),n;
while(n=w.nextNode()){if(n.parentNode.tagName==='SCRIPT')continue;for(var i=0;i<n.data.length;i++){if(!/\s/.test(n.data[i])){s+=n.data[i];m.push([n,i]);}}}
var out=want.map(function(t){var k=s.indexOf(t.replace(/\s/g,''));if(k<0)return null;var r=document.createRange();r.setStart(m[k][0],m[k][1]);r.setEnd(m[k][0],m[k][1]+1);var b=r.getBoundingClientRect();return [Math.round(b.left),Math.round(b.top+b.height/2)];});
var bad=[];document.querySelectorAll('.row').forEach(function(x){var z=x.querySelector('.zh'),r=x.querySelector('.r');var g=document.createRange();g.selectNodeContents(z);var a=g.getBoundingClientRect(),b=r.getBoundingClientRect();if(a.height>90||(r.textContent&&a.right>b.left-10)||a.right>1520||x.scrollHeight>x.clientHeight+2)bad.push(z.textContent);});
var c=document.querySelector('.card.w');if(c&&c.scrollHeight>c.clientHeight+2)bad.push('box');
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
$report = [ordered]@{}
foreach ($set in $S.Keys) {
  New-Item -ItemType Directory -Force "$out\$set" | Out-Null
  $rep = [ordered]@{}
  foreach ($no in $S[$set].Keys) {
    $pg = $S[$set][$no]
    $want = @(if ($pg.want) { $pg.want } else { $pg.rows | ForEach-Object { Plain $_.Split('|')[0] } })
    $wj = ConvertTo-Json -InputObject $want -Compress
    $html = "<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><style>$css</style></head><body>$($pg.body)<div class='pg'>$no</div>$($js.Replace('__WANT__', $wj))</body></html>"
    $h = Join-Path $tmp 'p.html'; [IO.File]::WriteAllText($h, $html, $utf8); $url = ([Uri]$h).AbsoluteUri
    $png = "$tmp\p.png"; if (Test-Path $png) { Remove-Item $png }
    $null = Invoke-Edge "`"--screenshot=$png`"" $url
    if (-not (Test-Path $png)) { throw "그림 실패 $set $no" }
    [IO.File]::Copy($png, "$out\$set\0$no.png", $true)
    $dom = Invoke-Edge '--dump-dom' $url
    $rep[$no] = [Net.WebUtility]::HtmlDecode([regex]::Match($dom, '(?s)<pre id="rects"[^>]*>(.*?)</pre>').Groups[1].Value)
  }
  $report[$set] = $rep
}
[IO.File]::WriteAllText("$out\rects.json", (ConvertTo-Json -InputObject $report -Depth 4), $utf8)
foreach ($s1 in $report.Keys) { foreach ($n in $report[$s1].Keys) { $o1 = $report[$s1][$n] | ConvertFrom-Json; if ($o1.bad.Count -or ($o1.r -contains $null)) { "BAD $s1 p${n}: $($o1.bad -join ' / ') $($o1.r.Count)" } } }
'done'
