/* 내 성취도 확인 — 「성취도」 탭에서 학번 하나의 줄만 돌려주는 Apps Script 코드
 *
 * 붙이는 방법 (한 번만):
 * 1) 구글 시트 '교양중국어2 전자 출석부' → 확장 프로그램 → Apps Script 를 엽니다.
 * 2) 이 파일의 내용을 새 파일(예: 성취도.gs)로 붙여 넣습니다. (기존 코드는 지우지 않아요)
 * 3) 기존 doGet(e) 함수의 맨 첫 줄에 아래 한 줄을 추가합니다.
 *        if (e && e.parameter && e.parameter.type === "ach") return achResponse(e);
 * 4) 배포 → 배포 관리 → (연필) 수정 → 버전: 새 버전 → 배포. (주소는 그대로 유지돼요)
 *
 * 사이트는 ?type=ach&id=학번&callback=함수이름 으로 불러요.
 * 학번과 일치하는 한 줄만 돌려주고, 다른 학생 줄은 절대 내보내지 않아요.
 */
function achResponse(e) {
  var cb = String((e.parameter && e.parameter.callback) || "cb").replace(/[^\w$.]/g, "");
  var out;
  try {
    out = achLookup(String((e.parameter && e.parameter.id) || "").replace(/\s/g, ""));
  } catch (err) {
    out = { ok: false, msg: "조회하지 못했어요. 잠시 뒤 다시 해 보세요." };
  }
  return ContentService.createTextOutput(cb + "(" + JSON.stringify(out) + ")")
    .setMimeType(ContentService.MimeType.JAVASCRIPT);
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
