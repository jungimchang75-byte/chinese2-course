# -*- coding: utf-8 -*-
# 결과보어 보충자료·연습문제·정답 HTML 생성 → Edge로 PDF 변환(변환은 make.ps1 참고)
import html, os
OUT = os.path.dirname(os.path.abspath(__file__))

CSS = """
@page { size: A4; margin: 13mm 14mm 13mm 14mm; }
* { box-sizing: border-box; }
body { font-family: 'Malgun Gothic','맑은 고딕','Microsoft YaHei',sans-serif; font-size: 11pt; line-height: 1.5; color: #2b2420; margin: 0; }
h1 { font-size: 20pt; margin: 0 0 2mm; color: #b5432f; }
.sub { color: #6b5f55; margin: 0 0 5mm; font-size: 10.5pt; }
h2 { font-size: 13pt; margin: 4.5mm 0 1.5mm; padding: 1.2mm 3mm; background: #f6ece4; border-left: 3mm solid #b5432f; page-break-after: avoid; }
h3 { font-size: 11.5pt; margin: 4mm 0 1mm; color: #b5432f; page-break-after: avoid; }
p { margin: 1.2mm 0; }
.zh { font-family: 'Microsoft YaHei','Malgun Gothic',sans-serif; font-size: 12pt; }
.py { color: #8a7d70; font-size: 9.5pt; }
.box { border: 1px solid #d9c9b3; background: #fffaf2; border-radius: 2mm; padding: 2.5mm 4mm; margin: 2mm 0; page-break-inside: avoid; }
.key { background: #fff3cd; border-color: #e6cf85; }
.warn { background: #fdeceb; border-color: #e2b0ac; }
table { border-collapse: collapse; width: 100%; margin: 2mm 0; page-break-inside: avoid; }
th, td { border: 1px solid #cdbfa9; padding: 1mm 2mm; vertical-align: top; font-size: 10pt; }
th { background: #f1ece2; text-align: center; }
td.c { text-align: center; }
.ex { margin: 1mm 0 1mm 4mm; }
ol.q { margin: 1mm 0 1mm 0; padding-left: 7mm; }
ol.q li { margin: 1.6mm 0; page-break-inside: avoid; }
.blank { display: inline-block; min-width: 14mm; border-bottom: 1px solid #2b2420; text-align: center; color: #b5432f; font-weight: 700; }
.line { display: block; border-bottom: 1px solid #aaa; height: 6.5mm; }
.bank { text-align: center; font-size: 13pt; letter-spacing: 1mm; padding: 2mm; border: 1.5px dashed #b5432f; border-radius: 2mm; margin: 2mm 0; }
.name { text-align: right; font-size: 10.5pt; margin-bottom: 2mm; }
.ans { color: #b5432f; font-weight: 700; }
.small { font-size: 9.5pt; color: #6b5f55; }
.pb { page-break-before: always; }
"""

def page(title, body):
    return "<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><title>%s</title><style>%s</style></head><body>%s</body></html>" % (title, CSS, body)

def b(s): return "<span class='blank'>%s</span>" % s
def zh(s): return "<span class='zh'>%s</span>" % s
def ex(z, py, ko):
    return "<p class='ex'>%s<br><span class='py'>%s</span> &nbsp;%s</p>" % (zh(z), py, ko)

# ───────────────────────── 보충자료 ─────────────────────────
S = []
S.append("<h1>결과보어 보충자료 <span style='font-size:12pt;color:#6b5f55'>结果补语 jiéguǒ bǔyǔ</span></h1>")
S.append("<p class='sub'>교양중국어2 · 심화학습 · 제1~9과에 나온 결과보어 중심 (초급)</p>")

S.append("<h2>1. 결과보어란?</h2>")
S.append("<div class='box key'><p><b>동사 바로 뒤에 붙어서 그 동작의 ‘결과’를 알려 주는 말</b>이에요.</p>"
         "<p style='text-align:center;font-size:13pt'><b>주어 + 동사 + 결과보어 (+ 목적어) + 了</b></p></div>")
