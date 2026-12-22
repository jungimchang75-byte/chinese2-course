# -*- coding: utf-8 -*-
# 슬라이드 렌더 + 예문 🔊: 문장 왼쪽 자리를 비우고, 위치를 재서 PNG를 찍고, edge-tts로 mp3를 만들어 say_<키>.json 에 적어요.
import asyncio, html, json, pathlib, re, subprocess, tempfile
import edge_tts
HERE = pathlib.Path(__file__).resolve().parent
FILES = HERE.parent.parent / "files"
EDGE = r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
VOICE = "zh-CN-XiaoxiaoNeural"
GAP = "<span style='display:inline-block;width:62px'></span>"
CSS = "\n.row .l{margin-left:34px}\n.card.w{padding-left:90px !important}\n.card:has(.ko){padding-left:76px !important}\n"
SAYS = {
 "zhe": {2: ["门开着。", "他穿着一件红色的大衣。"], 3: ["门没开着。", "他没穿着大衣。", "门开着吗？", "灯开着没有？"], 4: ["他在穿大衣。", "他穿着大衣。"],
         5: ["桌子上放着两杯咖啡。", "墙上挂着一幅画儿。", "教室里坐着很多学生。", "门口停着一辆车。"], 6: ["老师笑着说：“谢谢。”", "老师站着上课。", "别躺着看书。", "咱们走着去吧。"],
         7: ["门没开着。", "他穿着大衣。", "我看了三本书。", "他在床上躺着看书。"], 9: ["教室里有什么？墙上挂着什么？", "老师站着还是坐着？窗户开着没有？"]},
 "jianyu": {2: ["我请他来。"], 3: ["妈妈叫我吃饭。", "爸爸叫我学汉语。", "爸爸让弟弟游泳。", "同屋让我做饭。"],
         4: ["不好意思，让你久等了。", "老师叫我回答问题。", "我想请老师来我家吃饭。", "公司派他去上海工作。"], 5: ["吃饭的时候妈妈不让弟弟看手机。", "老师没叫我回答问题。", "我没请他来。", "妈妈没让弟弟看电视。"],
         6: ["妈妈让我吃饭了。", "老师让我回答问题。", "医生让他每天晚上去公园散步半个小时。"], 8: ["你妈妈常常让你做什么？", "老师叫你们做什么？", "过生日的时候，你想请谁？", "爸爸妈妈不让你做什么？"]},
 "de": {2: ["他学习得很好。", "他过得很好。"], 3: ["他学习得很好。", "他学习得非常好。", "他学习得太好了。", "他学习得好极了。"], 4: ["他学习得不好。", "他学习得好吗？", "他学习得好不好？", "他学习得怎么样？"],
         5: ["他唱歌唱得很好听。", "他歌唱得很好听。", "我说汉语说得不太流利。"], 6: ["你每天起床起得早不早？", "你每天睡觉睡得晚吗？", "你跳舞跳得好看吗？", "你游泳游得怎么样？"],
         8: ["你会跳舞吗？你跳舞跳得好看吗？", "你走路走得快不快？", "你期末考试考得怎么样？", "你做菜做得好吃吗？", "你说汉语说得流利不流利？英语呢？"]},
}
# 공백을 빼고 글자를 이어 붙인 뒤 문장을 찾아 첫 글자 줄의 왼쪽 x, 세로 가운데 y를 재요
JS = """<script>document.fonts.ready.then(function(){var want=%s,s='',m=[],w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT),n;
while(n=w.nextNode()){if(n.parentNode.tagName==='SCRIPT')continue;for(var i=0;i<n.data.length;i++){if(!/\\s/.test(n.data[i])){s+=n.data[i];m.push([n,i]);}}}
var out=want.map(function(t){var k=s.indexOf(t.replace(/\\s/g,''));if(k<0)return null;var r=document.createRange();r.setStart(m[k][0],m[k][1]);r.setEnd(m[k][0],m[k][1]+1);var b=r.getBoundingClientRect();return [Math.round(b.left),Math.round(b.top+b.height/2)];});
var p=document.createElement('pre');p.id='rects';p.style.display='none';p.textContent=JSON.stringify(out);document.body.appendChild(p);});</script>"""

def gaps(body):
    body = re.sub(r"([①②③④⑤] (?:[AB]: )?)", lambda x: x.group(1) + GAP, body)
    body = body.replace("→ <span class='o'>○</span> ", "→ <span class='o'>○</span>" + GAP)
    body = body.replace(" → 妈妈", " → " + GAP + "妈妈").replace(" → 爸爸", " → " + GAP + "爸爸").replace(" → 同屋", " → " + GAP + "同屋")
    return re.sub(r"(>[让叫请派]</span>：)", lambda x: x.group(1) + GAP, body)

def render(key, S, png, slide_css):
    png.mkdir(exist_ok=True)
    tmp = HERE / "_tmp"; tmp.mkdir(exist_ok=True)
    prof = tempfile.mkdtemp()
    def edge(*a):
        return subprocess.run([EDGE, "--headless", "--disable-gpu", "--user-data-dir=" + prof, "--hide-scrollbars", "--force-device-scale-factor=1",
                               "--window-size=1600,900", "--virtual-time-budget=4000"] + list(a), check=True, capture_output=True, timeout=90).stdout
    names, say = {}, {}
    for i, body in enumerate(S, 1):
        want = SAYS[key].get(i, [])
        h = tmp / ("%s%02d.html" % (key, i))
        h.write_text("<!DOCTYPE html><html lang='ko'><head><meta charset='utf-8'><style>%s</style></head><body>%s%s%s</body></html>"
                     % (slide_css + CSS, gaps(body), "" if i == 1 else "<div class='pg'>%d</div>" % i, JS % json.dumps(want, ensure_ascii=False)), encoding="utf-8")
        edge("--screenshot=" + str(png / ("%02d.png" % i)), h.as_uri())
        if want:
            dom = edge("--dump-dom", h.as_uri()).decode("utf-8", "replace")
            rects = json.loads(html.unescape(re.search(r'<pre id="rects"[^>]*>(.*?)</pre>', dom, re.S).group(1)))
            for t, r in zip(want, rects):
                assert r, (key, i, t)
                names.setdefault(t, "%s%02d" % (key[0], len(names) + 1))
                say.setdefault(i, []).append(r + [names[t]])
    audio = FILES / ("lesson102-%s-audio" % key); audio.mkdir(exist_ok=True)
    async def tts():
        for t, name in names.items():
            await edge_tts.Communicate(t, VOICE).save(str(audio / (name + ".mp3")))
    asyncio.run(tts())
    (HERE / ("say_%s.json" % key)).write_text(json.dumps(say), encoding="utf-8")
    print(key, len(names), "음성")
