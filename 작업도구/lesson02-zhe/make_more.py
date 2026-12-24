# -*- coding: utf-8 -*-
# 제2과 심화학습 「겸어문」·「상태보어 得」 (보충자료집 제2과를 바탕으로 살을 붙임). make.py 의 틀을 함께 써요.
# 사용법: python make_more.py
import pathlib, subprocess, tempfile, sys
HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import say
src = (HERE / "make.py").read_text(encoding="utf-8")
exec(src.split("S = []")[0])          # CSS · head · rows · big
SLIDE_CSS += "\n.row .r{max-width:640px}"

def cover(title, sub):
    return ("<div style='position:absolute;left:0;top:0;width:24px;height:900px;background:#c8553d'></div>"
            "<div style='position:absolute;left:24px;top:0;width:24px;height:900px;background:#2f7d86'></div>"
            "<div style='position:absolute;left:1066px;top:68px;width:500px;height:500px;border-radius:50%%;background:#fbebe5'></div>"
            "<div style='position:absolute;left:1266px;top:384px;width:400px;height:400px;border-radius:50%%;background:#e3f1f2'></div>"
            "<div class='zh' style='position:absolute;left:146px;top:220px;font-size:140px;font-weight:700'>%s</div>"
            "<div style='position:absolute;left:146px;top:450px;font-size:72px;font-weight:700'>%s</div>"
            "<div style='position:absolute;left:146px;top:590px;font-size:38px;color:#6b7280'>교양중국어2 · 제2과 · 심화학습</div>") % (title, sub)
def foot(t): return "<div style='position:absolute;left:67px;top:836px;width:1380px;font-size:30px'>%s</div>" % t
def concept(pill, title, desc, pattern, ex):
    return (head(title, "", pill) + "<div class='card' style='position:absolute;left:67px;top:172px;width:1466px;height:200px;font-size:44px;font-weight:700;line-height:1.4'>%s</div>" % desc
            + "<div class='zh' style='position:absolute;left:67px;top:404px;width:1466px;text-align:center;font-size:56px;font-weight:700'>%s</div>" % pattern + big(ex, 516, 320))
def summary(pill, items):
    return head("한눈에 정리", "", pill) + "".join(
        "<div class='card %s' style='position:absolute;left:67px;top:%dpx;width:1466px;height:140px;font-size:36px;display:flex;align-items:center;gap:30px'><span class='tag %s'>%d</span><span>%s</span></div>" % (c, 172 + i * 162, c, i + 1, t)
        for i, (c, t) in enumerate(zip(["", "t", "g", ""], items)))
H = "<span class='hl'>%s</span>"

