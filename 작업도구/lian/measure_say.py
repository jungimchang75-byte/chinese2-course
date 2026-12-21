# -*- coding: utf-8 -*-
# 슬라이드 HTML을 Edge로 열어 스피커를 달 문장의 위치(x, y)를 재서 say_map.json 에 저장해요.
import os, re, json, subprocess, pathlib
here = os.path.dirname(os.path.abspath(__file__))
edge = r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
out = {}
for n in range(1, 10):
    uri = pathlib.Path(os.path.join(here, "slides", "%02d.html" % n)).as_uri()
    r = subprocess.run([edge, "--headless", "--disable-gpu", "--virtual-time-budget=4000", "--window-size=1600,900", "--dump-dom", uri],
                       capture_output=True, timeout=60)
    dom = r.stdout.decode("utf-8", "replace")
    m = re.search(r'<pre id="rects"[^>]*>(.*?)</pre>', dom, re.S)
    if m:
        import html
        rects = json.loads(html.unescape(m.group(1)))
        if rects:
            out[n] = rects
json.dump(out, open(os.path.join(here, "say_map.json"), "w", encoding="utf-8"), ensure_ascii=False)
for k, v in out.items():
    print(k, v)
