# -*- coding: utf-8 -*-
# 连……都/也 연습문제 · 정답과 해설 HTML 생성 → make.ps1 이 Edge로 PDF 변환(files/lesson101-lian-practice.pdf, lesson101-lian-answers.pdf)
import os, re
OUT = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(OUT, "..", "결과보어자료", "make.py"), encoding="utf-8").read()
CSS = re.search(r'CSS = """(.*?)"""', src, re.S).group(1)

def page(title, body):
    return "<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><title>%s</title><style>%s</style></head><body>%s</body></html>" % (title, CSS, body)
def b(s): return "<span class='blank'>%s</span>" % s
def zh(s): return "<span class='zh'>%s</span>" % s
def sec(n, title, instr=""):
    return "<h2>%s. %s</h2>%s" % (n, title, ("<p class='small'>%s</p>" % instr) if instr else "")
def A(x): return "<span class='ans'>%s</span>" % x
SP = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"
TOTAL = 57

def build(answers):
    P = []
    P.append("<h1>连……都/也 연습문제%s</h1>" % (" · 정답과 해설" if answers else ""))
    P.append("<p class='sub'>교양중국어2 · 심화학습 · 초급 · 제1과·제8과 중심</p>")
    if not answers:
        P.append("<p class='name'>학번 ____________ &nbsp; 이름 ____________ &nbsp; 점수 ______ / %d</p>" % TOTAL)
    # 1
    P.append(sec("1", "连 · 都 · 也 넣기 (각 1점)", "빈칸에 连 · 都 · 也 중 알맞은 한 글자를 넣으세요. (都와 也가 둘 다 되면 하나만 써도 돼요)"))
    q1 = [("他不会写汉字，%s“一”都不会写。", "连", "‘一’은 가장 쉬운 글자라서 극단의 예. 连을 맨 앞에 붙여요."),
          ("这个学生非常用功，连别人休息的时候%s在学习。", "都 / 也", "连 뒤에는 都나 也가 짝으로 와요."),
          ("他很关心家人，连很小的事%s记得。", "都 / 也", "连……都/也: 아주 작은 일까지도 기억해요."),
          ("今天特别忙，我%s午饭也在办公室吃。", "连", "주어 뒤에 连을 써서 ‘점심까지도’를 강조해요."),
          ("电影太感人了，连平时不爱哭的人%s哭了。", "都 / 也", "‘평소 잘 안 우는 사람’이 극단의 예예요."),
          ("她学习很认真，%s周末都来学校学习。", "连", "周末가 극단의 예, 앞에 连이 필요해요.")]
    P.append("<ol class='q'>")
    for s, a, why in q1:
        P.append("<li>%s%s</li>" % (zh(s % (A(a) if answers else b(SP))), ("<br><span class='small'>%s</span>" % why) if answers else ""))
    P.append("</ol>")
    # 2
    P.append(sec("2", "不 · 没 넣기 (각 1점)", "빈칸에 不 또는 没를 넣으세요. (이미 일어난 일은 没, 습관·상태는 不)"))
    q2 = [("孩子不舒服，连水都%s喝。", "不", "지금 아파서 안 마시는 상태 → 不."),
          ("今天太忙了，我连今天的作业都%s做。", "没", "이미 지나간 일(못 했다) → 没."),
          ("早上起晚了，我连早饭都%s吃就去上班了。", "没", "이미 일어난 일 → 没 (먹지 못하고 출근했다)."),
          ("他平时不爱说话，连在家里都%s说话。", "不", "‘평소’ 습관 → 不."),
          ("他最近对学习没兴趣，连在教室里都%s学习。", "不", "요즘의 상태 → 不."),
          ("他最近很忙，连周末都%s休息。", "不", "요즘 계속되는 상황 → 不 (쉬지 않는다).")]
    P.append("<ol class='q'>")
    for s, a, why in q2:
        P.append("<li>%s%s</li>" % (zh(s % (A(a) if answers else b(SP))), ("<br><span class='small'>%s</span>" % why) if answers else ""))
    P.append("</ol>")
    # 3
    P.append(sec("3", "극단의 예 고르기 (각 1점)", "보기에서 알맞은 말을 한 번씩만 골라 빈칸에 넣으세요."))
    P.append("<div class='bank zh'>一句汉语 &nbsp;星期天 &nbsp;晚上十点 &nbsp;中国人 &nbsp;简单的字 &nbsp;不怕冷的人</div>")
    q3 = [("我刚来中国的时候，连%s也不会说。", "一句汉语", "중국어 한 마디도 못 했다는 뜻."),
          ("他工作很忙，连%s都得上班。", "星期天", "쉬는 날인 일요일에도 출근."),
          ("这家饭店太受欢迎了，连%s都还有人排队。", "晚上十点", "밤 10시에도 줄을 설 만큼 인기."),
          ("她中文说得很自然，连%s也听不出来她是外国人。", "中国人", "중국 사람조차 외국인인 줄 모른다."),
          ("他刚开始学汉语，连%s也不认识。", "简单的字", "쉬운 글자도 모른다."),
          ("今天特别冷，连%s都穿上了厚衣服。", "不怕冷的人", "추위를 안 타는 사람까지 두꺼운 옷을 입었다.")]
    P.append("<ol class='q'>")
    for s, a, why in q3:
        P.append("<li>%s%s</li>" % (zh(s % (A(a) if answers else b(SP + SP))), ("<br><span class='small'>%s</span>" % why) if answers else ""))
    P.append("</ol>")
    # 4
    P.append(sec("4", "순서 맞추기 (각 2점)", "단어를 바르게 배열해 문장을 만드세요."))
    q4 = [("连 / 他 / 不认识 / 简单的字 / 也", "他连简单的字也不认识。"),
          ("星期天 / 连 / 上班 / 他 / 都 / 得", "他连星期天都得上班。"),
          ("我 / 都 / 今天的作业 / 没做 / 连", "我连今天的作业都没做。"),
          ("孩子 / 水 / 连 / 喝 / 不 / 都", "孩子连水都不喝。"),
          ("连 / 他 / 早饭 / 没 / 也 / 吃", "他连早饭也没吃。")]
    P.append("<ol class='q'>")
    for s, a in q4:
        P.append("<li>%s<br>%s</li>" % (zh(s), (zh(A(a)) if answers else "<span class='line'></span>")))
    P.append("</ol>")
    # 5
    P.append(sec("5", "틀린 곳 고치기 (각 2점)", "틀린 문장은 바르게 고치고, 맞는 문장에는 ‘○’ 하세요."))
    q5 = [("我连一句汉语不会说。", "我连一句汉语也不会说。", "连 뒤에는 都나 也가 꼭 필요해요."),
          ("他工作很忙，连星期天得上班。", "他工作很忙，连星期天都得上班。", "都/也가 빠졌어요. 동사구 바로 앞에 넣어요."),
          ("昨天太忙了，我连晚饭都不吃就睡了。", "昨天太忙了，我连晚饭都没吃就睡了。", "이미 지나간 일(어제)이라 不가 아니라 没."),
          ("他刚开始学汉语，连简单的字也没认识。", "他刚开始学汉语，连简单的字也不认识。", "认识의 부정은 늘 不认识예요."),
          ("他在哪儿都看手机，连上厕所的时候都看手机。", "○ (맞는 문장)", "连……都 + 동사구, 어순이 바르고 뜻도 자연스러워요.")]
    P.append("<ol class='q'>")
    for s, a, why in q5:
        if answers:
            P.append("<li>%s &nbsp;→ %s<br><span class='small'>%s</span></li>" % (zh(s), zh(A(a)), why))
        else:
            P.append("<li>%s<br><span class='line'></span></li>" % zh(s))
    P.append("</ol>")
    # 6
    P.append(sec("6", "중국어로 쓰기 (각 2점)", "连……都/也를 넣어 중국어로 쓰세요."))
    q6 = [("저는 오늘 너무 바빠서 점심도 못 먹었어요.", "我今天太忙了，连午饭都没吃。"),
          ("그는 일요일에도 출근해야 해요.", "他连星期天都得上班。"),
          ("이 책은 쉬워서 막 배우기 시작한 학생도 알아볼 수 있어요.", "这本书很简单，连刚开始学汉语的学生都看得懂。"),
          ("저는 중국에 처음 왔을 때 중국어 한 마디도 못 했어요.", "我刚来中国的时候，连一句汉语也不会说。"),
          ("그는 요즘 바빠서 주말에도 쉬지 않아요.", "他最近很忙，连周末都不休息。")]
    P.append("<ol class='q'>")
    for s, a in q6:
        P.append("<li>%s<br>%s</li>" % (s, (zh(A(a)) if answers else "<span class='line'></span>")))
    P.append("</ol>")
    # 7
    P.append(sec("7", "내 문장 만들기 (각 3점)", "상황에 맞게 连……都/也를 넣어 한 문장씩 쓰세요. (정답은 여러 가지예요)"))
    q7 = [("너무 바빠서(피곤해서) 못 한 일을 ‘连……都没……’로 말하기", "我今天太累了，连澡都没洗就睡了。 / 我昨天太忙了，连饭都没吃。"),
          ("지금 내 중국어 실력을 ‘连……也/都……’로 말하기", "我刚开始学汉语，连简单的句子也不会说。"),
          ("빈칸 채우기: 他会说英语、汉语、日语、西班牙语，连____都会说。", "…连韩语都会说。 / …连法语都会说。")]
    P.append("<ol class='q'>")
    for s, a in q7:
        P.append("<li>%s<br>%s</li>" % (s, ("<span class='small'>예시:</span> " + zh(A(a)) if answers else "<span class='line'></span>")))
    P.append("</ol>")
    if answers:
        P.append("<div class='box'><p><b>채점 안내</b> &nbsp;1번 6점 · 2번 6점 · 3번 6점 · 4번 10점 · 5번 10점 · 6번 10점 · 7번 9점 &nbsp;= 합계 %d점</p></div>" % TOTAL)
    return "".join(P)

open(os.path.join(OUT, "practice.html"), "w", encoding="utf-8").write(page("연도 연습문제", build(False)))
open(os.path.join(OUT, "answers.html"), "w", encoding="utf-8").write(page("연도 연습문제 정답과 해설", build(True)))
print("ok")