# ───────── 겸어문 ─────────
P = "兼语"
JY = [cover("兼语句", "겸어문 · ~에게 ~하게 하다"),
 concept(P, "겸어문이란?", "앞 동사의 <span class='red'>목적어</span>가 뒤 동사의 <span class='red'>주어</span>를 겸하는(兼) 문장이에요.<br>‘누가 누구에게 ~하라고 하다’를 한 문장으로 말해요.",
   "주어 + <span class='red'>请 / 叫 / 让</span> + <span class='teal'>겸어</span> + 동사구",
   "我 " + H % "请" + " <span class='hl2'>他</span> 来。<div class='py'>Wǒ qǐng tā lái.　나는 그에게 와 달라고 해요.</div><span class='py' style='font-size:36px'>他는 请의 <b>목적어</b>이면서 来의 <b>주어</b></span>"),
 head("두 문장을 하나로", "teal", P) + rows([
   ("妈妈叫我 ＋ 我吃饭 → 妈妈叫<span class='hl2'>我</span>吃饭。", "Māma jiào wǒ chī fàn.", "엄마가 나에게 밥 먹으라고 해요."),
   ("爸爸叫我 ＋ 我学汉语 → 爸爸叫<span class='hl2'>我</span>学汉语。", "Bàba jiào wǒ xué Hànyǔ.", "아빠가 나에게 중국어를 배우라고 해요."),
   ("爸爸让弟弟 ＋ 弟弟游泳 → 爸爸让<span class='hl2'>弟弟</span>游泳。", "Bàba ràng dìdi yóuyǒng.", "아빠가 남동생에게 수영을 하게 해요."),
   ("同屋让我 ＋ 我做饭 → 同屋让<span class='hl2'>我</span>做饭。", "Tóngwū ràng wǒ zuò fàn.", "룸메이트가 나에게 밥을 하라고 해요."),
 ], color="t") + foot("겹치는 말(<span class='zh'>我·弟弟</span>)은 <b class='red'>한 번만</b> 써요."),
 head("어떤 동사를 쓸까?", "gold", P) + rows([
   (H % "让" + "：不好意思，让你久等了。", "Bù hǎoyìsi, ràng nǐ jiǔ děng le.", "让 — ~하게 하다 (허락·결과)"),
   (H % "叫" + "：老师叫我回答问题。", "Lǎoshī jiào wǒ huídá wèntí.", "叫 — 시키다 (말로 지시)"),
   (H % "请" + "：我想请老师来我家吃饭。", "Wǒ xiǎng qǐng lǎoshī lái wǒ jiā chī fàn.", "请 — 청하다·초대하다 (공손)"),
 ], color="g") + foot("윗사람에게 부탁할 때는 <b class='zh'>让</b>보다 <b class='zh red'>请</b>이 어울려요."),
 head("부정: 不 · 没 는 어디에?", "", P) + rows([
   ("吃饭的时候妈妈" + H % "不让" + "弟弟看手机。", "Chī fàn de shíhou māma bú ràng dìdi kàn shǒujī.", "밥 먹을 때는 휴대폰을 못 보게 해요."),
   ("老师" + H % "没叫" + "我回答问题。", "Lǎoshī méi jiào wǒ huídá wèntí.", "선생님은 나에게 대답하라고 안 했어요."),
   ("我" + H % "没请" + "他来。", "Wǒ méi qǐng tā lái.", "나는 그를 초대하지 않았어요."),
   ("妈妈" + H % "没让" + "弟弟看电视。", "Māma méi ràng dìdi kàn diànshì.", "엄마는 동생에게 TV를 못 보게 했어요."),
 ]) + foot("부정어는 <b>첫 번째 동사(让·叫·请) 앞</b>에 놓아요."),
 head("주의할 점", "gold", P) + rows([
   ("<span class='x'>✗</span> 妈妈让了我吃饭。 → <span class='o'>○</span> 妈妈让我吃饭了。", "Māma ràng wǒ chī fàn le.", "让·叫 바로 뒤에 了를 안 써요"),
   ("<span class='x'>✗</span> 老师让回答问题我。 → <span class='o'>○</span> 老师让我回答问题。", "Lǎoshī ràng wǒ huídá wèntí.", "겸어는 두 동사 사이"),
   ("医生让他每天晚上去公园散半个小时步。", "Yīshēng ràng tā měitiān wǎnshang qù gōngyuán sàn bàn ge xiǎoshí bù.", "散步는 이합사: 시간은 散과 步 사이"),
 ], color="g"),
 summary(P, ["어순: <b class='zh'>주어 + 请/叫/让 + 겸어 + 동사구</b>", "겸어 = 앞 동사의 목적어 + 뒤 동사의 주어", "부정: <b class='zh'>不让 · 没让</b> (첫 동사 앞)", "<b class='zh'>请</b>은 공손, <b class='zh'>叫·让</b>은 시킴"]),
 head("짝 활동 — 누가 무엇을 시켜요?", "teal", "연습") + big("① 你妈妈常常让你做什么？<br>② 老师叫你们做什么？<br>③ 过生日的时候，你想请谁？<br>④ 爸爸妈妈不让你做什么？", 172, 400)
   + big("<span style='font-size:34px'>대답할 때 让·叫·请을 꼭 써요. 예) 我妈妈常常让我打扫房间。</span>", 600, 185),
]

