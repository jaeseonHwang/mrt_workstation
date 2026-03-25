# config/

개인 프로필과 환경 설정을 관리하는 디렉토리.

## 파일

- `profile.template.yaml` — 프로필 템플릿. 온보딩 시 참고용.
- `profile.yaml` — **실제 개인 프로필**. 온보딩(`/project:init`)으로 생성됨.

## profile.yaml 구조

| 섹션 | 설명 | 변경 빈도 |
|------|------|-----------|
| `personal` | 이름, 역할, 경력 | 거의 없음 |
| `tech_stack` | 기술 스택 | 연 1~2회 |
| `company` | 현재 회사 환경 | 이직 시 |
| `growth` | 성장 목표 요약 | 분기 1회 |
| `wiki` | 외부 Wiki 연동 설정 | 설정 변경 시 |
| `tools` | 사용 도구 설정 | 설정 변경 시 |
| `language` | 언어 설정 | 거의 없음 |

## 규칙

- `profile.yaml`은 `.gitignore`에 포함하지 않는다 (개인 repo이므로)
- 민감 정보(API 키 등)는 환경 변수로 관리한다. profile.yaml에 넣지 않는다.
- 이직 시 `company` 섹션만 업데이트한다. 나머지는 유지된다.
