# -*- coding: utf-8 -*-
# 连……都/也 문법설명 슬라이드(1600x900 PNG)용 HTML 생성 → make.ps1 이 Edge로 캡처해 files/lesson101-lian-ppt/NN.png 로 저장.
# 스피커를 다는 '완전한 문장'만 sy()로 감싸요(틀린 예·단어·빈칸 문장은 안 감싸요). say_texts.json / say_map.json 은 measure_say.py 가 만들어요.
import os, json, re as _re
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "slides")
os.makedirs(OUT, exist_ok=True)

CSS = """
*{box-sizing:border-box;margin:0;padding:0}
html,body{width:1600px;height:900px;overflow:hidden}
body{background:#faf7f0;font-family:'Malgun Gothic','맑은 고딕','Microsoft YaHei',sans-serif;color:#2b2f3a;position:relative}
.zh{font-family:'Microsoft YaHei','Malgun Gothic',sans-serif}
.hd{position:absolute;left:67px;top:46px;right:67px;height:90px;border-bottom:3px solid #c8553d;display:flex;align-items:flex-start;gap:36px}
.pill{background:#c8553d;color:#fff;font-weight:700;font-size:30px;padding:12px 34px;border-radius:40px;margin-top:2px;white-space:nowrap}
.pill.teal{background:#2f7d86;color:#fff}.pill.gold{background:#b5832f;color:#fff}
.hd h1{color:#2b2f3a;font-size:56px;font-weight:700;line-height:1.05;margin-top:-4px}
.hd.teal{border-color:#2f7d86}.hd.gold{border-color:#b5832f}
.pg{position:absolute;right:76px;bottom:28px;font-size:22px;color:#8a8f99}
.red{color:#c8553d}.teal{color:#2f7d86}.gold{color:#b5832f}
.py{color:#7a808c;font-size:26px}
.ko{font-size:32px}
.card{background:#fbebe5;border-radius:34px;padding:34px 40px}
.card.t{background:#e3f1f2}.card.g{background:#f8efdc}.card.w{background:#fff;border:2px solid #eadfcf}
.row{position:absolute;left:67px;right:67px;background:#fbebe5;border-radius:24px;border-left:14px solid #c8553d;display:flex;align-items:center;justify-content:space-between;padding:0 40px 0 36px}
.row.t{background:#e3f1f2;border-color:#2f7d86}.row.g{background:#f8efdc;border-color:#b5832f}
.row .l .zh{font-size:40px;line-height:1.15}
.row .r{font-size:28px;text-align:right;max-width:430px;line-height:1.3}
.tag{display:inline-block;padding:6px 22px;border-radius:30px;color:#fff;font-weight:700;font-size:26px;background:#c8553d}
.tag.t{background:#2f7d86}.tag.g{background:#b5832f}
.x{color:#c0392b;font-weight:700}.o{color:#1e8449;font-weight:700}
.sy{display:inline-block}
.gap{display:inline-block;width:64px;text-align:left;color:#9aa0aa}
.row.sp .l{margin-left:34px}
.row .py{font-size:22px}
.hl{color:#c8553d;font-weight:700}.hl2{color:#2f7d86;font-weight:700}
"""
slides = []
SAYS = {}
def sy(key, html=None):
    if key not in SAYS:
        SAYS[key] = "l%02d" % (len(SAYS) + 1)
    return "<span class='sy' data-a='%s'>%s</span>" % (SAYS[key], html or key)
def add(body): slides.append(body)
def head(title, color="", pill="连……都/也"):
    return "<div class='hd %s'><span class='pill %s'>%s</span><h1>%s</h1></div>" % (color, color, pill, title)
def rows(items, top=172, h=150, gap=16, color=""):
    out = ""
    for i, (zh, py, ko) in enumerate(items):
        out += ("<div class='row sp %s' style='top:%dpx;height:%dpx'><div class='l'><div class='zh'>%s</div><div class='py'>%s</div></div><div class='r'>%s</div></div>"
                % (color, top + i * (h + gap), h, sy(zh[0], zh[1]) if isinstance(zh, tuple) else sy(zh), py, ko))
    return out