# ───────── 상태보어 ─────────
P = "得"
DE = [cover("得 <span class='py' style='font-size:56px'>de</span>", "상태보어(정도보어) · ~하게 하다"),
 concept(P, "상태보어란?", "동작을 <span class='red'>어떻게, 어느 정도로</span> 하는지<br>동사 뒤에서 <span class='red'>평가·묘사</span>해요. 동사와 평가를 <b class='zh'>得</b>로 이어요.",
   "주어 + 동사 + <span class='red'>得</span> + 정도 표현(형용사)",
   "他学习" + H % "得" + "很好。<div class='py'>Tā xuéxí de hěn hǎo.　그는 공부를 잘해요.</div>他过" + H % "得" + "很好。<div class='py'>Tā guò de hěn hǎo.　그는 잘 지내요.</div>"),
 head("긍정 — 정도를 더 세게", "teal", P) + rows([
   ("他学习得<span class='hl'>很好</span>。", "Tā xuéxí de hěn hǎo.", "공부를 잘해요."),
   ("他学习得<span class='hl'>非常好</span>。", "Tā xuéxí de fēicháng hǎo.", "공부를 아주 잘해요."),
   ("他学习得<span class='hl'>太好了</span>。", "Tā xuéxí de tài hǎo le.", "공부를 정말 잘해요!"),
   ("他学习得<span class='hl'>好极了</span>。", "Tā xuéxí de hǎo jí le.", "공부를 더없이 잘해요."),
 ], color="t") + foot("형용사만 홀로 쓰면 비교하는 느낌이 나서, 보통 <b class='zh'>很</b> 같은 말을 함께 써요."),
 head("부정과 의문", "", P) + rows([
   ("他学习得<span class='hl'>不</span>好。 / <span class='hl'>不太</span>好。", "Tā xuéxí de bù hǎo. / bú tài hǎo.", "부정: 得 <b>뒤에</b> 不"),
   ("他学习得好<span class='hl'>吗</span>？", "Tā xuéxí de hǎo ma?", "잘해요?"),
   ("他学习得<span class='hl'>好不好</span>？", "Tā xuéxí de hǎo bu hǎo?", "잘해요, 못해요?"),
   ("他学习得<span class='hl'>怎么样</span>？", "Tā xuéxí de zěnmeyàng?", "어떻게 해요?"),
 ]) + foot("<span class='x'>✗</span> <span class='zh'>他不学习得好。</span>　<span class='o'>○</span> <span class='zh'>他学习得不好。</span>"),
 head("목적어가 있으면 동사를 한 번 더", "gold", P) + """
<div class='zh' style='position:absolute;left:67px;top:172px;width:1466px;text-align:center;font-size:48px;font-weight:700'>주어 + (동사) + 목적어 + <span class='red'>동사 + 得</span> + 형용사</div>""" + "".join(
   "<div class='row g' style='top:%dpx;height:140px'><div class='l'><div class='zh'>%s</div><div class='py'>%s</div></div><div class='r'>%s</div></div>" % (270 + i * 156, a, b, c)
   for i, (a, b, c) in enumerate([("他<span class='hl2'>唱歌</span>唱得很好听。", "Tā chàng gē chàng de hěn hǎotīng.", "노래를 아주 잘해요."),
     ("他<span class='hl2'>歌</span>唱得很好听。", "Tā gē chàng de hěn hǎotīng.", "앞 동사는 생략할 수 있어요."),
     ("我<span class='hl2'>说汉语</span>说得不太流利。", "Wǒ shuō Hànyǔ shuō de bú tài liúlì.", "중국어가 유창하지 않아요.")])) + foot("<span class='x'>✗</span> <span class='zh'>他唱歌得很好听。</span>"),
 head("이합사도 동사를 반복해요", "teal", P) + rows([
   ("你每天<span class='hl'>起床起</span>得早不早？", "Nǐ měitiān qǐchuáng qǐ de zǎo bu zǎo?", "일찍 일어나요?"),
   ("你每天<span class='hl'>睡觉睡</span>得晚吗？", "Nǐ měitiān shuìjiào shuì de wǎn ma?", "늦게 자요?"),
   ("你<span class='hl'>跳舞跳</span>得好看吗？", "Nǐ tiàowǔ tiào de hǎokàn ma?", "춤을 멋지게 춰요?"),
   ("你<span class='hl'>游泳游</span>得怎么样？", "Nǐ yóuyǒng yóu de zěnmeyàng?", "수영 실력이 어때요?"),
 ], color="t") + foot("<b class='zh'>起床 = 起 + 床</b>처럼 이미 목적어를 품은 말이라 앞 글자만 반복해요."),
 summary(P, ["긍정: <b class='zh'>동사 + 得 + 很 + 형용사</b>", "부정: <b class='zh'>得 + 不(太) + 형용사</b>", "의문: <b class='zh'>吗 / 好不好 / 怎么样</b>", "목적어가 있으면: <b class='zh'>唱歌唱得……</b>"]),
 head("짝 활동 — 묻고 답하기", "teal", "연습") + big("① 你会跳舞吗？你跳舞跳得好看吗？<br>② 你走路走得快不快？<br>③ 你期末考试考得怎么样？<br>④ 你做菜做得好吃吗？<br>⑤ 你说汉语说得流利不流利？英语呢？", 172, 400)
   + big("<span style='font-size:34px'>대답도 得를 써서 해요. 예) 我跳舞跳得不太好看。</span>", 600, 185),
]

