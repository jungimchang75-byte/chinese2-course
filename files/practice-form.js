/* 심화학습 연습문제(입력형). 각 lessonXXX-…-practice.html 의 PRACTICE 데이터를 화면으로 만들어요.
   PRACTICE = { key, title, sub, pdf, parts: [ { title, note, pts, type: "pick" | "write", qs: [문제, …] } ] }
   order 문제(" / "로 나눈 단어)는 단어 단추가 생겨요. extra 는 단추에 더 넣을 말이에요.
   pick 문제의 （ A / B ） 는 누를 수 있는 단추가 돼요. 답은 이 브라우저에만 자동 저장돼요. */
(function () {
  var P = window.PRACTICE, KEY = "practice:" + P.key, data = {};
  try { data = JSON.parse(localStorage.getItem(KEY)) || {}; } catch (e) {}
  function save() { try { localStorage.setItem(KEY, JSON.stringify(data)); } catch (e) {} count(); }
  function el(tag, cls, text) {
    var n = document.createElement(tag);
    if (cls) n.className = cls;
    if (text != null) n.textContent = text;
    return n;
  }
  var root = document.getElementById("app"), total = 0, ids = [];
  P.parts.forEach(function (p) { total += p.pts * p.qs.length; });

  root.appendChild(el("h1", "", P.title));
  root.appendChild(el("p", "sub", P.sub));
  root.appendChild(el("p", "help", "중국어 답은 컴퓨터·휴대폰의 중국어 입력기(병음)로 바꿔서 입력하세요. 고르는 문제는 눌러서 답해요."));

  function field(id, label, lang) {
    var w = el("label", "who"), i = el("input");
    w.appendChild(el("span", "", label));
    i.type = "text"; i.lang = lang; i.value = data[id] || ""; i.autocomplete = "off";
    i.addEventListener("input", function () { data[id] = i.value; save(); });
    w.appendChild(i);
    return w;
  }
  var who = el("div", "names");
  who.appendChild(field("sid", "학번", "ko"));
  who.appendChild(field("name", "이름", "ko"));
  who.appendChild(el("span", "score", "점수 ______ / " + total));
  root.appendChild(who);

  /* 순서 문제: 단어 단추를 누르면 답 칸에 차례로 들어가고, 다시 누르면 빠져요. 답 칸에 직접 입력해도 돼요. */
  function chips(id, q, extra, a) {
    var words = q.split(/\s*\/\s*/).concat(extra), pid = id + "-picked", box = el("div", "chips");
    box.lang = "zh-CN";
    var buttons = words.map(function (word, i) {
      var b = el("button", "chip", word);
      b.type = "button";
      b.addEventListener("click", function () {
        var picked = data[pid] || [], at = picked.indexOf(i);
        if (at < 0) {
          picked.push(i);
          a.value += word;
        } else {
          var pos = picked.slice(0, at).reduce(function (n, k) { return n + words[k].length; }, 0);
          picked.splice(at, 1);
          a.value = a.value.slice(0, pos) + a.value.slice(pos + word.length);
        }
        data[pid] = picked; data[id] = a.value; paint(); save();
      });
      box.appendChild(b);
      return b;
    });
    var clear = el("button", "clear", "지우기");
    clear.type = "button"; clear.lang = "ko";
    clear.addEventListener("click", function () { a.value = ""; data[id] = ""; data[pid] = []; paint(); save(); });
    box.appendChild(clear);
    function paint() {
      buttons.forEach(function (b, i) { b.setAttribute("aria-pressed", (data[pid] || []).indexOf(i) < 0 ? "false" : "true"); });
    }
    /* 손으로 고치면 단추 선택은 풀려요 (그 뒤에 누른 단어는 끝에 붙어요) */
    a.addEventListener("input", function () { data[pid] = []; paint(); save(); });
    paint();
    return box;
  }

  P.parts.forEach(function (p, pi) {
    root.appendChild(el("h2", "", p.title));
    root.appendChild(el("p", "note", p.note));
    var ol = el("ol");
    p.qs.forEach(function (q, qi) {
      var id = "q" + (pi + 1) + "-" + (qi + 1), li = el("li");
      ids.push(id);
      if (p.type === "pick") {
        /* 빈칸 （ ） 자리에 단추를 놓아요. 고를 말은 p.choices, 없으면 괄호 안의 " / " */
        var m = q.match(/^(.*?)（([^（）]*)）(.*)$/), line = el("div", "zh");
        line.lang = "zh-CN";
        line.appendChild(document.createTextNode(m[1]));
        var list = p.choices || m[2].split("/").map(function (s) { return s.trim(); });
        /* 고를 말이 많으면 문장에는 빈칸을 두고 단추는 아래에 모아요 */
        var many = list.length > 4 || list.join("").length > 10, box = el(many ? "div" : "span", "choices"), blank = el("span", "blank", data[id] || "");
        list.forEach(function (c) {
          var b = el("button", "choice", c);
          b.type = "button";
          b.setAttribute("aria-pressed", data[id] === c ? "true" : "false");
          b.addEventListener("click", function () {
            data[id] = data[id] === c ? "" : c;
            Array.prototype.forEach.call(box.children, function (o) { o.setAttribute("aria-pressed", data[id] === o.textContent ? "true" : "false"); });
            blank.textContent = data[id] || "";
            save();
          });
          box.appendChild(b);
        });
        line.appendChild(many ? blank : box);
        line.appendChild(document.createTextNode(m[3]));
        li.appendChild(line);
        if (many) { box.lang = "zh-CN"; li.appendChild(box); }
      } else {
        var t = el("div", "zh", p.type === "order" ? "" : q), a = el("textarea");
        if (p.type !== "order" && q.indexOf("<u>") >= 0) t.innerHTML = q; /* 밑줄 표시 */
        a.rows = 1; a.lang = "zh-CN"; a.value = data[id] || ""; a.placeholder = "중국어로 입력";
        a.setAttribute("aria-label", p.title + " " + (qi + 1) + "번 답");
        a.spellcheck = false; a.autocomplete = "off";
        a.addEventListener("input", function () { data[id] = a.value; save(); });
        li.appendChild(t);
        li.appendChild(a);
        if (p.type === "order") li.appendChild(chips(id, q, p.extra || [], a));
      }
      ol.appendChild(li);
    });
    root.appendChild(ol);
  });

  /* ── 제출·채점 ── 띄어쓰기와 문장 부호는 빼고 비교해요 */
  function plain(s) { return (s || "").replace(/[\s。，、．！？；：“”‘’"'.,!?;:…\/]/g, ""); }
  var scoreBox = who.querySelector(".score"), summary = el("p", "summary");
  summary.setAttribute("role", "status");
  summary.tabIndex = -1;
  summary.hidden = true;
  root.insertBefore(summary, who.nextSibling);

  function clearMark(li) {
    var f = li.querySelector(".feedback");
    if (f) f.remove();
    li.classList.remove("right", "wrong", "check");
  }
  /* 답을 고치면 그 문제의 채점 표시만 지워요 */
  root.addEventListener("input", function (e) { var li = e.target.closest("li"); if (li) clearMark(li); });
  root.addEventListener("click", function (e) { if (e.target.closest(".choice, .chip, .clear")) clearMark(e.target.closest("li")); });

  function grade() {
    var empty = ids.filter(function (id) { return !plain(data[id]); }).length;

    var got = 0, max = 0, wrong = 0, check = 0, open = 0;
    Array.prototype.forEach.call(root.querySelectorAll("ol"), function (ol, pi) {
      var p = P.parts[pi], k = P.answers[pi];
      Array.prototype.forEach.call(ol.children, function (li, qi) {
        clearMark(li);
        var mine = plain(data["q" + (pi + 1) + "-" + (qi + 1)]), answers = k.a[qi];
        var ok = answers.some(function (a) { return plain(a) === mine; });
        var state, label;
        if (k.grade === "open") {
          state = "check"; label = "예시 답과 비교해 보세요"; open += p.pts;
        } else {
          max += p.pts;
          if (ok) { state = "right"; label = "○ 맞았어요"; got += p.pts; }
          else if (k.grade === "soft" && mine) { state = "check"; label = "△ 정답 예시와 달라요"; check++; }
          else { state = "wrong"; label = mine ? "✗ 틀렸어요" : "✗ 안 풀었어요"; wrong++; }
        }
        li.classList.add(state);
        var f = el("div", "feedback");
        f.appendChild(el("strong", "", label));
        if (!ok) {
          var line = el("div", "answer");
          line.appendChild(el("span", "", k.grade === "open" ? "예시 답 " : "정답 "));
          var zh = el("span", "zh", p.type === "pick" ? answers[0] : answers.join(" / "));
          zh.lang = "zh-CN";
          line.appendChild(zh);
          f.appendChild(line);
        }
        if (k.why[qi]) f.appendChild(el("div", "why", k.why[qi]));
        li.appendChild(f);
      });
    });
    scoreBox.textContent = "점수 " + got + " / " + max;
    summary.textContent = "채점 결과: " + max + "점 중 " + got + "점 · 틀린 문제 " + wrong + "개" +
      (empty ? " (안 푼 문제 " + empty + "개)" : "") +
      (check ? " · 정답 예시와 다른 문제 " + check + "개(맞을 수도 있으니 선생님께 확인)" : "") +
      (open ? " · 자기 이야기를 쓰는 문제(" + open + "점)는 점수에서 뺐어요" : "");
    summary.hidden = false;
    summary.scrollIntoView({ block: "center" });
    summary.focus({ preventScroll: true });
  }

  var bar = el("div", "bar"), done = el("span", "done");
  function button(text, fn) {
    var b = el("button", "act", text);
    b.type = "button";
    b.addEventListener("click", fn);
    return b;
  }
  bar.appendChild(done);
  var submit = button("✅ 제출하고 채점하기", grade);
  submit.classList.add("submit");
  bar.appendChild(submit);
  bar.appendChild(button("🖨️ 인쇄 / PDF로 저장", function () { window.print(); }));
  /* 확인 팝업을 막는 브라우저도 있어서, 3초 안에 한 번 더 누르면 지워요 */
  var armed = 0, reset = button("처음부터 다시", function () {
    if (!armed) {
      reset.textContent = "한 번 더 누르면 모두 지워요";
      armed = setTimeout(function () { armed = 0; reset.textContent = "처음부터 다시"; }, 3000);
      return;
    }
    var keep = { sid: data.sid, name: data.name };
    try { localStorage.setItem(KEY, JSON.stringify(keep)); } catch (e) {}
    location.reload();
  });
  bar.appendChild(reset);
  var a = el("a", "act", "빈 문제지(PDF)");
  a.href = P.pdf; a.target = "_blank"; a.rel = "noopener";
  bar.appendChild(a);
  root.appendChild(bar);

  function count() {
    var n = ids.filter(function (id) { return (data[id] || "").trim(); }).length;
    done.textContent = "답한 문제 " + n + " / " + ids.length;
  }
  count();

  /* 인쇄할 때 긴 답이 잘리지 않게 입력칸 높이를 내용에 맞춰요 */
  window.addEventListener("beforeprint", function () {
    Array.prototype.forEach.call(document.querySelectorAll("textarea"), function (t) { t.style.height = "auto"; t.style.height = t.scrollHeight + 2 + "px"; });
  });
})();
