# -*- coding: utf-8 -*-
# 동량보어와 시량보어 연습문제(files/lesson101-practice.pdf)의 정답·해설 HTML 생성
import os, re
OUT = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(OUT, "make.py"), encoding="utf-8").read()
CSS = re.search(r'CSS = """(.*?)"""', src, re.S).group(1)
CSS += """
h2.teal { border-left-color: #2f7d86; background: #e6f1f2; }
h2.gold { border-left-color: #b5832f; background: #f8efdc; }
td.q { font-family: 'Microsoft YaHei','Malgun Gothic',sans-serif; }
.note { color: #6b5f55; font-size: 9.5pt; }
"""
def A(x): return "<span class='ans'>%s</span>" % x
def zh(x): return "<span class='zh'>%s</span>" % x
def table(head, rows, widths):
    t = "<table><tr>" + "".join("<th style='width:%s'>%s</th>" % (w, h) for h, w in zip(head, widths)) + "</tr>"
    for r in rows:
        t += "<tr>" + "".join("<td%s>%s</td>" % (" class='c'" if i == 0 else "", c) for i, c in enumerate(r)) + "</tr>"
    return t + "</table>"

P = []
P.append("<h1>동량보어와 시량보어 연습문제 · 정답과 해설</h1>")
P.append("<p class='sub'>교양중국어2 · 제1과 보충 학습지 정답 (Part 1 동량보어 · Part 2 시량보어 · 마무리 과제)</p>")

# ─── Part 1
P.append("<h2>Part 1 동량보어 — 동작의 횟수 (몇 번?)</h2>")
P.append("<div class='box key'><p><b>핵심</b> &nbsp;일반 명사: <span class='zh'>동사 + 횟수 + 명사</span> · 인칭대명사: <span class='zh'>동사 + 대명사 + 횟수</span> · 장소: 횟수가 <b>앞·뒤 모두</b> 가능</p></div>")
P.append("<h3>A. 알맞은 양사 넣기</h3>")
P.append(table(["번호", "정답", "해설"], [
 ("1", A("遍"), "처음부터 끝까지 한 번 ‘통째로’ 읽는 것 → <span class='zh'>遍</span>"),
 ("2", A("次"), "일반적인 횟수 → <span class='zh'>次</span> <span class='note'>(趟도 가능: 去两趟图书馆)</span>"),
 ("3", A("下"), "‘잠깐 ~해 보다’의 짧은 동작 → <span class='zh'>等一下</span>"),
 ("4", A("趟"), "갔다 오는 왕복 한 번 → <span class='zh'>去一趟</span> <span class='note'>(次도 가능)</span>"),
 ("5", A("遍"), "처음부터 끝까지 다시 한 번 → <span class='zh'>说一遍</span>"),
 ("6", A("次"), "경험(<span class='zh'>过</span>)의 횟수 → <span class='zh'>去过几次</span>"),
 ("7", A("次"), "영화 보는 횟수 → <span class='zh'>看几次电影</span>"),
 ("8", A("下"), "‘좀 쉬자’ → <span class='zh'>休息一下</span>"),
], ["10%", "14%", ""]))
P.append("<h3>B. 어순 맞추기</h3>")
P.append(table(["번호", "정답", "해설"], [
 ("1", zh(A("你一个星期去几次图书馆？")) + "<br><span class='note'>또는</span> " + zh(A("你一个星期去图书馆几次？")), "시간(<span class='zh'>一个星期</span>)은 동사 앞, 장소(<span class='zh'>图书馆</span>)는 횟수 앞·뒤 모두 가능"),
 ("2", zh(A("我去过两次北京。")) + "<br>" + zh(A("我去过北京两次。")), "<span class='zh'>过</span>는 동사 바로 뒤. 장소 목적어라서 두 순서 모두 가능"),
 ("3", zh(A("我找过他三次。")), "인칭대명사(<span class='zh'>他</span>)는 <b>횟수 앞</b>: 동사 + 他 + 三次"),
 ("4", zh(A("这个月我看了三次电影。")) + "<br><span class='note'>또는</span> " + zh(A("我这个月看了三次电影。")), "일반 명사는 <b>횟수 뒤</b>: 看了 + 三次 + 电影"),
 ("5", zh(A("上个月他点了十多次外卖。")), "<span class='zh'>十多次</span> = 열 번 남짓. 횟수 + 명사 순서는 4번과 같아요"),
], ["10%", "40%", ""]))
P.append("<h3>C. 틀린 곳 고치기</h3>")
P.append(table(["번호", "틀린 문장 → 바른 문장", "해설"], [
 ("1", zh("我去中国过两次。") + "<br>→ " + zh(A("我去过两次中国。")) + " <span class='note'>(또는 我去过中国两次。)</span>", "<span class='zh'>过</span>는 동사 <span class='zh'>去</span> 바로 뒤에 붙여요."),
 ("2", zh("我找过两次他。") + "<br>→ " + zh(A("我找过他两次。")), "인칭대명사 목적어는 횟수 <b>앞</b>에 와요."),
 ("3", zh("我一个月看电影三次。") + "<br>→ " + zh(A("我一个月看三次电影。")), "일반 명사 목적어는 횟수 <b>뒤</b>에 와요."),
 ("4", zh("老师，请说再一遍。") + "<br>→ " + zh(A("老师，请再说一遍。")), "<span class='zh'>再</span>는 동사 <b>앞</b>에 놓아요."),
], ["10%", "48%", ""]))
P.append("<h3>D. 묻고 대답하기 (짝 활동) — 예시 답</h3>")
P.append(table(["번호", "질문", "예시 답"], [
 ("1", zh("你一个星期去几次学校？"), zh(A("我一个星期去三次学校。"))),
 ("2", zh("你一个月看几次电影？"), zh(A("我一个月看两次电影。"))),
 ("3", zh("你一个星期点几次外卖？上个星期呢？"), zh(A("我一个星期点两次外卖。上个星期点了一次。"))),
 ("4", zh("你去过几次中国？"), zh(A("我去过一次中国。")) + " <span class='note'>(안 가 봤다면: 我去过两次日本。)</span>"),
 ("5", zh("这学期的课文你读了几遍？"), zh(A("这学期的课文我读了三遍。"))),
], ["10%", "42%", ""]))
P.append("<p class='note'>※ D는 정답이 하나가 아니에요. ‘숫자 + 次/遍 + 목적어’ 순서가 맞으면 정답으로 해 주세요.</p>")
P.append("<h3>E. 우리말을 중국어로</h3>")
P.append(table(["번호", "우리말", "정답"], [
 ("1", "저는 일주일에 세 번 편의점에 가요.", zh(A("我一个星期去三次便利店。")) + "<br><span class='note'>또는</span> " + zh(A("我一个星期去便利店三次。"))),
 ("2", "이 책을 저는 두 번 읽었어요.", zh(A("这本书我看了两遍。")) + " <span class='note'>(看 대신 读도 가능)</span>"),
 ("3", "저는 베이징에 두 번 가 봤어요.", zh(A("我去过两次北京。")) + "<br>" + zh(A("我去过北京两次。"))),
 ("4", "그는 지난달에 배달 음식을 열 번 넘게 시켰어요.", zh(A("他上个月点了十多次外卖。"))),
 ("5", "저는 그에게 전화를 세 번 했어요.", zh(A("我给他打了三次电话。")) + "<br><span class='note'>‘그에게’는 <span class='zh'>给他</span>로 동사 앞에 놓아요.</span>"),
], ["10%", "40%", ""]))

