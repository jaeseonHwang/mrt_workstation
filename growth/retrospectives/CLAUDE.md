# growth/retrospectives/

정기 회고를 저장하는 디렉토리.

## 파일 명명 규칙

`{YYYY-QN}.md` 형식을 사용한다.
- `2026-Q1.md` — 2026년 1분기 회고
- `2026-Q2.md` — 2026년 2분기 회고

월별 회고를 원하면 `{YYYY-MM}.md` 형식도 가능하다.

## 생성 방법

`/project:retro` 명령어를 실행하면 `templates/quarterly-retro.md` 기반으로 작성된다.

## 활용

- 회고 작성 시 `growth/growth-log.md`의 해당 기간 항목을 자동으로 분석한다
- 회고 결과에 따라 `growth/focus-areas.md`를 업데이트할 수 있다