# 1 표지
add("""<div style='position:absolute;left:0;top:0;width:24px;height:900px;background:#c8553d'></div>
<div style='position:absolute;left:24px;top:0;width:24px;height:900px;background:#2f7d86'></div>
<div style='position:absolute;left:1066px;top:68px;width:500px;height:500px;border-radius:50%;background:#fbebe5'></div>
<div style='position:absolute;left:1266px;top:384px;width:400px;height:400px;border-radius:50%;background:#e3f1f2'></div>
<div class='zh' style='position:absolute;left:146px;top:230px;font-size:120px;font-weight:700'>连<span class='red'>……</span>都<span style='color:#9aa0aa'> / </span>也</div>
<div style='position:absolute;left:146px;top:410px;font-size:84px;font-weight:700'>~조차도 · ~까지도</div>
<div style='position:absolute;left:146px;top:540px;font-size:38px;color:#6b7280'>교양중국어2 · 제1과·제8과 보충 · 심화학습</div>""")

# 2 연……도란?
add(head("连……都/也 란?") + """
<div class='card' style='position:absolute;left:67px;top:172px;width:1466px;height:230px'>
 <div style='font-size:46px;font-weight:700;line-height:1.35'>가장 <span class='red'>극단적인 예</span>를 하나 들어서<br>‘이것까지도 그래요!’ 하고 <span class='red'>강조</span>하는 말</div></div>
<div class='zh' style='position:absolute;left:67px;top:432px;width:1466px;text-align:center;font-size:58px;font-weight:700'>
 주어 + <span class='red'>连</span> + 극단의 예 + <span class='teal'>都 / 也</span> + 동사구</div>
<div class='card w' style='position:absolute;left:67px;top:548px;width:1466px;height:270px;padding:28px 50px 28px 84px'>
 <div class='zh' style='font-size:62px'>""" + sy("他工作很忙，连星期天都得上班。", "他工作很忙，<span class='red'>连星期天都</span>得上班。") + """</div>
 <div class='py' style='margin-top:6px'>Tā gōngzuò hěn máng, lián xīngqītiān dōu děi shàngbān.</div>
 <div class='ko' style='margin-top:12px'>일이 바빠서, <b>일요일조차</b> 출근해야 해요.</div></div>
<div style='position:absolute;left:67px;top:836px;width:1466px;font-size:28px;color:#6b7280'>우리말의 ‘~조차(도) · ~마저(도) · ~까지(도)’와 비슷해요. (제1과 · 제8과)</div>
<div class='pg'>2</div>""")

# 3 이렇게 만들어요
def part(tag, color, zh, ko, h=330):
    return ("<div class='card %s' style='height:%dpx;text-align:center;padding:34px 16px'>"
            "<div class='tag %s' style='font-size:30px'>%s</div>"
            "<div class='zh' style='font-size:80px;font-weight:700;margin-top:26px'>%s</div>"
            "<div class='ko' style='margin-top:20px;line-height:1.4'>%s</div></div>") % (color, h, color, tag, zh, ko)
add(head("이렇게 만들어요") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;grid-template-columns:1fr 1fr 1fr;gap:28px'>"""
    + part("①", "", "连 + <span class='red'>星期天</span>", "극단의 예<br>(명사·구·절)", 330).replace("<div class='tag  '", "<div class='tag'")
    + part("②", "t", "<span class='teal'>都 / 也</span>", "‘~도’ 강조<br>(둘 중 아무거나)", 330)
    + part("③", "g", "<span class='gold'>得上班</span>", "동사구<br>(긍정 · 부정 모두)", 330) + """</div>
<div class='card w' style='position:absolute;left:67px;top:540px;width:1466px;height:290px;padding:26px 50px 26px 84px'>
 <div class='zh' style='font-size:60px'>""" + sy("他工作很忙，连星期天都得上班。", "连<span class='red'>星期天</span><span class='teal'>都</span><span class='gold'>得上班</span>") + """</div>
 <div class='ko' style='margin-top:14px;line-height:1.5'>① 맨 앞에 <b class='red'>连</b> 을 붙여요 &nbsp;② 극단의 예 바로 뒤에 <b class='teal'>都/也</b> &nbsp;③ 그 뒤에 동사구</div>
 <div class='ko' style='margin-top:8px;color:#6b7280'>보통 앞 문장에서 상황(예: 他工作很忙)을 먼저 말하고, 뒤에 连로 극단의 예를 덧붙여요.</div></div>
<div class='pg'>3</div>""")