S.append("<p>한국어의 ‘~해 버리다, ~해 내다, ~다 하다’처럼, 동작이 <b>어떻게 끝났는지</b>를 한마디로 붙여요. 동사와 결과보어는 한 덩어리라서 <b>사이에 다른 말을 넣을 수 없어요</b>.</p>")
S.append(ex("我做完作业了。", "Wǒ zuòwán zuòyè le.", "숙제를 다 했어요. (做 + 完 = 하다 + 끝나다)"))
S.append(ex("你选好课了吗？", "Nǐ xuǎnhǎo kè le ma?", "수강신청 다 했어요? (选 + 好 = 고르다 + 잘 끝나다)"))

S.append("<h2>2. 자주 쓰는 결과보어</h2>")
S.append("<p class='small'>★ 표시는 제1~9과 수업 자료에 나온 표현이에요.</p>")
rows = [
 ("完 wán", "다 ~하다 (끝남)", "吃完 chīwán · 做完 zuòwán · 看完 kànwán · 写完 xiěwán", "★ 作业你做完了吗？(1과) / 蛋糕被弟弟吃完了。(8과)"),
 ("好 hǎo", "잘 ~해 두다 (만족스럽게 완성·준비됨)", "选好 xuǎnhǎo · 准备好 zhǔnbèihǎo · 办好 bànhǎo · 想好 xiǎnghǎo", "★ 你选好课了吗？(1과) / 你准备好了吗？(3과)"),
 ("到 dào", "~해 내다 (목적 달성)", "买到 mǎidào · 找到 zhǎodào · 看到 kàndào · 听到 tīngdào", "★ 课本都买到了吗？(1과) / 票差点儿就买到了。(8과)"),
 ("住 zhù", "~해 두다 (붙잡아 고정·기억)", "记住 jìzhù · 站住 zhànzhù · 拿住 názhù", "★ 生词你都记住了吗？(1과)"),
 ("对 duì", "맞게 ~하다", "说对 shuōduì · 做对 zuòduì · 写对 xiěduì", "★ 今天是九月五号，我说对了吗？(1과)"),
 ("懂 dǒng", "~해서 이해하다", "看懂 kàndǒng · 听懂 tīngdǒng", "★ 我看了一遍就看懂了。(5과) / 你听得懂北京话吗？(4과)"),
 ("会 huì", "~해서 할 줄 알게 되다", "学会 xuéhuì", "★ 这个小孩子很聪明，一学就会。(1과)"),
]
t = "<table><tr><th style='width:14%'>보어</th><th style='width:22%'>뜻</th><th style='width:32%'>예</th><th>수업에 나온 문장</th></tr>"
for r in rows:
    t += "<tr><td class='c zh'><b>%s</b></td><td>%s</td><td class='zh' style='font-size:10.5pt'>%s</td><td style='font-size:10pt'>%s</td></tr>" % r
t += "</table>"
S.append(t)
S.append("<h3>더 알아 두면 좋은 결과보어</h3>")
S.append("<table><tr><th style='width:14%'>보어</th><th style='width:22%'>뜻</th><th>예</th></tr>"
         "<tr><td class='c zh'><b>错 cuò</b></td><td>틀리게 ~하다</td><td class='zh' style='font-size:10.5pt'>说错 shuōcuò · 写错 xiěcuò · 听错 tīngcuò · 走错 zǒucuò</td></tr>"
         "<tr><td class='c zh'><b>见 jiàn</b></td><td>~해서 느끼다·보이다</td><td class='zh' style='font-size:10.5pt'>看见 kànjiàn (보이다) · 听见 tīngjiàn (들리다)</td></tr>"
         "<tr><td class='c zh'><b>清楚 qīngchu</b></td><td>분명하게 ~하다</td><td class='zh' style='font-size:10.5pt'>听清楚 tīng qīngchu · 看清楚 kàn qīngchu · 说清楚 shuō qīngchu</td></tr></table>")