# ─── Part 2
P.append("<h2 class='teal pb'>Part 2 시량보어 — 시간의 길이 (얼마 동안?)</h2>")
P.append("<div class='box key'><p><b>핵심</b> &nbsp;일반 명사: <span class='zh'>동사 + 시량 + (的) + 명사</span> · 반복형: <span class='zh'>동사 + 목적어 + 동사 + 시량</span> · 인칭대명사: <span class='zh'>동사 + 대명사 + 시량</span><br>"
         "<span class='note'>个를 붙이는 말: 小时·星期·月 &nbsp;|&nbsp; 个를 붙이지 않는 말: 天·年·分钟</span></p></div>")
P.append("<h3>A. 알맞은 시간 단어 넣기</h3>")
P.append(table(["번호", "정답", "해설"], [
 ("1", A("个小时"), "잠자는 시간 → <span class='zh'>八个小时</span> (小时 앞에는 个)"),
 ("2", A("天"), "감기 앓은 기간 → <span class='zh'>三天</span> (天은 个 없이)"),
 ("3", A("年"), "<span class='zh'>半年</span> <span class='note'>(个月도 가능: 半个月)</span>"),
 ("4", A("分钟"), "<span class='zh'>二十分钟</span> (分钟은 个 없이)"),
 ("5", A("年"), "<span class='zh'>两年</span> <span class='note'>(个月·天도 말이 되면 가능)</span>"),
 ("6", A("分钟"), "학교까지 걷는 시간 → <span class='zh'>十分钟</span>"),
 ("7", A("年"), "<span class='zh'>三年了</span> <span class='note'>(个月도 가능)</span> — 문장 끝 <span class='zh'>了</span>는 ‘지금까지 그렇다’"),
 ("8", A("个小时"), "수업 시간 → <span class='zh'>两个小时</span>"),
], ["10%", "16%", ""]))
P.append("<h3>B. 어순 맞추기</h3>")
P.append(table(["번호", "정답", "해설"], [
 ("1", zh(A("我等了他一个小时。")), "인칭대명사(<span class='zh'>他</span>)는 시량 <b>앞</b>: 等了 + 他 + 一个小时"),
 ("2", zh(A("他每天睡八个小时。")), "시간(<span class='zh'>每天</span>)은 동사 앞, 시량은 동사 뒤"),
 ("3", zh(A("我在北京住了三年。")), "장소 <span class='zh'>在北京</span>은 동사 앞"),
 ("4", zh(A("她学了半年汉语。")) + "<br><span class='note'>또는</span> " + zh(A("她汉语学了半年。")), "목적어를 앞으로 빼서 <span class='zh'>汉语学了半年</span>으로도 말해요."),
], ["10%", "38%", ""]))
P.append("<h3>C. 틀린 곳 고치기</h3>")
P.append(table(["번호", "틀린 문장 → 바른 문장", "해설"], [
 ("1", zh("我学汉语两年。") + "<br>→ " + zh(A("我学了两年汉语。")) + "<br><span class='note'>또는</span> " + zh(A("我学汉语学了两年。")), "시량이 있으면 동사 뒤에 <span class='zh'>了</span>를 붙여요. 목적어를 쓰려면 <b>동사를 한 번 더 반복</b>해요."),
 ("2", zh("我等他了一个小时。") + "<br>→ " + zh(A("我等了他一个小时。")), "<span class='zh'>了</span>는 동사 바로 뒤, 그 다음에 대명사 + 시량 순서예요."),
], ["10%", "48%", ""]))
P.append("<h3>D. 묻고 대답하기 (짝 활동) — 예시 답</h3>")
P.append(table(["번호", "질문", "예시 답"], [
 ("1", zh("你每天学习几个小时？"), zh(A("我每天学习两个小时。"))),
 ("2", zh("你每天看视频看多长时间？"), zh(A("我每天看视频看一个小时。")) + "<br>" + zh(A("我每天看一个小时(的)视频。"))),
 ("3", zh("你每天睡几个小时？"), zh(A("我每天睡七个小时。"))),
 ("4", zh("你每天坐多长时间(的)车？"), zh(A("我每天坐一个小时(的)车。"))),
 ("5", zh("你学汉语学了多长时间了？"), zh(A("我学汉语学了三个月了。"))),
], ["10%", "42%", ""]))
P.append("<p class='note'>※ D도 정답이 하나가 아니에요. 시량이 동사 뒤에 오고, 시간 단어(个小时/天/年…)가 맞으면 정답이에요.</p>")
P.append("<h3>E. 우리말을 중국어로</h3>")
P.append(table(["번호", "우리말", "정답"], [
 ("1", "저는 매일 30분 동안 운동을 합니다.", zh(A("我每天运动三十分钟。"))),
 ("2", "그는 나를 한 시간 기다렸어요.", zh(A("他等了我一个小时。"))),
 ("3", "저는 중국어를 반년 배웠어요.", zh(A("我学了半年汉语。")) + "<br>" + zh(A("我学汉语学了半年。"))),
 ("4", "우리는 중국어를 3년 넘게 공부했어요.", zh(A("我们学了三年多汉语。"))),
 ("5", "저는 베이징에서 3년 살았어요.", zh(A("我在北京住了三年。"))),
], ["10%", "40%", ""]))

