# 브리프 — Project 2: Stop 훅 완료 알림 하네스

**연결 Part**: Part 2 (Claude Code 구성 요소)
**작성일**: 2026-04-23
**상태**: ✅ 완료

---

## 과제 정의

- **문제**: Claude 작업이 끝나도 알림이 없어서 화면을 계속 확인해야 함
- **Output**: Stop 훅 — 완료 시 팝업 + 완료 시각 자동 기록
- **Done 기준**: Claude 응답 완료 후 팝업이 뜨고, `completion.log`에 시각이 기록된다

## 5단계

| 단계 | 상태 |
|------|------|
| Clarify | ✅ 완료 |
| Context | ✅ 완료 |
| Plan | ✅ 완료 |
| Generate | ✅ 완료 |
| Evaluate | ✅ 완료 |

## 생성 파일

| 파일 | 역할 |
|------|------|
| `.claude/settings.json` | Stop 훅 등록 |
| `harnesses/project-2/stop-hook.sh` | 팝업 + 로그 실행 스크립트 |
| `harnesses/project-2/completion.log` | 완료 시각 누적 기록 (자동 생성) |

## 주의사항

- Stop 훅은 **매 응답 완료마다** 발동한다 (세션 종료 시만이 아님)
- 팝업이 너무 자주 뜨면 Evaluate 단계에서 조건 추가 가능