S.append("<h2>3. 부정과 의문</h2>")
S.append("<table><tr><th style='width:16%'>구분</th><th style='width:34%'>형식</th><th>예</th></tr>"
         "<tr><td class='c'>긍정</td><td class='zh' style='font-size:10.5pt'>동사 + 결과보어 + (목적어) + 了</td><td class='zh' style='font-size:10.5pt'>我选好课了。</td></tr>"
         "<tr><td class='c'>부정</td><td class='zh' style='font-size:10.5pt'><b>没(有)</b> + 동사 + 결과보어<br>还没 + 동사 + 结果补语</td><td class='zh' style='font-size:10.5pt'>我没选好课。<br>我还没选好课。 <span class='py'>(아직 다 못 했어요)</span></td></tr>"
         "<tr><td class='c'>의문</td><td class='zh' style='font-size:10.5pt'>……了吗？<br>……了没有？</td><td class='zh' style='font-size:10.5pt'>你选好课了吗？<br>你选好课了没有？</td></tr></table>")
S.append("<div class='box warn'><p><b>⚠ 부정할 때는 不가 아니라 没(有)</b>를 써요. 결과는 ‘이미 일어난 일’이라서 그래요.</p>"
         "<p>그리고 부정문에는 <b>了를 쓰지 않아요</b>. &nbsp;✗ 我没做完作业了。 &nbsp;○ <span class='zh'>我没做完作业。</span></p></div>")

S.append("<h2>4. 목적어와 了는 어디에?</h2>")
S.append("<ul style='margin:1mm 0'>"
         "<li><b>동사 + 결과보어는 붙어 있어야 해요.</b> 목적어는 그 뒤에 와요. &nbsp;<span class='zh'>我做完作业了。</span> &nbsp;(✗ 我做作业完了。)</li>"
         "<li><b>목적어를 앞으로 빼서</b> ‘~는 말이죠’처럼 말할 수도 있어요. &nbsp;<span class='zh'>作业我做完了。</span></li>"
         "<li><b>了는 보통 문장 맨 끝</b>에 둬요. &nbsp;<span class='zh'>我看懂了。 / 你买到票了吗？</span></li></ul>")

S.append("<h2>5. 헷갈리기 쉬운 것 비교</h2>")
S.append("<table><tr><th style='width:20%'>비교</th><th>설명</th></tr>"
         "<tr><td class='c zh'>做完 / 做好</td><td><span class='zh'>做完</span> = 다 끝냈다(끝남에 초점). <span class='zh'>做好</span> = 잘 마무리했다·준비가 됐다. 숙제는 둘 다 쓸 수 있어요.</td></tr>"
         "<tr><td class='c zh'>说对 / 说好</td><td><span class='zh'>说对</span> = 정답을 말했다(맞다). <span class='zh'>好</span>는 ‘잘 완성됐다’이고, 맞고 틀림은 <span class='zh'>对 / 错</span>로 말해요.</td></tr>"
         "<tr><td class='c zh'>看见 / 看到 / 看懂</td><td><span class='zh'>看见</span> = 눈에 보였다. <span class='zh'>看到</span> = 보게 됐다(찾아서 봄). <span class='zh'>看懂</span> = 보고 이해했다.</td></tr>"
         "<tr><td class='c zh'>听见 / 听懂</td><td><span class='zh'>听见</span> = 소리가 들렸다. <span class='zh'>听懂</span> = 듣고 이해했다.</td></tr></table>")

