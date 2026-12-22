# -*- coding: utf-8 -*-
# 제2과 심화학습 「상태 지속의 着」: 문법설명 슬라이드 PNG + 연습문제 · 정답해설 PDF
# 사용법: python make.py  (Edge로 ../../files 에 저장)
import os, re, subprocess, pathlib
HERE = pathlib.Path(__file__).resolve().parent
FILES = HERE.parent.parent / "files"
EDGE = r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"

def css_of(rel):
    return re.search(r'CSS = """(.*?)"""', (HERE.parent / rel).read_text(encoding="utf-8"), re.S).group(1)
DOC_CSS = css_of("결과보어자료/make.py")
SLIDE_CSS = css_of("lian/make_slides.py")

# ───────── 슬라이드 ─────────
def head(title, color="", pill="着"):
    return "<div class='hd %s'><span class='pill %s zh'>%s</span><h1>%s</h1></div>" % (color, color, pill, title)
def rows(items, color="", h=148):
    out = ""
    for i, (zh, py, ko) in enumerate(items):
        out += ("<div class='row %s' style='top:%dpx;height:%dpx'><div class='l'><div class='zh'>%s</div><div class='py'>%s</div></div><div class='r'>%s</div></div>"
                % (color, 172 + i * (h + 16), h, zh, py, ko))
    return out
def big(text, top, h=170):
    return "<div class='card w zh' style='position:absolute;left:67px;top:%dpx;width:1466px;height:%dpx;font-size:44px;line-height:1.5;padding:26px 50px'>%s</div>" % (top, h, text)

S = []
S.append("""<div style='position:absolute;left:0;top:0;width:24px;height:900px;background:#c8553d'></div>
<div style='position:absolute;left:24px;top:0;width:24px;height:900px;background:#2f7d86'></div>
<div style='position:absolute;left:1066px;top:68px;width:500px;height:500px;border-radius:50%;background:#fbebe5'></div>
<div style='position:absolute;left:1266px;top:384px;width:400px;height:400px;border-radius:50%;background:#e3f1f2'></div>
<div class='zh' style='position:absolute;left:146px;top:200px;font-size:170px;font-weight:700'>着 <span class='py' style='font-size:60px'>zhe</span></div>
<div style='position:absolute;left:146px;top:450px;font-size:76px;font-weight:700'>~해 있다 · ~한 채로</div>
<div style='position:absolute;left:146px;top:590px;font-size:38px;color:#6b7280'>교양중국어2 · 제2과 · 심화학습</div>""")
S.append(head("着 란?") + """
<div class='card' style='position:absolute;left:67px;top:172px;width:1466px;height:200px;font-size:46px;font-weight:700;line-height:1.35'>동작을 한 뒤 생긴 <span class='red'>상태가 그대로 계속</span>되고<br>있음을 나타내요. 동사 바로 뒤에 붙여요.</div>
<div class='zh' style='position:absolute;left:67px;top:404px;width:1466px;text-align:center;font-size:62px;font-weight:700'>주어 + 동사 + <span class='red'>着</span> + (목적어)</div>""" +
 big("门<span class='red'>开着</span>。<div class='py'>Mén kāizhe.　문이 열려 있어요.</div>他<span class='red'>穿着</span>一件红色的大衣。<div class='py'>Tā chuānzhe yí jiàn hóngsè de dàyī.　그는 빨간 외투를 입고 있어요.</div>", 516, 320))