# ─── 마무리 과제
P.append("<h2 class='gold'>마무리 과제 — 예시 답</h2>")
P.append(table(["활동", "일주일에 몇 번", "한 번에 얼마나", "문장 (예시)"], [
 ("看视频", "5번", "1시간", zh(A("我一个星期看五次视频，每次看一个小时。"))),
 ("打工 / 学习", "5번", "3시간", zh(A("我一个星期学习五次，每次学习三个小时。"))),
 ("睡觉", "7번", "8시간", zh(A("我一个星期睡七次觉，每次睡八个小时。")) + "<br><span class='note'>또는</span> " + zh(A("我每天睡八个小时。"))),
], ["16%", "16%", "18%", ""]))
P.append("<h3>세 가지 문형 예시</h3>")
P.append(table(["문형", "예시 문장"], [
 ("동량보어 (次·遍) 3개", zh(A("我一个星期运动三次。")) + "<br>" + zh(A("我一个星期看五次视频。")) + "<br>" + zh(A("这个月我去了两次图书馆。"))),
 ("시량보어 (个小时·分钟 등) 3개", zh(A("我每天看视频看一个小时。")) + "<br>" + zh(A("我每天睡八个小时。")) + "<br>" + zh(A("我每天学习三个小时。"))),
 ("就 / 才를 쓴 문장 2개", zh(A("我学了十分钟就累了。")) + " <span class='note'>(就: 생각보다 빨리·적게)</span><br>" + zh(A("他睡了十个小时才起床。")) + " <span class='note'>(才: 생각보다 늦게·많이)</span>"),
], ["30%", ""]))
P.append("<div class='box'><p><b>1분 말하기</b> &nbsp;‘我的一个星期’ — 동량보어 3번, 시량보어 3번 이상을 넣어요.<br>"
         "<span class='note'>예)</span> " + zh("我一个星期运动三次，每次运动一个小时。我每天睡八个小时。我一个星期去两次图书馆，每次学习三个小时。") + "</p></div>")

open(os.path.join(OUT, "answers_dl.html"), "w", encoding="utf-8").write(
    "<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><title>동량보어와 시량보어 정답과 해설</title><style>%s</style></head><body>%s</body></html>" % (CSS, "".join(P)))
print("ok")
