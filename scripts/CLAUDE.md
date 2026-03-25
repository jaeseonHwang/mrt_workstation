# scripts/

자동화 스크립트 디렉토리.

## 스크립트 목록

| 스크립트 | 용도 | 사용법 |
|---------|------|--------|
| `setup-task.sh` | 업무별 격리 workspace 생성 + repo 클론 | `./setup-task.sh <task-id> <repo1> [repo2]...` |

## 규칙

- 스크립트 실행 전 `config/profile.yaml`의 경로 설정을 확인한다
- `setup-task.sh`는 profile.yaml의 `workspace.workspace_root`와 `company.git_org` 설정을 사용한다
