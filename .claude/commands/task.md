---
description: 새 업무를 시작합니다. 성장 접점을 자동 체크합니다.
allowed-tools:
  - Read
  - Write
  - Grep
  - Glob
  - Bash(mkdir *)
  - Bash(git *)
  - subagent:growth-advisor
  - subagent:code-analyzer
---

# 새 업무 시작

업무를 접수하고 처리하는 전체 흐름을 시작한다.

## 사전 확인

1. `config/profile.yaml` 존재 여부 확인 → 없으면 `/project:init` 안내
2. `growth/focus-areas.md`를 읽어 현재 성장 목표를 파악한다

## Step 1: 업무 접수

사용자가 전달한 업무 내용을 파악한다.

- `workspace/{task-id}/` 디렉토리를 생성한다
- `templates/task-analysis.md`를 기반으로 `01-task-analysis.md` 작성
- 업무 내용을 이해한 대로 요약하여 사용자에게 확인받는다

## Step 2: 성장 접점 체크 (자동)

`growth/focus-areas.md`를 읽고 이 업무와의 접점을 분석한다.

접점이 있으면:
- 어떤 성장 영역과 관련되는지 설명
- 이 업무에서 성장 관점으로 시도해볼 수 있는 것을 제안
  - 더 깊이 있는 설계 방식
  - 학습할 만한 패턴이나 기술
  - Wiki에 정리하면 좋을 주제

접점이 없으면:
- "현재 성장 영역과 직접 관련은 없지만, 이 업무에서 배울 수 있는 포인트는..." 형태로 안내

## Step 3: 맥락 파악

`context/`에서 관련 인덱스를 검색한다:
- `context/domains/_index.md` — 관련 도메인 지식이 있는지
- `context/systems/_index.md` — 관련 시스템 지식이 있는지

있으면 해당 인덱스 파일을 읽고, Wiki 링크가 있으면 참조할 것을 안내한다.
없으면 새로 파악해야 할 영역임을 인식한다.

외부 도구 활용 (profile.yaml에 설정된 것만):
- Wiki(Confluence/Notion) 검색
- Jira 티켓 조회
- 코드 repo 탐색

파악한 내용을 `workspace/{task-id}/02-requirements.md`에 정리한다.

## Step 4: 역제안

요구사항을 검토하며 다음을 고민한다:
- 더 나은 사용자 경험은 없는가?
- 기술적으로 더 효율적인 방법은?
- 빠진 엣지 케이스는?
- 성장 영역과 연결할 수 있는 더 깊은 접근법은?

제안이 있으면 `workspace/{task-id}/03-proposal.md`에 정리하여 공유한다.

## Step 5: 설계 및 구현

업무 규모에 따라 적용 범위를 조절한다:

| 규모 | 적용 |
|------|------|
| 대규모 | 설계서 → 개발계획 → 구현 → 테스트 → 리뷰 |
| 중규모 | 간략 설계 → 구현 → 테스트 |
| 소규모/Bugfix | 분석 → 구현 → 검증 |

설계서는 `workspace/{task-id}/05-tech-design.md`에 작성한다.

## Step 6: 완료 및 Knowledge Gate

업무가 완료되면 반드시 `/project:knowledge-gate`를 실행한다.
이 단계를 건너뛸 수 없다.
