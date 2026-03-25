---
description: Dev Workstation 초기 세팅 (프로필, 성장목표, Wiki 연동)
allowed-tools:
  - Read
  - Write
  - Grep
  - Glob
  - Bash(mkdir *)
---

# 온보딩: Dev Workstation 초기 세팅

`config/profile.yaml`이 존재하는지 확인한다.
이미 존재하면 "이미 세팅되어 있습니다. 프로필을 수정하시겠습니까?"라고 안내한다.

## 온보딩 순서

아래 순서대로 대화를 통해 정보를 수집한다.
한 번에 모든 질문을 던지지 않는다. 단계별로 진행한다.

### Step 1: 기본 프로필

다음을 질문한다:
- 이름 (또는 닉네임)
- 현재 역할 (예: 백엔드 개발자, 풀스택 개발자)
- 경력 연차
- 선호 언어: 대화/문서 언어, 코드/커밋 메시지 언어

### Step 2: 기술 스택

다음을 질문한다:
- 주력 언어 및 프레임워크
- 프론트엔드 (해당되면)
- 인프라/DevOps (해당되면)
- 데이터/ML (해당되면)

### Step 3: 현재 업무 환경

다음을 질문한다:
- 현재 회사명 (또는 프리랜서/학생)
- 소속 팀
- 로컬 프로젝트 경로 (예: ~/dev/repo/, ~/projects/)
- Git 조직/그룹 (예: github.com/mycompany)
- 주요 repo 목록 (현재 주로 작업하는 것들)

### Step 4: 성장 목표

다음을 질문한다:
- 기술적으로 집중하고 싶은 영역 (1~3개)
  - 각 영역에서 달성하고 싶은 구체적 목표
  - 관련 키워드
- 도메인으로 깊게 이해하고 싶은 영역 (1~3개)
  - 각 영역에서 달성하고 싶은 구체적 목표

### Step 5: 지식 저장소

다음을 질문한다:
- 지식을 저장할 Wiki 플랫폼: Notion / Confluence / Obsidian / 기타
- 연동 가능 여부 (MCP 설정 상태)
- Wiki 내 지식 저장 구조가 이미 있는지, 새로 만들지

### Step 6: 도구 환경

다음을 질문한다 (해당하는 것만):
- 프로젝트 관리: Jira / Linear / GitHub Issues / Notion / 없음
- 디자인 도구: Figma / 없음
- 메신저: Slack / Teams / Discord / 없음

## 수집 후 자동 생성

수집한 정보로 아래 파일들을 생성한다:

1. **`config/profile.yaml`**: `config/profile.template.yaml`을 기반으로 실제 값 채움
2. **`growth/focus-areas.md`**: Step 4의 성장 목표를 구조화하여 작성
3. **`context/domains/_index.md`**: Step 4의 도메인 영역으로 초기 카테고리 생성
4. **`context/systems/_index.md`**: Step 3의 주요 repo로 초기 시스템 목록 생성
5. **`context/tech-radar.md`**: Step 2의 기술 스택으로 초기 레이더 작성

생성 후 결과를 요약하여 보여주고, 수정이 필요한 부분이 있는지 확인한다.

## 완료 메시지

```
Dev Workstation 세팅이 완료되었습니다!

사용 가능한 명령어:
- /project:task — 새 업무 시작
- /project:growth-check — 성장 목표와 현재 업무의 접점 확인
- /project:knowledge-gate — 업무 완료 시 지식 기록
- /project:retro — 정기 회고 작성
```
