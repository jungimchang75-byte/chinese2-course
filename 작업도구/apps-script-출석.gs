var SHEET_ID = '1jbczoRwmotdYbkNwH2Pli6c8kIk2OBstkFH255Qu3Yg';

// 학생이 학번을 넣으면 그 학생의 출결 한 줄만 돌려줍니다. 다른 학생의 정보는 내보내지 않습니다.
// 교시 수는 「출석부」 2행(1교시·2교시…)을 보고 알아서 맞춰요.
function doGet(e) {
  var p = (e && e.parameter) || {};
  if (p.type === 'ach') return achResponse(e); // 성취도(과제·퀴즈·중간·기말·시험) 조회
  var id = String(p.id || '').replace(/\s/g, '');
  var out;
  if (!/^\d{8,12}$/.test(id)) {
    out = { ok: false, msg: '학번 형식이 맞지 않아요.' };
  } else {
    var ss = SpreadsheetApp.openById(SHEET_ID);
    var sh = ss.getSheetByName('출석부');
    var v = sh.getRange(1, 1, sh.getLastRow(), sh.getLastColumn()).getDisplayValues();
    var set = ss.getSheetByName('설정').getRange('B2:B3').getValues();
    out = { ok: false, msg: '명단에서 찾을 수 없어요. 학번을 다시 확인해 주세요.' };
    for (var r = 2; r < v.length; r++) {
      if (String(v[r][1]).trim() === id) {
        out = attRow(v[0], v[1], v[r]);
        out.lateMinutes = set[0][0];
        out.lateToAbsent = set[1][0];
        break;
      }
    }
  }
  var json = JSON.stringify(out);
  if (p.callback && /^[\w$.]+$/.test(p.callback)) {
    return ContentService.createTextOutput(p.callback + '(' + json + ')').setMimeType(ContentService.MimeType.JAVASCRIPT);
  }
  return ContentService.createTextOutput(json).setMimeType(ContentService.MimeType.JSON);
}

// head: 1행(날짜·합계 제목), sub: 2행(교시), row: 학생 줄
function attRow(head, sub, row) {
  var sum = head.indexOf('출석'); // 합계 칸(출석·지각·결석·공결·환산 결석)이 시작하는 열
  var days = [];
  for (var c = 3; c < sum; c++) {
    if (head[c]) days.push({ d: head[c], p: [] });
    if (days.length && /교시/.test(sub[c])) days[days.length - 1].p.push(row[c]);
  }
  return {
    ok: true, name: row[0], dept: row[2], days: days,
    present: Number(row[sum]) || 0, late: Number(row[sum + 1]) || 0,
    absent: Number(row[sum + 2]) || 0, excused: Number(row[sum + 3]) || 0,
    converted: Number(row[sum + 4]) || 0
  };
}

/* 내 성취도 확인 — 「성취도」 탭에서 학번 하나의 줄만 돌려줍니다 (?type=ach&id=학번) */
function achResponse(e) {
  var cb = String((e.parameter && e.parameter.callback) || "cb").replace(/[^\w$.]/g, "");
  var out;
  try {
    out = achLookup(String((e.parameter && e.parameter.id) || "").replace(/\s/g, ""));
  } catch (err) {
    out = { ok: false, msg: "조회하지 못했어요. 잠시 뒤 다시 해 보세요." };
  }
  return ContentService.createTextOutput(cb + "(" + JSON.stringify(out) + ")").setMimeType(ContentService.MimeType.JAVASCRIPT);
}

function achLookup(id) {
  if (!/^\d{8,12}$/.test(id)) return { ok: false, msg: "학번은 숫자 8~12자리로 입력해 주세요." };
  var sh = SpreadsheetApp.openById(SHEET_ID).getSheetByName("성취도");
  if (!sh) return { ok: false, msg: "성취도 점수는 아직 준비 중이에요." };
  var data = sh.getDataRange().getDisplayValues();
  var head = data[0];
  var idCol = head.indexOf("학번"), nameCol = head.indexOf("이름"), deptCol = head.indexOf("학과");
  for (var r = 1; r < data.length; r++) {
    if (String(data[r][idCol]).replace(/\s/g, "") === id) {
      var v = {};
      for (var c = 0; c < head.length; c++) {
        if (!/^과제\d+$/.test(head[c])) continue; // 과제 제출 칸만 내보냄 (퀴즈·시험 점수는 절대 내보내지 않음)
        v[head[c]] = data[r][c]; // 입력 전이면 빈 문자열
      }
      return { ok: true, name: data[r][nameCol], dept: data[r][deptCol], v: v };
    }
  }
  return { ok: false, msg: "출석부 명단에서 이 학번을 찾지 못했어요. 학번을 다시 확인해 주세요." };
}
