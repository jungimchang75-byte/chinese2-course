# -*- coding: utf-8 -*-
# 3~8과 심화학습: 슬라이드 PNG + 음성 + 연습문제·정답 PDF + weeks/advanced.js
# 사용법: python make.py [과번호 …]  (없으면 전부)
import asyncio, html, json, pathlib, re, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
import edge_tts
HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parent.parent
sys.dont_write_bytecode = True
sys.path[:0] = [str(HERE), str(HERE.parent / "lesson02-zhe")]
import a, b, say as S2
src = (HERE.parent / "lesson02-zhe" / "make.py").read_text(encoding="utf-8")
ns = {"__file__": str(HERE.parent / "lesson02-zhe" / "make.py")}
exec(src.split("S = []")[0], ns)          # CSS · head · rows · big
FILES, EDGE = ns["FILES"], ns["EDGE"]
CSS = ns["SLIDE_CSS"] + S2.CSS + "\n.row .r{max-width:520px;font-size:32px}.row .l{max-width:1100px}.row .l .zh{font-size:50px}.row .py{font-size:26px}"  # 글자 크기 표준: CLAUDE.md
DOC = ns["DOC_CSS"]
ORDER = {0: ("", "ppt"), 1: ("gr", "gr"), 2: ("lian", "lian")}

def sp(x): return x.split("|")
def slides(t):
    head, big, pill = ns["head"], ns["big"], t["name"].replace("경험의 ", "").split()[0][:8]
    says, out = {}, []
    out.append("<div style='position:absolute;left:0;top:0;width:24px;height:900px;background:#c8553d'></div><div style='position:absolute;left:24px;top:0;width:24px;height:900px;background:#2f7d86'></div>"
               "<div style='position:absolute;left:1166px;top:40px;width:420px;height:420px;border-radius:50%%;background:#fbebe5'></div><div style='position:absolute;left:1300px;top:430px;width:360px;height:360px;border-radius:50%%;background:#e3f1f2'></div>"
               "<div class='zh' style='position:absolute;left:146px;top:230px;font-size:104px;font-weight:700'>%s</div><div style='position:absolute;left:146px;top:440px;font-size:60px;font-weight:700'>%s</div>"
               "<div style='position:absolute;left:146px;top:590px;font-size:38px;color:#6b7280'>교양중국어2 · 제%d과 · 심화학습</div>" % (t["title"], t["sub"], t["week"] - 100))
    ex = [sp(x) for x in t["ex"]]
    out.append(head(t["title"], "", pill)
               + "<div class='card' style='position:absolute;left:67px;top:172px;width:1466px;height:200px;font-size:44px;font-weight:700;line-height:1.4'>%s</div>" % t["desc"]
               + "<div class='zh' style='position:absolute;left:67px;top:404px;width:1466px;text-align:center;font-size:50px;font-weight:700'>%s</div>" % t["pattern"]
               + big("".join("%s<div class='py'>%s　%s</div>" % tuple(e) for e in ex), 516, 320))
    says[len(out)] = [e[0] for e in ex]
    for i, (title, items, note) in enumerate(t["rows"]):
        it = [sp(x) for x in items]
        color = ["t", "g", ""][i % 3]
        out.append(head(title, {"t": "teal", "g": "gold", "": ""}[color], pill) + ns["rows"]([tuple(x) for x in it], color=color)
                   + "<div style='position:absolute;left:200px;top:836px;width:1330px;font-size:30px'>%s</div>" % note)
        says[len(out)] = [x[0] for x in it]
    out.append(head("한눈에 정리", "", pill) + "".join(
        "<div class='card %s' style='position:absolute;left:67px;top:%dpx;width:1466px;height:140px;font-size:36px;display:flex;align-items:center;gap:30px'><span class='tag %s'>%d</span><span>%s</span></div>" % (c, 172 + i * 162, c, i + 1, x)
        for i, (c, x) in enumerate(zip(["", "t", "g", ""], t["summ"]))))
    marks = "①②③④⑤"
    out.append(head("짝 활동 — 묻고 답하기", "teal", "연습") + big("<br>".join(marks[i] + " " + q for i, q in enumerate(t["pairs"])), 172, 400)
               + big("<span style='font-size:34px'>번갈아 묻고, <b class='zh'>%s</b>을(를) 써서 대답해요.</span>" % t["name"], 600, 150))
    says[len(out)] = t["pairs"]
    return out, says

def edge(prof, *args):
    return subprocess.run([EDGE, "--headless", "--disable-gpu", "--user-data-dir=" + prof] + list(args), check=True, capture_output=True, timeout=120).stdout