S.append("<h2>6. 가능보어로 이어 가기 (제4과 연결)</h2>")
S.append("<p>결과보어 사이에 <b>得</b>를 넣으면 ‘~할 수 있다’, <b>不</b>를 넣으면 ‘~할 수 없다’가 돼요.</p>")
S.append("<table><tr><th style='width:30%'>결과보어</th><th style='width:35%'>~할 수 있다 (得)</th><th>~할 수 없다 (不)</th></tr>"
         "<tr><td class='c zh'>听懂 tīngdǒng</td><td class='c zh'>听得懂 tīng de dǒng</td><td class='c zh'>听不懂 tīng bu dǒng</td></tr>"
         "<tr><td class='c zh'>看完 kànwán</td><td class='c zh'>看得完 kàn de wán</td><td class='c zh'>看不完 kàn bu wán</td></tr>"
         "<tr><td class='c zh'>买到 mǎidào</td><td class='c zh'>买得到 mǎi de dào</td><td class='c zh'>买不到 mǎi bu dào</td></tr></table>")
S.append(ex("你听得懂北京话吗？", "Nǐ tīng de dǒng Běijīnghuà ma?", "베이징 말을 알아들을 수 있어요?"))
S.append(ex("这部韩剧我今天看不完。", "Zhè bù Hánjù wǒ jīntiān kàn bu wán.", "이 한국 드라마는 오늘 다 못 봐요."))

S.append("<h2>7. 把자문·被자문에서도 써요</h2>")
S.append("<p>결과보어는 동작의 결과를 말하기 때문에 把자문·被자문에 자주 같이 나와요.</p>")
S.append(ex("蛋糕被弟弟吃完了。", "Dàngāo bèi dìdi chīwán le.", "케이크는 동생이 다 먹었어요. (8과)"))
S.append(ex("我把作业做完了。", "Wǒ bǎ zuòyè zuòwán le.", "나는 숙제를 다 했어요."))

S.append("<h2>한눈에 정리</h2>")
S.append("<div class='box key'><ol style='margin:0 0 0 5mm;padding:0'>"
         "<li>동사 바로 뒤에 결과를 붙인다: <span class='zh'>做完 · 选好 · 买到 · 记住 · 说对 · 听懂</span></li>"
         "<li>부정은 <span class='zh'>没(有) / 还没</span>, 부정문에는 <span class='zh'>了</span>를 쓰지 않는다.</li>"
         "<li>의문은 <span class='zh'>……了吗？ / ……了没有？</span></li>"
         "<li>사이에 <span class='zh'>得 / 不</span>를 넣으면 가능 · 불가능 (<span class='zh'>听得懂 / 听不懂</span>)</li></ol></div>")
open(os.path.join(OUT, "supplement.html"), "w", encoding="utf-8").write(page("결과보어 보충자료", "".join(S)))

# ───────────────────────── 연습문제 · 정답 ─────────────────────────
def sec(n, title, instr=""):
    return "<h2>%s. %s</h2>%s" % (n, title, ("<p class='small'>%s</p>" % instr) if instr else "")