# 4 긍정문
add(head("긍정문: 이것까지도 해요", "teal", "긍정") + rows([
 ("他很会写汉字，连“龢”都会写。", "Tā hěn huì xiě Hànzì, lián “hé” dōu huì xiě.", "한자를 아주 잘 써서 어려운 ‘龢’도 쓸 줄 알아요."),
 ("她学习很认真，连周末都来学校学习。", "Tā xuéxí hěn rènzhēn, lián zhōumò dōu lái xuéxiào xuéxí.", "공부를 열심히 해서 주말에도 학교에 와서 공부해요."),
 ("电影太感人了，连平时不爱哭的人都哭了。", "Diànyǐng tài gǎnrén le, lián píngshí bú ài kū de rén dōu kū le.", "영화가 너무 감동적이라 평소 잘 안 우는 사람도 울었어요."),
 ("他很关心家人，连很小的事都记得。", "Tā hěn guānxīn jiārén, lián hěn xiǎo de shì dōu jìde.", "가족을 아껴서 아주 작은 일까지 다 기억해요."),
], top=172, h=160, gap=16, color="t") + "<div class='pg'>4</div>")

# 5 부정문
add(head("부정문: 이것조차 못 해요", "", "부정") + rows([
 ("他不会写汉字，连“一”都不会写。", "Tā bú huì xiě Hànzì, lián “yī” dōu bú huì xiě.", "한자를 못 써서 ‘一’조차 쓸 줄 몰라요."),
 ("我刚来中国的时候，连一句汉语也不会说。", "Wǒ gāng lái Zhōngguó de shíhou, lián yí jù Hànyǔ yě bú huì shuō.", "중국에 막 왔을 땐 중국어 한 마디도 못 했어요."),
 ("他刚开始学汉语，连简单的字也不认识。", "Tā gāng kāishǐ xué Hànyǔ, lián jiǎndān de zì yě bú rènshi.", "막 배우기 시작해서 쉬운 글자도 몰라요."),
 ("孩子不舒服，连水都不喝。", "Háizi bù shūfu, lián shuǐ dōu bù hē.", "아이가 아파서 물도 안 마셔요."),
], top=172, h=160, gap=16) + "<div class='pg'>5</div>")