# ───────── 연습문제 ─────────
JY_Q = [
 ("1. 두 문장을 겸어문으로 합치기 (각 2점)", "한 문장으로 만드세요.", 2, [
  ("妈妈叫我 + 我吃饭", "妈妈叫我吃饭。", ""), ("爸爸叫我 + 我学汉语", "爸爸叫我学汉语。", ""), ("爸爸让弟弟 + 弟弟游泳", "爸爸让弟弟游泳。", ""),
  ("我同屋让我 + 我做饭", "我同屋让我做饭。", ""), ("我想请老师 + 老师来我家吃饭", "我想请老师来我家吃饭。", "")]),
 ("2. 문장 배열하기 (각 2점)", "바르게 배열하세요.", 2, [
  ("让 / 老师 / 回答问题 / 我", "老师让我回答问题。", ""), ("来我家 / 我 / 玩儿 / 请 / 朋友", "我请朋友来我家玩儿。", ""),
  ("不让 / 妈妈 / 弟弟 / 看手机 / 吃饭的时候", "吃饭的时候妈妈不让弟弟看手机。", "时间 표현은 문장 앞(또는 주어 뒤)"),
  ("每天晚上 / 医生 / 半个小时 / 让 / 去公园 / 他 / 散 / 步", "医生让他每天晚上去公园散半个小时步。", "散步는 이합사: 시간은 散과 步 사이")]),
 ("3. 중국어로 쓰기 (각 3점)", "겸어문으로 쓰세요.", 3, [
  ("오래 기다리게 해서 미안해요.", "不好意思，让你久等了。", ""), ("선생님은 우리에게 중국어로 말하라고 해요.", "老师让我们说汉语。", "叫도 가능"), ("엄마는 내가 늦게 자는 것을 허락하지 않아요.", "妈妈不让我晚睡。", "妈妈不让我睡得太晚。도 가능 (得 상태보어)")]),
]
DE_Q = [
 ("1. 得를 넣어 문장 만들기 (각 2점)", "주어진 말로 문장을 만드세요.", 2, [
  ("他 / 学习 / 很好", "他学习得很好。", ""), ("他 / 唱歌 / 很好听", "他唱歌唱得很好听。", "목적어가 있으면 唱을 반복"), ("她 / 写汉字 / 非常好看", "她写汉字写得非常好看。", ""), ("我 / 打网球 / 不太好", "我打网球打得不太好。", "")]),
 ("2. 틀린 곳 고치기 (각 2점)", "바르게 고쳐 쓰세요.", 2, [
  ("他唱歌得很好听。", "他唱歌唱得很好听。", "동사 반복"), ("他不跑得快。", "他跑得不快。", "不는 得 뒤에"), ("你睡觉得晚吗？", "你睡觉睡得晚吗？", "이합사 睡觉는 睡를 반복"), ("他学习很好得。", "他学习得很好。", "得는 동사 바로 뒤")]),
 ("3. 질문에 중국어로 답하기 (각 3점)", "得를 써서 자기 이야기를 쓰세요.", 3, [
  ("你走路走得快不快？", "我走路走得很快。", ""), ("你期末考试考得怎么样？", "我考得还不错。", ""), ("你用手机打汉字打得快不快？", "我打汉字打得不太快。", ""), ("你会游泳吗？你游泳游得怎么样？", "我会游泳，不过游得不太好。", ""), ("你唱歌唱得好听不好听？", "我唱歌唱得不太好听。", ""), ("你说汉语说得流利吗？", "我说汉语说得还不太流利。", ""), ("你做菜做得好吃吗？", "我做菜做得很好吃。", ""), ("你写汉字写得好看吗？", "我汉字写得不太好看。", ""), ("你每天起床起得早不早？", "我每天起床起得很早。", ""), ("你每天睡觉睡得晚吗？", "我睡得很晚，十二点以后才睡。", "")]),
]

