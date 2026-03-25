# Dev Workstation

**개인 개발자 워크스테이션**.
업무 처리, 도메인 지식 축적, 기술 성장을 체계적으로 관리한다.

## 컨셉

```
이 Repo (워크플로우 엔진)  ←→  외부 Wiki (지식 저장소)  ←→  회사 프로젝트 (코드)
```

- **이 Repo**: 업무 처리 규칙, 성장 관리, 지식 인덱스
- **외부 Wiki**: 실제 도메인 지식, 기술 노트 (Notion/Confluence)
- **회사 프로젝트**: 실제 코드. 참조하거나 격리 작업

## 시작하기

```bash
git clone <this-repo> ~/dev/dev-workstation
cd ~/dev/dev-workstation

# Claude Code에서 실행
claude
> /project:init
```

온보딩 질문에 답하면 개인 프로필과 성장 목표가 세팅된다.

## 사용법

```
/project:task             # 새 업무 시작 (성장 접점 자동 체크)
/project:growth-check     # 성장 목표와 현재 업무의 접점 확인
/project:knowledge-gate   # 업무 완료 시 지식 기록 (Wiki + 인덱스)
/project:retro            # 분기 회고
```

## 디렉토리 구조

```
dev-workstation/
├── CLAUDE.md                  # 전역 규칙 (페르소나, 원칙)
├── .claude/commands/          # 워크플로우 명령어
│   ├── init.md               # 온보딩
│   ├── task.md               # 업무 시작
│   ├── growth-check.md       # 성장 점검
│   ├── knowledge-gate.md     # 지식 기록
│   └── retro.md              # 회고
├── config/                    # 개인 프로필
├── context/                   # 지식 인덱스 (Wiki 링크)
│   ├── domains/              # 도메인 지식
│   ├── systems/              # 시스템 지식
│   └── tech-radar.md         # 기술 레이더
├── growth/                    # 성장 관리
│   ├── focus-areas.md        # 집중 영역
│   ├── growth-log.md         # 학습 기록
│   └── retrospectives/       # 정기 회고
├── workspace/                 # 진행중 업무
├── templates/                 # 산출물 템플릿
└── scripts/                   # 자동화 스크립트
```

**각 디렉토리에 CLAUDE.md가 있다** — 해당 디렉토리 작업 시 필요한 규칙만 로딩된다.

## 핵심 기능

### 1. 성장 어드바이저

업무가 들어오면 자동으로 성장 목표(`growth/focus-areas.md`)와의 접점을 분석한다.
관련 영역이 있으면 더 깊은 학습/시도를 제안한다.

### 2. Knowledge Gate

업무 완료 시 반드시 통과해야 하는 지식 기록 게이트.
배운 것을 Wiki에 기록하고, 인덱스(`context/`)를 업데이트한다.

### 3. 연속성
성장 기록, 지식 인덱스, 워크플로우는 그대로 이어간다.

## 지원 Wiki

- Notion (MCP 연동)
- Confluence (MCP 연동)
- Obsidian (로컬)
- 기타 (수동 링크 관리)