# 6 不 vs 没
add(head("부정은 不 · 没 중 하나!", "gold", "부정") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;grid-template-columns:1fr 1fr;gap:28px'>
 <div class='card' style='height:450px;padding:24px 30px 24px 76px'><span class='tag'>不</span> <span style='font-size:30px;font-weight:700;margin-left:10px'>습관 · 상태 · 능력</span>
  <div class='zh' style='font-size:36px;margin-top:20px;line-height:1.3'>""" + sy("他平时不爱说话，连在家里都不说话。") + """</div>
  <div class='ko' style='margin-top:6px;font-size:26px'>평소 말이 없어서 집에서도 말을 안 해요.</div>
  <div class='zh' style='font-size:36px;margin-top:22px;line-height:1.3'>""" + sy("他最近对学习没兴趣，连在教室里都不学习。") + """</div>
  <div class='ko' style='margin-top:6px;font-size:26px'>요즘 공부에 흥미가 없어서 교실에서도 공부를 안 해요.</div></div>
 <div class='card t' style='height:450px;padding:24px 30px 24px 76px'><span class='tag t'>没</span> <span style='font-size:30px;font-weight:700;margin-left:10px'>이미 일어난 일</span>
  <div class='zh' style='font-size:36px;margin-top:20px;line-height:1.3'>""" + sy("早上起晚了，我连早饭都没吃就去上班了。") + """</div>
  <div class='ko' style='margin-top:6px;font-size:26px'>아침에 늦게 일어나서 아침도 못 먹고 출근했어요.</div>
  <div class='zh' style='font-size:36px;margin-top:22px;line-height:1.3'>""" + sy("今天太忙了，我连今天的作业都没做。") + """</div>
  <div class='ko' style='margin-top:6px;font-size:26px'>오늘 너무 바빠서 오늘 숙제도 못 했어요.</div></div></div>
<div class='card w' style='position:absolute;left:67px;top:640px;width:1466px;height:200px;padding:20px 50px'>
 <div style='font-size:34px;font-weight:700;margin-bottom:6px'>꼭 기억해요</div>
 <div style='font-size:30px;line-height:1.5'>· <b>都/也 바로 뒤에 不 또는 没</b>를 넣어요 (<span class='zh'>连……都不 / 都没……</span>)<br>
 · 이미 일어난 일(…하지 못했다)은 <b class='teal'>没</b>, 습관·상태는 <b class='red'>不</b> &nbsp;/ 认识의 부정은 늘 <b class='red'>不认识</b></div></div>
<div class='pg'>6</div>""")

# 7 극단의 예, 무엇이 올까?
add(head("‘극단의 예’로 뭐가 올까?", "gold", "정리") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;gap:12px'>
 <div class='card' style='height:112px;padding:12px 40px;display:flex;align-items:center;gap:30px'><span class='tag' style='min-width:260px;text-align:center'>한 글자 · 한 마디</span><div class='zh' style='font-size:42px'>连“一”都不会写 · 连一句汉语也不会说</div></div>
 <div class='card t' style='height:112px;padding:12px 40px;display:flex;align-items:center;gap:30px'><span class='tag t' style='min-width:260px;text-align:center'>때 · 시간</span><div class='zh' style='font-size:42px'>连星期天都 · 连周末都 · 连晚上十点都</div></div>
 <div class='card g' style='height:112px;padding:12px 40px;display:flex;align-items:center;gap:30px'><span class='tag g' style='min-width:260px;text-align:center'>쉬운 것 · 작은 것</span><div class='zh' style='font-size:42px'>连水都不喝 · 连简单的字也不认识 · 连很小的事都记得</div></div>
 <div class='card w' style='height:112px;padding:12px 40px;display:flex;align-items:center;gap:30px'><span class='tag' style='min-width:260px;text-align:center;background:#7a5fa8'>사람</span><div class='zh' style='font-size:42px'>连中国人也听不出来 · 连不怕冷的人都穿上了厚衣服</div></div>
 <div class='card' style='height:112px;padding:12px 40px;display:flex;align-items:center;gap:30px'><span class='tag' style='min-width:260px;text-align:center;background:#4f6d3a'>상황 · 절</span><div class='zh' style='font-size:42px'>连上厕所的时候都看手机 · 连什么时候实习都计划好了</div></div></div>
<div style='position:absolute;left:67px;top:800px;width:1466px;font-size:28px;color:#6b7280'>‘가장 작거나 가장 심한 예’를 골라야 ‘이것까지도!’ 하는 느낌이 살아요.</div>
<div class='pg'>7</div>""")

