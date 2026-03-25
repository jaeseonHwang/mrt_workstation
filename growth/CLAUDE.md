# growth/

개인 성장 관리 디렉토리. 이 워크스테이션의 핵심 차별점.

## 목적

업무를 하면서 자연스럽게 성장을 추적하고, 의도적으로 성장 기회를 잡을 수 있도록 한다.

## 파일 구조

```
growth/
├── CLAUDE.md              ← 지금 읽고 있는 파일
├── focus-areas.md         ← 현재 집중하는 성장 영역 (1~3개 기술 + 1~3개 도메인)
├── growth-log.md          ← 업무별 학습 기록 타임라인
└── retrospectives/        ← 정기 회고
    ├── CLAUDE.md
    └── {YYYY-QN}.md       ← 분기별 회고 (예: 2026-Q1.md)
```

## 동작 방식

### 업무 접수 시 (자동)
`/project:task` 실행 시 `focus-areas.md`를 읽고 업무와의 접점을 분석한다.
관련 성장 영역이 있으면 학습/시도 제안을 함께 제공한다.

### 업무 완료 시 (Knowledge Gate)
`/project:knowledge-gate` 실행 시 학습 내용을 `growth-log.md`에 기록한다.
성장 영역과 연결되면 태깅한다.

### 정기 회고 시
`/project:retro` 실행 시 growth-log를 분석하여 성장 현황을 정리한다.
focus-areas 업데이트 여부를 결정한다.

## 규칙

- `focus-areas.md`는 분기에 1번 정도 리뷰한다 (회고 시)
- `growth-log.md`는 업무 완료 시마다 자동으로 추가된다
- 회고는 강제가 아니지만, 분기마다 `/project:retro`를 권장한다
