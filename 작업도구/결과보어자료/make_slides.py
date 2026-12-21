# -*- coding: utf-8 -*-
# 결과보어 문법설명 슬라이드(1600x900 PNG)용 HTML 생성 → make_slides.ps1 이 Edge로 캡처해 files/lesson101-gr-ppt/01.png … 로 저장
import os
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
.row .l .zh{font-size:50px;line-height:1.15}
.row .r{font-size:32px;text-align:right;max-width:560px;line-height:1.3}
.big{font-size:64px;font-weight:700}
.tag{display:inline-block;padding:6px 22px;border-radius:30px;color:#fff;font-weight:700;font-size:26px;background:#c8553d}
.tag.t{background:#2f7d86}.tag.g{background:#b5832f}
.x{color:#c0392b;font-weight:700}.o{color:#1e8449;font-weight:700}
"""
slides = []
def add(body, n=None):
    slides.append(body)
def head(title, color="", pill="결과보어"):
    return "<div class='hd %s'><span class='pill %s'>%s</span><h1>%s</h1></div>" % (color, color, pill, title)
def rows(items, top=172, h=150, gap=16, color=""):
    out = ""
    for i, (zh, py, ko) in enumerate(items):
        out += ("<div class='row %s' style='top:%dpx;height:%dpx'><div class='l'><div class='zh'>%s</div><div class='py'>%s</div></div><div class='r'>%s</div></div>"
                % (color, top + i * (h + gap), h, zh, py, ko))
    return out

# 1 표지
add("""<div style='position:absolute;left:0;top:0;width:24px;height:900px;background:#c8553d'></div>
<div style='position:absolute;left:24px;top:0;width:24px;height:900px;background:#2f7d86'></div>
<div style='position:absolute;left:1066px;top:68px;width:500px;height:500px;border-radius:50%;background:#fbebe5'></div>
<div style='position:absolute;left:1266px;top:384px;width:400px;height:400px;border-radius:50%;background:#e3f1f2'></div>
<div style='position:absolute;left:146px;top:290px;font-size:112px;font-weight:700'>결과보어</div>
<div class='zh red' style='position:absolute;left:146px;top:455px;font-size:70px;font-weight:700'>结果补语</div>
<div style='position:absolute;left:146px;top:572px;font-size:38px;color:#6b7280'>교양중국어2 · 제1과 보충</div>""")

# 2 오늘 배울 것
add(head("결과보어란?") + """
<div class='card' style='position:absolute;left:67px;top:172px;width:1466px;height:230px'>
 <div style='font-size:46px;font-weight:700;line-height:1.35'>동사 바로 뒤에 붙어서<br><span class='red'>동작의 ‘결과’</span>를 알려 주는 말</div></div>
<div style='position:absolute;left:67px;top:430px;width:1466px;text-align:center;font-size:62px;font-weight:700' class='zh'>
 주어 + 동사 + <span class='red'>결과보어</span> + (목적어) + 了</div>
<div class='card w' style='position:absolute;left:67px;top:548px;width:1466px;height:270px;padding:28px 50px'>
 <div class='zh' style='font-size:66px'>我<span class='red'>做完</span>作业了。</div>
 <div class='py' style='margin-top:6px'>Wǒ zuòwán zuòyè le.</div>
 <div class='ko' style='margin-top:12px'>숙제를 다 했어요. <span style='color:#7a808c'>(做 하다 + 完 끝나다)</span></div></div>
<div style='position:absolute;left:67px;top:836px;width:1466px;font-size:28px;color:#6b7280'>우리말의 ‘~해 버리다 · ~해 내다 · ~다 하다’처럼, 동작이 어떻게 끝났는지를 한마디로 붙여요.</div>
<div class='pg'>2</div>""")

# 3 이렇게 만들어요
def eq(a, b, c, ko, color):
    return ("<div class='card %s' style='height:520px;text-align:center;padding:40px 10px'>"
            "<div class='zh' style='font-size:84px;font-weight:700'>%s <span style='color:#9aa0aa'>+</span> <span class='%s'>%s</span></div>"
            "<div style='font-size:56px;color:#9aa0aa;margin:10px 0'>↓</div>"
            "<div class='zh' style='font-size:92px;font-weight:700'>%s</div>"
            "<div class='ko' style='margin-top:28px'>%s</div></div>") % ("", a, color, b, c, ko)
add(head("동사 + 결과 = 한 덩어리") + """
<div style='position:absolute;left:67px;top:175px;width:1466px;display:grid;grid-template-columns:1fr 1fr 1fr;gap:28px'>"""
    + eq("做", "完", "做完", "하다 + 끝나다<br>= <b>다 하다</b>", "red")
    + eq("选", "好", "选好", "고르다 + 잘 끝나다<br>= <b>다 골랐다</b>", "teal")
    + eq("买", "到", "买到", "사다 + 도달하다<br>= <b>사 냈다</b>", "gold") + """</div>
<div style='position:absolute;left:67px;top:735px;width:1466px;text-align:center;font-size:36px;color:#6b7280'>동사와 결과보어 <b class='red'>사이에는 다른 말을 넣을 수 없어요</b></div>
<div class='pg'>3</div>""")

# 4 자주 쓰는 결과보어 ①
def kc(big, mean, eg, color, py, h=640):
    return ("<div class='card %s' style='height:%dpx;padding:30px 34px'>"
            "<div class='zh %s' style='font-size:110px;font-weight:700;line-height:1'>%s</div>"
            "<div style='font-size:28px;color:#7a808c;margin-top:4px'>%s</div>"
            "<div style='font-size:34px;font-weight:700;margin:18px 0 20px;line-height:1.3'>%s</div>"
            "<div style='border-top:2px solid rgba(0,0,0,.12);padding-top:18px'>%s</div></div>") % ("", h, color, big, py, mean, eg)
def ex(zh, ko):
    return "<div class='zh' style='font-size:40px;line-height:1.3'>%s</div><div style='font-size:26px;color:#6b7280;margin-bottom:10px'>%s</div>" % (zh, ko)
add(head("자주 쓰는 결과보어 ①", "teal", "★ 수업에 나온 말") .replace("pill teal","pill teal") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;grid-template-columns:repeat(4,1fr);gap:22px'>"""
    + kc("完", "다 ~하다<br>(끝남)", ex("吃完 · 做完<br>看完 · 写完", "먹고 · 하고 · 보고 · 쓰고 끝냄"), "red", "wán")
    + kc("好", "잘 ~해 두다<br>(완성·준비)", ex("选好 · 准备好<br>办好 · 想好", "골라 두다 · 준비 끝 · 처리 끝"), "teal", "hǎo")
    + kc("到", "~해 내다<br>(목적 달성)", ex("买到 · 找到<br>看到 · 听到", "사 내다 · 찾아내다 · 보게 되다"), "gold", "dào")
    + kc("住", "~해 두다<br>(붙잡아 고정)", ex("记住 · 站住<br>拿住", "기억해 두다 · 멈춰 서다 · 붙잡다"), "red", "zhù") + """</div>
<div class='pg'>4</div>""")

# 5 자주 쓰는 결과보어 ②
add(head("자주 쓰는 결과보어 ②", "teal", "★ 수업에 나온 말") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;grid-template-columns:repeat(3,1fr);gap:22px'>"""
    + kc("对", "맞게 ~하다", ex("说对 · 做对 · 写对", "맞게 말하다 · 맞게 하다"), "teal", "duì", 480)
    + kc("懂", "~해서 이해하다", ex("看懂 · 听懂", "보고 이해하다 · 듣고 이해하다"), "red", "dǒng", 480)
    + kc("会", "~해서 할 줄 알다", ex("学会", "배워서 할 줄 알게 되다"), "gold", "huì", 480) + """</div>
<div class='card w' style='position:absolute;left:67px;top:668px;width:1466px;height:176px;padding:18px 36px'>
 <div style='font-size:30px;color:#2f7d86;font-weight:700'>더 알아 두기</div>
 <div class='zh' style='font-size:38px;margin-top:2px'><b>错</b> 说错 · 听错 · 走错 &nbsp;&nbsp; <b>见</b> 看见 · 听见 &nbsp;&nbsp; <b>清楚</b> 听清楚 · 看清楚</div>
 <div style='font-size:26px;color:#6b7280;margin-top:2px'>错 틀리게 ~하다 &nbsp;·&nbsp; 见 눈에 보이다 · 귀에 들리다 &nbsp;·&nbsp; 清楚 분명하게 ~하다</div></div>
<div class='pg'>5</div>""")

# 6 수업에 나온 문장 (1과)
add(head("수업에 나온 문장 ①", "teal", "★ 1과") + rows([
 ("你选好课了吗？", "Nǐ xuǎnhǎo kè le ma?", "수강신청 다 했어요?"),
 ("作业你做完了吗？", "Zuòyè nǐ zuòwán le ma?", "숙제 다 했어요?"),
 ("课本都买到了吗？", "Kèběn dōu mǎidào le ma?", "교재는 다 샀어요?"),
 ("生词你都记住了吗？", "Shēngcí nǐ dōu jìzhù le ma?", "단어는 다 기억했어요?"),
 ("今天是九月五号，我说对了吗？", "Jīntiān shì jiǔ yuè wǔ hào, wǒ shuōduì le ma?", "오늘이 9월 5일인데, 제가 맞게 말했나요?"),
 ("这个小孩子很聪明，一学就会。", "Zhège xiǎo háizi hěn cōngmíng, yì xué jiù huì.", "이 아이는 똑똑해서 한 번 배우면 바로 해요."),
], top=168, h=104, gap=10, color="t") + "<div class='pg'>6</div>")

# 6b 다른 과
add(head("수업에 나온 문장 ②", "teal", "★ 다른 과") + rows([
 ("你准备好了吗？", "Nǐ zhǔnbèihǎo le ma?", "준비 다 됐어요? (3과)"),
 ("我看了一遍就看懂了。", "Wǒ kàn le yí biàn jiù kàndǒng le.", "한 번 보고 바로 이해했어요. (5과)"),
 ("你听得懂北京话吗？", "Nǐ tīng de dǒng Běijīnghuà ma?", "베이징 말을 알아들을 수 있어요? (4과) → 가능보어"),
 ("蛋糕被弟弟吃完了。", "Dàngāo bèi dìdi chīwán le.", "케이크는 동생이 다 먹었어요. (8과) → 被자문"),
], top=190, h=140, gap=20, color="t") + "<div class='pg'>7</div>")

# 7 부정
add(head("부정은 没(有)!") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;grid-template-columns:1fr 1fr;gap:28px'>
 <div class='card' style='height:300px'><span class='tag'>부정</span>
  <div class='zh' style='font-size:60px;margin-top:20px'>我<span class='red'>没</span>做完作业。</div><div class='py'>Wǒ méi zuòwán zuòyè.</div>
  <div class='ko' style='margin-top:10px'>숙제를 다 못 했어요.</div></div>
 <div class='card t' style='height:300px'><span class='tag t'>아직 ~하지 못함</span>
  <div class='zh' style='font-size:60px;margin-top:20px'>我<span class='teal'>还没</span>选好课。</div><div class='py'>Wǒ hái méi xuǎnhǎo kè.</div>
  <div class='ko' style='margin-top:10px'>아직 수강신청을 다 못 했어요.</div></div></div>
<div class='card w' style='position:absolute;left:67px;top:500px;width:1466px;height:350px;padding:24px 50px'>
 <div style='font-size:38px;font-weight:700;margin-bottom:8px'>꼭 기억해요</div>
 <div class='zh' style='font-size:44px;line-height:1.5'><span class='x'>✗ 不</span> 我不做完作业。 <span style='font-size:30px;color:#6b7280' class='ko'>— 결과는 ‘이미 일어난 일’이라 不가 아니라 没(有)</span><br>
 <span class='x'>✗ 了</span> 我没做完作业了。 <span style='font-size:30px;color:#6b7280' class='ko'>— 부정문에는 了를 쓰지 않아요</span><br>
 <span class='o'>○</span> 我没做完作业。</div></div>
<div class='pg'>7</div>""")

# 8 의문
add(head("묻는 방법 두 가지") + rows([
 ("我选好课了。", "Wǒ xuǎnhǎo kè le.", "긍정: 동사 + 결과보어 + (목적어) + 了"),
 ("你做完作业了吗？", "Nǐ zuòwán zuòyè le ma?", "……了吗？"),
 ("你做完作业了没有？", "Nǐ zuòwán zuòyè le méiyǒu?", "……了没有？"),
 ("他看懂这本书了吗？", "Tā kàndǒng zhè běn shū le ma?", "그는 이 책을 보고 이해했어요?"),
 ("你们选好课了没有？", "Nǐmen xuǎnhǎo kè le méiyǒu?", "너희는 수강신청 다 했어?"),
], top=168, h=124, gap=14) + "<div class='pg'>8</div>")

# 9 어순
add(head("어순과 了의 자리", "gold") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;gap:18px'>
 <div class='card w' style='height:190px;padding:26px 44px'><span class='tag t'>① 동사 + 결과보어는 붙여서</span>
  <div class='zh' style='font-size:52px;margin-top:12px'><span class='x'>✗</span> 我做作业完了。 &nbsp;&nbsp; <span class='o'>○</span> 我做完作业了。</div></div>
 <div class='card w' style='height:190px;padding:26px 44px'><span class='tag'>② 목적어는 보어 뒤 (앞으로 빼도 돼요)</span>
  <div class='zh' style='font-size:52px;margin-top:12px'>我做完作业了。 &nbsp;/&nbsp; <span class='red'>作业</span>我做完了。</div></div>
 <div class='card w' style='height:190px;padding:26px 44px'><span class='tag g'>③ 了는 보통 문장 맨 끝</span>
  <div class='zh' style='font-size:52px;margin-top:12px'>我看懂<span class='gold'>了</span>。 &nbsp;/&nbsp; 你买到票<span class='gold'>了</span>吗？</div></div></div>
<div class='pg'>9</div>""")

# 10 헷갈려요 ①
add(head("헷갈려요 ① 完 · 好 · 对", "gold") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;grid-template-columns:1fr 1fr 1fr;gap:22px'>
 <div class='card' style='height:520px'><div class='zh red' style='font-size:100px;font-weight:700'>完</div>
  <div style='font-size:32px;font-weight:700;margin:8px 0 18px'>끝냈다 (끝남에 초점)</div>
  <div class='zh' style='font-size:44px'>作业做完了。</div><div class='py'>Zuòyè zuòwán le.</div><div class='ko' style='margin-top:6px'>숙제를 다 했어요.</div></div>
 <div class='card t' style='height:520px'><div class='zh teal' style='font-size:100px;font-weight:700'>好</div>
  <div style='font-size:32px;font-weight:700;margin:8px 0 18px'>잘 마쳤다 · 준비가 됐다</div>
  <div class='zh' style='font-size:44px'>作业做好了。</div><div class='py'>Zuòyè zuòhǎo le.</div><div class='ko' style='margin-top:6px'>숙제를 (잘) 해 놨어요.</div></div>
 <div class='card g' style='height:520px'><div class='zh gold' style='font-size:100px;font-weight:700'>对</div>
  <div style='font-size:32px;font-weight:700;margin:8px 0 18px'>정답이다 · 맞게 했다</div>
  <div class='zh' style='font-size:44px'>这道题做对了。</div><div class='py'>Zhè dào tí zuòduì le.</div><div class='ko' style='margin-top:6px'>이 문제를 맞게 풀었어요.</div></div></div>
<div style='position:absolute;left:67px;top:720px;width:1466px;text-align:center;font-size:34px;color:#6b7280'>맞고 틀림은 <b class='zh'>对 / 错</b>로 말해요</div>
<div class='pg'>10</div>""")

# 11 헷갈려요 ②
add(head("헷갈려요 ② 见 · 到 · 懂", "gold") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;grid-template-columns:1fr 1fr;gap:26px'>
 <div class='card' style='height:610px;padding:34px 44px'><div style='font-size:34px;font-weight:700;margin-bottom:16px' class='red'>看 (보다)</div>
  <div class='zh' style='font-size:50px;line-height:1.55'>看<b>见</b> <span style='font-size:30px' class='ko'>눈에 보였다</span><br>看<b>到</b> <span style='font-size:30px' class='ko'>보게 됐다</span><br>看<b>懂</b> <span style='font-size:30px' class='ko'>보고 이해했다</span></div>
  <div style='border-top:2px solid rgba(0,0,0,.12);margin-top:22px;padding-top:18px' class='zh'><span style='font-size:44px'>我看了一遍就看懂了。</span><div class='py'>Wǒ kàn le yí biàn jiù kàndǒng le.</div></div></div>
 <div class='card t' style='height:610px;padding:34px 44px'><div style='font-size:34px;font-weight:700;margin-bottom:16px' class='teal'>听 (듣다)</div>
  <div class='zh' style='font-size:50px;line-height:1.55'>听<b>见</b> <span style='font-size:30px' class='ko'>소리가 들렸다</span><br>听<b>懂</b> <span style='font-size:30px' class='ko'>듣고 이해했다</span><br>听<b>清楚</b> <span style='font-size:30px' class='ko'>분명히 들었다</span></div>
  <div style='border-top:2px solid rgba(0,0,0,.12);margin-top:22px;padding-top:18px' class='zh'><span style='font-size:44px'>我没听懂。</span><div class='py'>Wǒ méi tīngdǒng.</div><div class='ko' style='margin-top:4px'>못 알아들었어요.</div></div></div></div>
<div class='pg'>11</div>""")

# 12 가능보어
add(head("得 · 不를 넣으면 가능보어", "teal", "제4과 연결") + """
<div style='position:absolute;left:67px;top:172px;width:1466px'>
 <div style='display:grid;grid-template-columns:1fr 1fr 1fr;gap:18px;text-align:center;font-size:34px;font-weight:700;margin-bottom:10px'>
  <div>결과보어</div><div class='teal'>~할 수 있다 (得)</div><div class='red'>~할 수 없다 (不)</div></div>
 <div style='display:grid;grid-template-columns:1fr 1fr 1fr;gap:18px;text-align:center'>
  <div class='card w zh' style='font-size:54px;padding:20px'>听懂</div><div class='card t zh' style='font-size:54px;padding:20px'>听<b>得</b>懂</div><div class='card zh' style='font-size:54px;padding:20px'>听<b>不</b>懂</div>
  <div class='card w zh' style='font-size:54px;padding:20px'>看完</div><div class='card t zh' style='font-size:54px;padding:20px'>看<b>得</b>完</div><div class='card zh' style='font-size:54px;padding:20px'>看<b>不</b>完</div>
  <div class='card w zh' style='font-size:54px;padding:20px'>买到</div><div class='card t zh' style='font-size:54px;padding:20px'>买<b>得</b>到</div><div class='card zh' style='font-size:54px;padding:20px'>买<b>不</b>到</div></div>
 <div style='margin-top:26px;padding:0 20px'><div class='zh' style='font-size:48px'>你听得懂北京话吗？ <span class='py'>Nǐ tīng de dǒng Běijīnghuà ma?</span></div>
  <div class='zh' style='font-size:48px;margin-top:8px'>这部韩剧我今天看不完。 <span class='py'>Zhè bù Hánjù wǒ jīntiān kàn bu wán.</span></div></div></div>
<div class='pg'>12</div>""")

# 13 把·被
add(head("把자문 · 被자문에서도 써요", "gold") + rows([
 ("我把作业做完了。", "Wǒ bǎ zuòyè zuòwán le.", "저는 숙제를 다 했어요."),
 ("蛋糕被弟弟吃完了。", "Dàngāo bèi dìdi chīwán le.", "케이크는 동생이 다 먹었어요. (8과)"),
 ("票差点儿就买到了。", "Piào chàdiǎnr jiù mǎidào le.", "표를 거의 살 뻔했는데(못 샀어요). (8과)"),
 ("票差点儿没买到。", "Piào chàdiǎnr méi mǎidào.", "표를 겨우 샀어요. (8과)"),
], top=180, h=140, gap=18, color="g") + "<div class='pg'>13</div>")

# 14 한눈에 정리
add(head("한눈에 정리") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;gap:16px'>
 <div class='card' style='height:140px;padding:26px 44px;display:flex;align-items:center;gap:28px'><span class='tag' style='font-size:34px'>1</span><div style='font-size:36px'>동사 바로 뒤에 결과를 붙여요 <span class='zh' style='font-size:44px;font-weight:700'>做完 · 选好 · 买到 · 记住 · 说对 · 听懂</span></div></div>
 <div class='card t' style='height:140px;padding:26px 44px;display:flex;align-items:center;gap:28px'><span class='tag t' style='font-size:34px'>2</span><div style='font-size:36px'>부정은 <b class='zh teal' style='font-size:44px'>没(有) / 还没</b> — 부정문에는 <b class='zh'>了</b>를 쓰지 않아요</div></div>
 <div class='card g' style='height:140px;padding:26px 44px;display:flex;align-items:center;gap:28px'><span class='tag g' style='font-size:34px'>3</span><div style='font-size:36px'>묻는 말은 <b class='zh gold' style='font-size:44px'>……了吗？ / ……了没有？</b></div></div>
 <div class='card w' style='height:140px;padding:26px 44px;display:flex;align-items:center;gap:28px'><span class='tag' style='font-size:34px'>4</span><div style='font-size:36px'>사이에 <b class='zh red' style='font-size:44px'>得 / 不</b>를 넣으면 가능 · 불가능 <span class='zh' style='font-size:44px'>听得懂 / 听不懂</span></div></div></div>
<div class='pg'>14</div>""")

# 15 짝 활동
add(head("짝 활동 — 서로 물어봐요", "teal", "연습") + """
<div style='position:absolute;left:67px;top:172px;width:1466px;display:grid;grid-template-columns:1fr 1fr;gap:22px'>
 <div class='card' style='height:220px'><div class='zh' style='font-size:52px'>你做完作业了吗？</div><div class='ko' style='color:#6b7280;margin-top:8px'>숙제 다 했어요?</div></div>
 <div class='card t' style='height:220px'><div class='zh' style='font-size:52px'>你记住生词了吗？</div><div class='ko' style='color:#6b7280;margin-top:8px'>단어 기억했어요?</div></div>
 <div class='card g' style='height:220px'><div class='zh' style='font-size:52px'>你买到课本了吗？</div><div class='ko' style='color:#6b7280;margin-top:8px'>교재 샀어요?</div></div>
 <div class='card w' style='height:220px'><div class='zh' style='font-size:52px'>你听懂老师的话了吗？</div><div class='ko' style='color:#6b7280;margin-top:8px'>선생님 말씀 알아들었어요?</div></div></div>
<div class='card w' style='position:absolute;left:67px;top:650px;width:1466px;height:170px;padding:30px 44px'>
 <div style='font-size:34px;font-weight:700;margin-bottom:10px'>이렇게 대답해요</div>
 <div class='zh' style='font-size:46px'>做完了。 / 还没做完。 &nbsp; 记住了。 / 没记住。 &nbsp; 买到了。 / 没买到。</div></div>
<div class='pg'>15</div>""")

# 16 마무리
add("""<div style='position:absolute;left:0;top:0;width:24px;height:900px;background:#c8553d'></div>
<div style='position:absolute;left:24px;top:0;width:24px;height:900px;background:#2f7d86'></div>
<div style='position:absolute;left:1066px;top:68px;width:500px;height:500px;border-radius:50%;background:#fbebe5'></div>
<div style='position:absolute;left:1266px;top:384px;width:400px;height:400px;border-radius:50%;background:#e3f1f2'></div>
<div style='position:absolute;left:146px;top:270px;font-size:96px;font-weight:700'>연습문제를 풀어 봐요</div>
<div style='position:absolute;left:146px;top:430px;font-size:44px;line-height:1.6;color:#4b5563'>심화학습 ▸ <b class='red'>결과보어</b> ▸ 연습문제<br>정답은 ‘정답·해설’에서 확인해요</div>
<div class='zh red' style='position:absolute;left:146px;top:640px;font-size:60px;font-weight:700'>做完了吗？ 做好了吗？</div>""")

import re as _re
for i, b in enumerate(slides, 1):
    b = _re.sub(r"<div class='pg'>\d+</div>", "<div class='pg'>%d</div>" % i, b)
    open(os.path.join(OUT, "%02d.html" % i), "w", encoding="utf-8").write(
        "<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><style>%s</style></head><body>%s</body></html>" % (CSS, b))
print(len(slides), "slides")