# 8 수업에 나온 문장 ① (1과)
add(head("수업에 나온 문장 ①", "teal", "★ 1과") + rows([
 ("你连什么时候实习都计划好了啊！", "Nǐ lián shénme shíhou shíxí dōu jìhuà hǎo le a!", "언제 실습할지까지 다 계획했구나!"),
 ("他起晚了，连早饭也没吃就去上课了。", "Tā qǐ wǎn le, lián zǎofàn yě méi chī jiù qù shàngkè le.", "늦게 일어나 아침도 못 먹고 수업에 갔어요."),
 ("他工作很忙，连星期天都得上班。", "Tā gōngzuò hěn máng, lián xīngqītiān dōu děi shàngbān.", "일이 바빠서 일요일에도 출근해야 해요."),
 ("他在哪儿都看手机，连上厕所的时候都看手机。", "Tā zài nǎr dōu kàn shǒujī, lián shàng cèsuǒ de shíhou dōu kàn shǒujī.", "어디서나 휴대폰을 봐요, 화장실 갈 때도 봐요."),
], top=172, h=160, gap=16, color="t") + "<div class='pg'>8</div>")

# 9 수업에 나온 문장 ② (8과)
add(head("수업에 나온 문장 ②", "teal", "★ 8과") + rows([
 ("他汉语学得很好，连这么难的字都认识。", "Tā Hànyǔ xué de hěn hǎo, lián zhème nán de zì dōu rènshi.", "중국어를 잘해서 이렇게 어려운 글자도 알아요."),
 ("这家饭店太受欢迎了，连晚上十点都还有人排队。", "Zhè jiā fàndiàn tài shòu huānyíng le, lián wǎnshang shí diǎn dōu hái yǒu rén páiduì.", "인기가 많아서 밤 10시에도 줄 선 사람이 있어요."),
 ("今天特别冷，连不怕冷的人都穿上了厚衣服。", "Jīntiān tèbié lěng, lián bú pà lěng de rén dōu chuānshang le hòu yīfu.", "오늘은 추위를 안 타는 사람도 두꺼운 옷을 입었어요."),
 ("这个学生非常用功，连别人休息的时候都在学习。", "Zhège xuésheng fēicháng yònggōng, lián biéren xiūxi de shíhou dōu zài xuéxí.", "아주 열심이라 다른 사람이 쉴 때도 공부해요."),
], top=172, h=160, gap=16, color="t") + "<div class='pg'>9</div>")

# 10 都/也 · 빠뜨리지 않기
add(head("都와 也, 그리고 빠뜨리지 말기", "gold", "주의") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;grid-template-columns:1fr 1fr;gap:28px'>
 <div class='card t' style='height:450px;padding:24px 30px 24px 76px'><span class='tag t'>都 = 也</span> <span style='font-size:30px;font-weight:700;margin-left:10px'>바꿔 써도 뜻이 같아요</span>
  <div class='zh' style='font-size:36px;margin-top:20px;line-height:1.35'>这本书很简单，<br>""" + sy("连刚开始学汉语的学生都看得懂。") + """</div>
  <div class='zh' style='font-size:36px;margin-top:16px;line-height:1.35'>这本书很简单，<br>""" + sy("连刚开始学汉语的学生也看得懂。") + """</div>
  <div class='ko' style='margin-top:10px;font-size:26px'>이 책은 쉬워서 막 배우기 시작한 학생도 알아볼 수 있어요.</div></div>
 <div class='card' style='height:450px;padding:24px 30px'><span class='tag'>连 뒤에는 꼭 都/也</span>
  <div class='zh' style='font-size:42px;margin-top:30px;line-height:1.35'><span class='x'>✗</span> 我连一句汉语不会说。</div>
  <div class='zh' style='font-size:42px;margin-top:22px;line-height:1.35'><span class='o'>○</span><span class='gap' style='width:70px'></span>""" + sy("我连一句汉语也不会说。") + """</div>
  <div class='ko' style='margin-top:26px;font-size:28px;line-height:1.5'>连을 썼다면 <b>都나 也</b>를 꼭 짝으로 써요.<br>(都/也는 동사구 바로 앞)</div></div></div>
<div class='card w' style='position:absolute;left:67px;top:640px;width:1466px;height:190px;padding:22px 50px 22px 84px'>
 <div class='zh' style='font-size:44px'>""" + sy("今天特别忙，我连午饭也在办公室吃。") + """</div>
 <div class='ko' style='margin-top:10px'>오늘은 너무 바빠서 점심도 사무실에서 먹었어요. <span style='color:#7a808c;font-size:26px'>— 주어 뒤에 连을 써도 돼요 (我连午饭也……)</span></div></div>
<div class='pg'>10</div>""")

# 11 한눈에 정리
add(head("한눈에 정리") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;gap:22px'>
 <div class='card' style='height:180px;padding:26px 44px;display:flex;align-items:center;gap:28px'><span class='tag' style='font-size:34px'>1</span><div style='font-size:36px'>극단의 예로 강조해요 <span class='zh' style='font-size:44px;font-weight:700'>连 + 극단의 예 + 都/也 + 동사구</span></div></div>
 <div class='card t' style='height:180px;padding:26px 44px;display:flex;align-items:center;gap:28px'><span class='tag t' style='font-size:34px'>2</span><div style='font-size:36px'>부정은 <b class='zh teal' style='font-size:44px'>连……都不 / 都没</b> — 이미 일어난 일은 <b class='zh'>没</b></div></div>
 <div class='card g' style='height:180px;padding:26px 44px;display:flex;align-items:center;gap:28px'><span class='tag g' style='font-size:34px'>3</span><div style='font-size:36px'>都와 也는 바꿔 써도 되고, <b class='zh gold' style='font-size:44px'>连 뒤에는 꼭 都/也</b></div></div>
</div>
<div class='pg'>11</div>""")

