# templates/

업무 산출물 템플릿 디렉토리.
워크플로우 각 단계에서 해당 템플릿을 기반으로 문서를 생성한다.

## 템플릿 목록

| 파일 | 용도 | 사용 시점 |
|------|------|-----------|
| `task-analysis.md` | 업무 분석서 | 업무 접수 시 |
| `requirements.md` | 요구사항 정리서 | 맥락 파악 후 |
| `proposal.md` | 역제안서 | 역제안 시 (선택) |
| `dev-plan.md` | 개발계획/공수 산정 | 대규모 업무 시 (선택) |
| `tech-design.md` | 기술 설계서 | 설계 단계 |
| `knowledge-gate.md` | Knowledge Gate 체크리스트 | 업무 완료 시 |
| `knowledge-entry.md` | Wiki 지식 항목 초안 | Knowledge Gate에서 Wiki 작성 시 |
| `decision-record.md` | 기술 의사결정 기록 (ADR) | 중요 기술 결정 시 |
| `quarterly-retro.md` | 분기 회고 | `/project:retro` 실행 시 |

## 사용 규칙

- 템플릿은 수정하지 않는다 (원본 보존)
- 실제 문서는 `workspace/{task-id}/`에 복사하여 작성한다
- 모든 필드를 채울 필요는 없다. 해당 없는 항목은 "해당 없음"으로 표시하거나 삭제한다