S.append(head("부정과 의문", "teal") + rows([
 ("门<span class='hl2'>没</span>开<span class='hl'>着</span>。", "Mén méi kāizhe.", "문이 열려 있지 않아요."),
 ("他<span class='hl2'>没</span>穿<span class='hl'>着</span>大衣。", "Tā méi chuānzhe dàyī.", "그는 외투를 입고 있지 않아요."),
 ("门开<span class='hl'>着</span><span class='hl2'>吗</span>？", "Mén kāizhe ma?", "문이 열려 있어요?"),
 ("灯开<span class='hl'>着</span><span class='hl2'>没有</span>？", "Dēng kāizhe méiyǒu?", "불이 켜져 있어요, 안 켜져 있어요?"),
], color="t") + "<div style='position:absolute;left:67px;top:836px;font-size:30px'>부정에는 <b class='red'>不</b>가 아니라 <b class='teal'>没(有)</b>를 써요.</div>")
S.append(head("동작 중 vs 상태 지속", "gold", "在 · 着") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;grid-template-columns:1fr 1fr;gap:28px'>
 <div class='card' style='height:470px'><span class='tag'>在 + 동사</span><div style='font-size:34px;font-weight:700;margin-top:20px'>지금 <u>동작</u>을 하는 중</div>
  <div class='zh' style='font-size:56px;margin-top:40px'>他<span class='red'>在</span>穿大衣。</div><div class='py'>Tā zài chuān dàyī.</div><div class='ko' style='margin-top:14px'>외투를 입는 중이에요.<br>(팔을 끼우고 있어요)</div></div>
 <div class='card t' style='height:470px'><span class='tag t'>동사 + 着</span><div style='font-size:34px;font-weight:700;margin-top:20px'>동작이 끝난 뒤의 <u>상태</u></div>
  <div class='zh' style='font-size:56px;margin-top:40px'>他穿<span class='teal'>着</span>大衣。</div><div class='py'>Tā chuānzhe dàyī.</div><div class='ko' style='margin-top:14px'>외투를 입고 있어요.<br>(이미 입은 차림이에요)</div></div></div>""" +
 big("<span style='font-size:34px'>우리말 ‘입고 있다’는 두 뜻이 다 되지만, 중국어는 구별해서 말해요.</span>", 680, 120))
S.append(head("존재문: 어디에 무엇이 ~해 있다", "", "장소+着") + rows([
 ("桌子上放<span class='hl'>着</span>两杯咖啡。", "Zhuōzi shang fàngzhe liǎng bēi kāfēi.", "책상 위에 커피 두 잔이 놓여 있어요."),
 ("墙上挂<span class='hl'>着</span>一幅画儿。", "Qiáng shang guàzhe yì fú huàr.", "벽에 그림 한 폭이 걸려 있어요."),
 ("教室里坐<span class='hl'>着</span>很多学生。", "Jiàoshì li zuòzhe hěn duō xuésheng.", "교실에 학생들이 많이 앉아 있어요."),
 ("门口停<span class='hl'>着</span>一辆车。", "Ménkǒu tíngzhe yí liàng chē.", "문 앞에 차 한 대가 서 있어요."),
]) + "<div class='zh' style='position:absolute;left:67px;top:836px;font-size:32px;font-weight:700'>장소 + 동사 + 着 + 수량 + 명사　<span class='py'>(장소 앞에 在를 쓰지 않아요)</span></div>")
S.append(head("동작의 방식: ~한 채로 ~하다", "teal", "V1着V2") + rows([
 ("老师笑<span class='hl'>着</span>说：“谢谢。”", "Lǎoshī xiàozhe shuō: “Xièxie.”", "선생님은 웃으며 “고마워요” 하고 말했어요."),
 ("老师站<span class='hl'>着</span>上课。", "Lǎoshī zhànzhe shàngkè.", "선생님은 서서 수업해요."),
 ("别躺<span class='hl'>着</span>看书。", "Bié tǎngzhe kàn shū.", "누워서 책 보지 마세요."),
 ("咱们走<span class='hl'>着</span>去吧。", "Zánmen zǒuzhe qù ba.", "우리 걸어서 가요."),
], color="t") + "<div class='zh' style='position:absolute;left:67px;top:836px;font-size:32px;font-weight:700'>동사1 + 着 (방식) + 동사2 (주된 동작)</div>")
S.append(head("이렇게 쓰면 틀려요", "gold", "주의") + rows([
 ("<span class='x'>✗</span> 门<span class='hl'>不</span>开着。 → <span class='o'>○</span> 门没开着。", "Mén méi kāizhe.", "부정은 没"),
 ("<span class='x'>✗</span> 他穿着上大衣。 → <span class='o'>○</span> 他穿着大衣。", "Tā chuānzhe dàyī.", "결과보어(上)와 함께 안 써요"),
 ("<span class='x'>✗</span> 我看着了三本书。 → <span class='o'>○</span> 我看了三本书。", "Wǒ kàn le sān běn shū.", "끝난 일·수량은 了"),
 ("<span class='x'>✗</span> 他在床上躺看书。 → <span class='o'>○</span> 他在床上躺着看书。", "Tā zài chuáng shang tǎngzhe kàn shū.", "방식을 나타낼 때 着 필요"),
], color="g"))
S.append(head("한눈에 정리") + "".join(
 "<div class='card %s' style='position:absolute;left:67px;top:%dpx;width:1466px;height:140px;font-size:36px;display:flex;align-items:center;gap:30px'><span class='tag %s'>%d</span><span>%s</span></div>" % (c, 172 + i * 162, c, i + 1, t)
 for i, (c, t) in enumerate([("", "상태 지속: <b class='zh'>동사 + 着</b> (门开着)"), ("t", "부정은 <b class='zh'>没 + 동사 + 着</b>, 의문은 <b class='zh'>吗 / 没有</b>"),
                             ("g", "존재문: <b class='zh'>장소 + 동사 + 着 + 수량 + 명사</b>"), ("", "방식: <b class='zh'>동사1 + 着 + 동사2</b> (笑着说)")])))
S.append(head("짝 활동 — 교실 그리기", "teal", "연습") +
 big("① A: 教室里有什么？ 墙上挂着什么？<br>② B: 墙上挂着＿＿＿＿。 桌子上放着＿＿＿＿。<br>③ A: 老师站着还是坐着？ 窗户开着没有？<br>④ B: ＿＿＿＿＿＿＿＿＿＿。", 172, 400) +
 big("<span style='font-size:34px'>교실이나 사진을 보고 번갈아 묻고 답해요. 한 사람이 말한 대로 다른 사람이 그림을 그려도 좋아요.</span>", 600, 185))

import sys, tempfile
sys.path.insert(0, str(HERE))
import say
tmp = HERE / "_tmp"; tmp.mkdir(exist_ok=True)
prof = pathlib.Path(tempfile.mkdtemp())
def edge(*a): subprocess.run([EDGE, "--headless", "--disable-gpu", "--user-data-dir=" + str(prof)] + list(a), check=True, capture_output=True, timeout=90)
say.render("zhe", S, FILES / "lesson102-ppt", SLIDE_CSS)

# ───────── 연습문제 · 정답 ─────────
# (문제, 정답, 해설)
PARTS = [
 ("1. 着 · 在 고르기 (각 1점)", "괄호에서 알맞은 것을 고르세요.", 1, [
  ("他手里拿（ 着 / 在 ）一本书。", "着", "손에 든 상태가 계속돼요."),
  ("别打电话给他，他（ 着 / 在 ）开车。", "在", "지금 동작을 하는 중이에요."),
  ("窗户开（ 着 / 在 ），有点儿冷。", "着", "열린 상태."),
  ("弟弟（ 着 / 在 ）穿衣服，请等一下。", "在", "입는 동작 중이라 기다려야 해요."),
  ("她今天戴（ 着 / 在 ）一顶帽子。", "着", "쓰고 있는 차림.")]),
 ("2. 부정문으로 바꾸기 (각 2점)", "没를 써서 바꾸세요.", 2, [
  ("门开着。", "门没开着。", "不가 아니라 没."),
  ("灯亮着。", "灯没亮着。", "着는 남겨 둬요."),
  ("他戴着眼镜。", "他没戴着眼镜。", "동사 앞에 没.")]),
 ("3. 순서 맞추기 (각 2점)", "단어를 바르게 배열하세요.", 2, [
  ("着 / 桌子上 / 两杯咖啡 / 放", "桌子上放着两杯咖啡。", "장소 + 동사 + 着 + 수량 + 명사"),
  ("一幅画儿 / 挂 / 墙上 / 着", "墙上挂着一幅画儿。", "존재문"),
  ("说 / 老师 / 着 / 笑", "老师笑着说。", "방식(笑着) + 주된 동작(说)"),
  ("去 / 咱们 / 着 / 走 / 吧", "咱们走着去吧。", "走着去 걸어서 가다")]),
 ("4. 틀린 곳 고치기 (각 2점)", "바르게 고쳐 쓰세요.", 2, [
  ("在墙上挂着一张地图着。", "墙上挂着一张地图。", "존재문의 장소 앞에는 在를 쓰지 않고, 着는 동사 뒤 한 번만 써요."),
  ("商店的门不开着。", "商店的门没开着。", "부정은 没."),
  ("我们坐聊天儿吧。", "我们坐着聊天儿吧。", "방식을 나타내는 着가 필요해요.")]),
 ("5. 중국어로 쓰기 (각 3점)", "着를 써서 쓰세요.", 3, [
  ("그는 빨간 외투를 입고 있어요.", "他穿着一件红色的大衣。", "穿着 + 수량 + 명사"),
  ("교실에 학생들이 많이 앉아 있어요.", "教室里坐着很多学生。", "존재문"),
  ("누워서 휴대폰 보지 마세요.", "别躺着看手机。", "躺着(방식) + 看手机")]),
]
TOTAL = sum(p * len(q) for _, _, p, q in PARTS)

def doc(ans):
    P = ["<h1>상태 지속의 着 연습문제%s</h1>" % (" · 정답과 해설" if ans else ""), "<p class='sub'>교양중국어2 · 심화학습 · 제2과</p>"]
    if not ans:
        P.append("<p class='name'>학번 ____________ &nbsp; 이름 ____________ &nbsp; 점수 ______ / %d</p>" % TOTAL)
    for title, instr, _, qs in PARTS:
        P.append("<h2>%s</h2><p class='small'>%s</p><ol class='q'>" % (title, instr))
        for q, a, why in qs:
            tail = ("<br><span class='ans zh'>%s</span> <span class='small'>%s</span>" % (a, why)) if ans else ("" if title.startswith("1.") else "<span class='line'></span>")
            P.append("<li><span class='zh'>%s</span>%s</li>" % (q, tail))
        P.append("</ol>")
    return "<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><style>%s</style></head><body>%s</body></html>" % (DOC_CSS, "".join(P))

for name, ans in (("practice", False), ("answers", True)):
    h = tmp / (name + ".html"); h.write_text(doc(ans), encoding="utf-8")
    edge("--no-pdf-header-footer", "--print-to-pdf=" + str(FILES / ("lesson102-zhe-%s.pdf" % name)), h.as_uri())
print(len(S), "slides, total", TOTAL)