# 12 짝 활동
add(head("짝 활동 — 점점 더 심한 예로!", "teal", "연습") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;grid-template-columns:1fr 1fr;gap:22px'>
 <div class='card' style='height:230px;padding:26px 36px'><div class='zh' style='font-size:38px;line-height:1.45'>他性格很好，朋友们喜欢他，老师们喜欢他，连<u>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</u>都喜欢他。</div></div>
 <div class='card t' style='height:230px;padding:26px 36px'><div class='zh' style='font-size:38px;line-height:1.45'>他会说英语、汉语、日语、西班牙语，连<u>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</u>都会说。</div></div>
 <div class='card g' style='height:230px;padding:26px 36px'><div class='zh' style='font-size:38px;line-height:1.45'>他去过中国、美国、欧洲、澳大利亚，连<u>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</u>都去过。</div></div>
 <div class='card w' style='height:230px;padding:26px 36px'><div class='zh' style='font-size:38px;line-height:1.45'>他哪儿都没去过，没去过中国，没去过日本，连<u>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</u>都没去过。</div></div></div>
<div class='card w' style='position:absolute;left:67px;top:664px;width:1466px;height:170px;padding:26px 44px'>
 <div style='font-size:34px;font-weight:700;margin-bottom:10px'>이렇게 해 봐요</div>
 <div style='font-size:32px;line-height:1.5'>짝과 번갈아 가며 빈칸에 <b class='red'>가장 놀라운(또는 가장 작은) 예</b>를 넣어 말해 보세요.<br>예) 他什么都吃 — 连<span class='zh'>____</span>都吃。</div></div>
<div class='pg'>12</div>""")

MEASURE = "<script>document.fonts.ready.then(function(){var r=[];document.querySelectorAll('.sy').forEach(function(e){var b=e.getBoundingClientRect();r.push([e.getAttribute('data-a'),Math.round(b.left),Math.round(b.top+b.height/2)]);});var p=document.createElement('pre');p.id='rects';p.style.display='none';p.textContent=JSON.stringify(r);document.body.appendChild(p);});</script>"
for i, b in enumerate(slides, 1):
    b = _re.sub(r"<div class='pg'>\d+</div>", "<div class='pg'>%d</div>" % i, b)
    open(os.path.join(OUT, "%02d.html" % i), "w", encoding="utf-8").write(
        "<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><style>%s</style></head><body>%s%s</body></html>" % (CSS, b, MEASURE))
json.dump({v: k for k, v in SAYS.items()}, open(os.path.join(os.path.dirname(OUT), "say_texts.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(len(slides), "slides,", len(SAYS), "문장")
