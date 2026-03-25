---
description: 분기별 회고를 작성합니다. 성장 현황 분석 + 다음 분기 목표 설정.
allowed-tools:
  - Read
  - Write
  - Grep
  - Glob
  - subagent:growth-advisor
  - subagent:wiki-writer
---

# 정기 회고

분기별(또는 사용자가 원하는 주기로) 회고를 작성한다.

## 절차

### 1. 데이터 수집

아래 파일들을 읽어 회고 기간의 데이터를 수집한다:

- `growth/growth-log.md` — 기간 내 학습 기록
- `growth/focus-areas.md` — 현재 성장 목표
- `context/domains/_index.md` — 기간 내 새로 추가된 도메인 지식
- `context/systems/_index.md` — 기간 내 새로 추가된 시스템 지식
- `workspace/` — 기간 내 완료된 업무 목록

### 2. 분석 및 초안 작성

`templates/quarterly-retro.md`를 기반으로 회고를 작성한다:

**자동 분석 항목:**
- 성장 영역별 학습 횟수 및 깊이
- 가장 많이 다룬 도메인/시스템
- 완료한 업무 수 및 유형 분포
- 성장 목표 대비 실제 진척

**사용자에게 질문할 항목:**
- 이번 분기에 가장 의미 있었던 업무는?
- 예상보다 어려웠거나 오래 걸린 업무는? 그 이유는?
- 다음 분기에 성장 목표를 유지/변경/추가할 것인가?
- 현재 업무 방식에서 개선하고 싶은 점은?

### 3. 저장

- `growth/retrospectives/{YYYY-QN}.md`에 저장한다 (예: 2026-Q1.md)
- `growth/focus-areas.md`를 업데이트한다 (목표 변경이 있으면)
- Wiki에 회고 내용을 기록한다 (사용자 동의 시)

### 4. 다음 분기 액션 아이템

회고 결과를 바탕으로 다음 분기의 구체적 액션 아이템을 도출한다:
- 유지할 것 (Keep)
- 개선할 것 (Improve)
- 시도할 것 (Try)
- 중단할 것 (Stop)
