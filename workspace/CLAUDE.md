# workspace/

진행중인 업무의 산출물을 관리하는 디렉토리.
각 업무는 `{task-id}/` 하위 디렉토리에 격리된다.

## 디렉토리 구조

```
workspace/
├── CLAUDE.md          ← 지금 읽고 있는 파일. 업무 워크플로우 정의.
└── {task-id}/         ← 업무별 디렉토리
    ├── 01-task-analysis.md
    ├── 02-requirements.md
    ├── 03-proposal.md
    ├── 05-tech-design.md
    ├── wiki-draft/     ← Wiki에 올릴 초안 (MCP 미연동 시)
    └── repos/          ← 코드 repo 심볼릭 링크 (선택)
```

## 업무 처리 워크플로우

### 적용 기준

| 규모 | 기준 | 적용 범위 |
|------|------|-----------|
| 대규모 | 새 API/기능 추가, 비즈니스 로직 변경 | 전체 워크플로우 |
| 중규모 | 리팩토링, 검증 로직 추가 | 간략 분석 → 구현 → Knowledge Gate |
| Bugfix | 버그 수정, 장애 대응 | Bugfix 워크플로우 |
| 소규모 | 오타, 1~3줄, 설정 변경 | 직접 처리 |
| 명시적 | "바로 진행해줘" | 직접 처리 |

### 기능 개발 워크플로우

```
1. 업무 접수 ──→ 01-task-analysis.md
   ├─ 업무 내용 파악, 대상 repo 확정
   └─ 🌱 성장 접점 자동 체크 (growth/focus-areas.md)

2. 맥락 파악 ──→ 02-requirements.md
   ├─ context/ 인덱스에서 관련 지식 검색
   ├─ 외부 Wiki 검색 (MCP)
   └─ 코드 repo 탐색 (참조 경로에서 읽기만)

3. 역제안 ──→ 03-proposal.md (선택)
   ├─ 더 나은 방법 제안
   ├─ 엣지 케이스 지적
   └─ 🌱 성장 영역 관련 깊은 접근법 제안

4. 설계 ──→ 05-tech-design.md
   ├─ 시스템 구조, API, DB 설계
   └─ 설계 결정 사항과 이유

5. 구현
   ├─ 격리된 workspace에서 코드 작업
   └─ 코드 변경은 workspace/{task-id}/repos/ 경로에서

6. Knowledge Gate ──→ /project:knowledge-gate
   ├─ 지식 기록 (Wiki + 인덱스)
   └─ 🌱 성장 기록 (growth-log)
```

### Bugfix 워크플로우

```
1. 증상 접수 ──→ 01-task-analysis.md (간소)
   └─ 에러 메시지, 재현 조건, 영향 범위

2. Root Cause 추적
   ├─ context/systems/ 에서 관련 시스템 지식 참조
   ├─ 코드 호출 체인 추적
   └─ 원인 특정 후 사용자에게 공유

3. Fix 구현
   ├─ 수정 방안 제안 (단순 패치 vs 구조 개선)
   └─ 사용자 승인 후 구현

4. Knowledge Gate (축소)
   ├─ 근본 원인과 해결 방법 기록
   └─ 🌱 트러블슈팅 경험 성장 기록
```

## Workspace 격리 규칙

| 경로 | 용도 | 허용 작업 |
|------|------|-----------|
| `{profile.workspace.code_root}` | 코드 참조/탐색 | 읽기만. 변경 금지 |
| `{profile.workspace.workspace_root}/{task-id}/` | 코드 변경 | 클론, 브랜치, 커밋 |
| `workspace/{task-id}/` (이 repo 내) | 업무 문서 | 산출물 작성 |

코드 참조 경로에서는 `git fetch/pull`만 허용한다. 코드 수정, 브랜치 생성, 커밋은 금지.
코드 변경이 필요하면 workspace_root에 클론하여 격리 환경을 만든다.

## 코드 작업 권한 (workspace_root 내)

**자유롭게 진행:**
- 파일 읽기, 수정, 생성, 삭제
- 빌드, 테스트
- 브랜치 생성, 체크아웃
- git add, stash, diff, log

**사용자 승인 필요:**
- git commit, push
- git rebase, merge
- 브랜치 삭제
- git reset --hard, force push