def build(t):
    tag = "lesson%d-%s" % (t["week"], t["key"])
    tmp = pathlib.Path(tempfile.mkdtemp()); prof = str(tmp / "prof")
    png = FILES / (tag + "-ppt"); png.mkdir(exist_ok=True)
    audio = FILES / (tag + "-audio"); audio.mkdir(exist_ok=True)
    S, says = slides(t)
    names, sj = {}, {}
    view = ["--hide-scrollbars", "--force-device-scale-factor=1", "--window-size=1600,900", "--virtual-time-budget=4000"]
    for i, body in enumerate(S, 1):
        want = says.get(i, [])
        h = tmp / ("%02d.html" % i)
        h.write_text("<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><style>%s</style></head><body>%s%s%s</body></html>"
                     % (CSS, S2.gaps(body), "" if i == 1 else "<div class='pg'>%d</div>" % i, S2.JS % json.dumps(want, ensure_ascii=False)), encoding="utf-8")
        edge(prof, *view, "--screenshot=" + str(png / ("%02d.png" % i)), h.as_uri())
        if want:
            dom = edge(prof, *view, "--dump-dom", h.as_uri()).decode("utf-8", "replace")
            rects = json.loads(html.unescape(re.search(r'<pre id="rects"[^>]*>(.*?)</pre>', dom, re.S).group(1)))
            for x, r in zip(want, rects):
                assert r, (tag, i, x)
                names.setdefault(x, "s%02d" % (len(names) + 1))
                sj.setdefault(i, []).append(r + [names[x]])
    async def tts():
        sem = asyncio.Semaphore(4)
        async def one(x, n):
            async with sem:
                if (audio / (n + ".mp3")).exists() and (audio / (n + ".mp3")).stat().st_size: return
                for k in range(3):
                    try:
                        return await edge_tts.Communicate(x, S2.VOICE).save(str(audio / (n + ".mp3")))
                    except Exception:
                        if k == 2: raise
                        await asyncio.sleep(3)
        await asyncio.gather(*[one(x, n) for x, n in names.items()])
    asyncio.run(tts())
    total = 0
    for p in t["parts"]: total += p[2] * len(p[3])
    for kind, ans in (("practice", False), ("answers", True)):
        B = ["<h1>%s 연습문제%s</h1>" % (t["name"], " · 정답과 해설" if ans else ""), "<p class='sub'>교양중국어2 · 심화학습 · 제%d과</p>" % (t["week"] - 100)]
        if not ans: B.append("<p class='name'>학번 ____________ &nbsp; 이름 ____________ &nbsp; 점수 ______ / %d</p>" % total)
        for k, (title, instr, _, qs) in enumerate(t["parts"]):
            if k == 2: B.append("<div style='break-before:page'></div>")   # 3번은 한 쪽에 모이게
            B.append("<h2>%s</h2><p class='small'>%s%s</p><ol class='q'>" % (title, instr, " (예시 답)" if ans and k == 2 else ""))
            for x in qs:
                q, an, why = sp(x)
                tail = ("<br><span class='ans zh'>%s</span> <span class='small'>%s</span>" % (an, why)) if ans else "<span class='line'></span>"
                B.append("<li style='break-inside:avoid'><span class='zh'>%s</span>%s</li>" % (q, tail))
            B.append("</ol>")
        h = tmp / (kind + ".html")
        h.write_text("<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><style>%s</style></head><body>%s</body></html>" % (DOC, "".join(B)), encoding="utf-8")
        edge(prof, "--no-pdf-header-footer", "--print-to-pdf=" + str(FILES / ("%s-%s.pdf" % (tag, kind))), h.as_uri())
    (HERE / "say").mkdir(exist_ok=True)
    (HERE / "say" / (tag + ".json")).write_text(json.dumps({"n": len(S), "say": sj}), encoding="utf-8")
    print(tag, len(S), "장", len(names), "음성", flush=True)

def index():
    G, A = {}, {}
    for t in a.T:
        tag = "lesson%d-%s" % (t["week"], t["key"])
        p = HERE / "say" / (tag + ".json")
        if not p.exists(): continue
        d = json.loads(p.read_text(encoding="utf-8"))
        suffix, mid = ORDER[t["slot"]]
        G["%d%s" % (t["week"], suffix)] = {"dir": "files/%s-ppt/" % tag, "n": d["n"], "title": t["name"], "audioDir": "files/%s-audio/" % tag, "say": d["say"]}
        ids = [("ppt" if not suffix else mid + "-ppt"), ("pdf-dl" if not suffix else mid + "-prac"), ("pdf-dl-ans" if not suffix else mid + "-ans")]
        A.setdefault(str(t["week"]), []).extend([
            [ids[0], "📽️ 문법설명", "", "", t["name"]],
            [ids[1], "📝 연습문제", "files/%s-practice.html" % tag, "%s 연습문제.pdf" % t["name"].replace("/", "·"), t["name"]],
            [ids[2], "✅ 정답·해설", "files/%s-answers.pdf" % tag, "%s 연습문제 정답과 해설.pdf" % t["name"].replace("/", "·"), t["name"]]])
    (ROOT / "weeks" / "advanced.js").write_text("/* 3~8과 심화학습 목록. 작업도구/lesson03-08/make.py 가 만들어요. */\nwindow.ADV_GEN = " + json.dumps({"gppt": G, "adv": A}, ensure_ascii=False) + ";\n", encoding="utf-8")
    print("advanced.js", len(G), "묶음")

if __name__ == "__main__":
    want = [int(x) + 100 for x in sys.argv[1:]]
    todo = [t for t in a.T if not want or t["week"] in want]
    with ThreadPoolExecutor(3) as ex:
        list(ex.map(build, todo))
    index()