tmp = HERE / "_tmp"; tmp.mkdir(exist_ok=True)
prof = pathlib.Path(tempfile.mkdtemp())
def edge(*a): subprocess.run([EDGE, "--headless", "--disable-gpu", "--user-data-dir=" + str(prof)] + list(a), check=True, capture_output=True, timeout=90)
for key, name, title, S, PARTS in (("jianyu", "lesson102-jy-ppt", "겸어문", JY, JY_Q), ("de", "lesson102-de-ppt", "상태보어 得", DE, DE_Q)):
    say.render(key, S, FILES / name, SLIDE_CSS)
    total = sum(p * len(q) for _, _, p, q in PARTS)
    for kind, ans in (("practice", False), ("answers", True)):
        B = ["<h1>%s 연습문제%s</h1>" % (title, " · 정답과 해설" if ans else ""), "<p class='sub'>교양중국어2 · 심화학습 · 제2과</p>"]
        if not ans: B.append("<p class='name'>학번 ____________ &nbsp; 이름 ____________ &nbsp; 점수 ______ / %d</p>" % total)
        for t, instr, _, qs in PARTS:
            B.append(("<div style='break-before:page'></div>" if key == "de" and t.startswith("3. 질문") else "") + "<h2>%s</h2><p class='small'>%s</p><ol class='q'>" % (t, instr + (" (예시 답)" if ans and t.startswith("3. 질문") else "")))
            for q, a, why in qs:
                tail = ("<br><span class='ans zh'>%s</span> <span class='small'>%s</span>" % (a, why)) if ans else "<span class='line'></span>"
                B.append("<li><span class='zh'>%s</span>%s</li>" % (q, tail))
            B.append("</ol>")
        h = tmp / (key + kind + ".html")
        h.write_text("<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><style>%s</style></head><body>%s</body></html>" % (DOC_CSS, "".join(B)), encoding="utf-8")
        edge("--no-pdf-header-footer", "--print-to-pdf=" + str(FILES / ("lesson102-%s-%s.pdf" % (key, kind))), h.as_uri())
    print(title, len(S), "slides, total", total)