def build(answers):
    P = []
    P.append("<h1>결과보어 연습문제%s</h1>" % (" · 정답과 해설" if answers else ""))
    P.append("<p class='sub'>교양중국어2 · 심화학습 · 초급 · 제1~9과 중심</p>")
    if not answers:
        P.append("<p class='name'>학번 ____________ &nbsp; 이름 ____________ &nbsp; 점수 ______ / 67</p>")
    def A(x): return "<span class='ans'>%s</span>" % x
    # 1
    P.append(sec("1", "알맞은 결과보어 넣기 (각 1점)", "보기의 말을 한 번씩만 골라 빈칸에 넣으세요."))
    P.append("<div class='bank zh'>完 &nbsp;好 &nbsp;到 &nbsp;住 &nbsp;对 &nbsp;懂 &nbsp;会 &nbsp;错 &nbsp;见 &nbsp;清楚</div>")
    q1 = [
     ("作业你做%s了吗？", "(숙제를 다 끝냈어요?)", "完"),
     ("明天有考试，你准备%s了吗？", "(준비가 다 됐어요?)", "好"),
     ("这本书我找了很久才找%s。", "(오래 찾아서 겨우 찾아냈어요.)", "到"),
     ("今天的生词你都记%s了吗？", "(단어를 다 기억했어요?)", "住"),
     ("你说%s了，答案就是B。", "(맞게 말했어요.)", "对"),
     ("老师说得太快了，我没听%s。", "(알아듣지 못했어요.)", "懂"),
     ("游泳我已经学%s了。", "(배워서 할 줄 알아요.)", "会"),
     ("这个字你写%s了，应该是“学”。", "(틀리게 썼어요.)", "错"),
     ("你看%s我的手机了吗？", "(내 휴대폰을 봤어요?)", "见"),
     ("请你再说一遍，我没听%s。", "(분명하게 듣지 못했어요.)", "清楚"),
    ]
    P.append("<ol class='q'>")
    for s, ko, a in q1:
        P.append("<li>%s <span class='small'>%s</span></li>" % (zh(s % (A(a) if answers else b("&nbsp;&nbsp;&nbsp;&nbsp;"))), ko))
    P.append("</ol>")
    # 2
    P.append(sec("2", "부정문으로 바꾸기 (각 1점)", "‘没(有)’를 써서 부정문으로 바꾸세요. 了는 쓰지 않아요."))
    q2 = [("我做完作业了。", "我没做完作业。"), ("他买到票了。", "他没买到票。"), ("她选好课了。", "她没选好课。 / 她还没选好课。"),
          ("我听懂了。", "我没听懂。"), ("弟弟吃完饭了。", "弟弟没吃完饭。"), ("他记住这个词了。", "他没记住这个词。")]
    P.append("<ol class='q'>")
    for s, a in q2:
        P.append("<li>%s <span class='py'>→</span> %s</li>" % (zh(s), (zh(A(a)) if answers else "<span class='line'></span>")))
    P.append("</ol>")
    # 3
    P.append(sec("3", "의문문 만들기 (각 2점)", "‘……了吗？’와 ‘……了没有？’ 두 가지로 질문을 만드세요."))
    q3 = [("你做完作业了。", "你做完作业了吗？ / 你做完作业了没有？"), ("他看懂这本书了。", "他看懂这本书了吗？ / 他看懂这本书了没有？"), ("你们选好课了。", "你们选好课了吗？ / 你们选好课了没有？")]
    P.append("<ol class='q'>")
    for s, a in q3:
        P.append("<li>%s<br>%s</li>" % (zh(s), (zh(A(a)) if answers else "<span class='line'></span><span class='line'></span>")))
    P.append("</ol>")
    # 4
    P.append(sec("4", "틀린 곳 고치기 (각 2점)", "틀린 문장은 바르게 고치고, 맞는 문장에는 ‘○’ 하세요."))
    q4 = [("我没吃完了饭。", "我没吃完饭。", "부정문에는 了를 쓰지 않아요."),
          ("昨天我不做完作业。", "昨天我没做完作业。", "이미 일어난 일의 부정은 不가 아니라 没."),
          ("作业我完做了。", "作业我做完了。", "결과보어는 동사 바로 뒤에 와요."),
          ("他买了到票。", "他买到票了。 / 他买到了票。", "동사와 결과보어(买到) 사이에 了를 넣지 않아요."),
          ("这部电视剧我看懂了。", "○ (맞는 문장)", "看懂 + 了, 어순이 바르고 의미도 자연스러워요."),
          ("我还没选好了课。", "我还没选好课。", "还没 뒤에는 了를 쓰지 않아요.")]
    P.append("<ol class='q'>")
    for s, a, why in q4:
        if answers:
            P.append("<li>%s &nbsp;→ %s<br><span class='small'>%s</span></li>" % (zh(s), zh(A(a)), why))
        else:
            P.append("<li>%s<br><span class='line'></span></li>" % zh(s))
    P.append("</ol>")
    # 5
    P.append(sec("5", "순서 맞추기 (각 2점)", "단어를 바르게 배열해 문장을 만드세요."))
    q5 = [("做完 / 我 / 作业 / 了", "我做完作业了。"), ("买到 / 票 / 没 / 他", "他没买到票。"), ("好 / 你 / 课 / 选 / 了 / 吗", "你选好课了吗？"),
          ("懂 / 听 / 没 / 我 / 老师的话", "我没听懂老师的话。"), ("记住 / 吗 / 了 / 你 / 生词 / 都", "你都记住生词了吗？ / 生词你都记住了吗？")]
    P.append("<ol class='q'>")
    for s, a in q5:
        P.append("<li>%s<br>%s</li>" % (zh(s), (zh(A(a)) if answers else "<span class='line'></span>")))
    P.append("</ol>")
    # 6
    P.append(sec("6", "가능보어 빈칸 (각 1점)", "得 · 不 · 懂 · 完 중에서 골라 넣으세요. (한 칸에 한 글자, 또는 두 글자)"))
    q6 = [("这个汉字太难了，我看%s。", "(못 알아보겠어요.)", "不懂"), ("他说得很慢，我听%s。", "(알아들을 수 있어요.)", "得懂"),
          ("三十个饺子，我一个人吃%s。", "(다 못 먹어요.)", "不完"), ("你听%s北京话吗？", "(알아들을 수 있어요?)", "得懂")]
    P.append("<ol class='q'>")
    for s, ko, a in q6:
        P.append("<li>%s <span class='small'>%s</span></li>" % (zh(s % (A(a) if answers else b("&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"))), ko))
    P.append("</ol>")
    # 7
    P.append(sec("7", "중국어로 쓰기 (각 2점)", "결과보어를 넣어 중국어로 쓰세요."))
    q7 = [("숙제를 다 했어요?", "你做完作业了吗？ / 作业你做完了吗？"), ("저는 아직 수강신청을 다 못 했어요.", "我还没选好课。"),
          ("이 단어를 기억했어요?", "你记住这个词了吗？ / 这个词你记住了吗？"), ("저는 표를 못 샀어요.", "我没买到票。"),
          ("저는 선생님 말씀을 못 알아들었어요.", "我没听懂老师的话。")]
    P.append("<ol class='q'>")
    for s, a in q7:
        P.append("<li>%s<br>%s</li>" % (s, (zh(A(a)) if answers else "<span class='line'></span>")))
    P.append("</ol>")
    # 8
    P.append(sec("8", "내 문장 만들기 (각 3점)", "상황에 맞게 결과보어를 넣어 한 문장씩 쓰세요. (정답은 여러 가지예요)"))
    q8 = [("친구에게 밥을 다 먹었는지 물어보기", "你吃完饭了吗？"), ("아직 책을 다 못 샀다고 말하기", "我还没买到书。 / 我还没买好书。"), ("선생님 말씀이 분명하게 안 들렸다고 말하기", "我没听清楚老师的话。")]
    P.append("<ol class='q'>")
    for s, a in q8:
        P.append("<li>%s<br>%s</li>" % (s, ("<span class='small'>예시:</span> " + zh(A(a)) if answers else "<span class='line'></span>")))
    P.append("</ol>")
    if answers:
        P.append("<div class='box'><p><b>채점 안내</b> &nbsp;1번 10점 · 2번 6점 · 3번 6점 · 4번 12점 · 5번 10점 · 6번 4점 · 7번 10점 · 8번 9점 &nbsp;= 합계 67점</p></div>")
    return "".join(P)

open(os.path.join(OUT, "practice.html"), "w", encoding="utf-8").write(page("결과보어 연습문제", build(False)))
open(os.path.join(OUT, "answers.html"), "w", encoding="utf-8").write(page("결과보어 연습문제 정답과 해설", build(True)))
print("ok")
