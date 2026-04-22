# Part 1 — 학습 노트

**작성일**: 2026-04-23
**소스 기반**: a02, a06, a07, c13
**작성 목적**: Clarify 단계에서 드러난 §5 갭 4개, §6 질문 3개를 채운다.

---

## 핵심 한 문장

> 하네스 엔지니어링이란, **에이전트가 실수할 때마다 다시는 같은 실수를 하지 않도록 환경을 수정하는 누적 작업**이다. 재질의가 아니라 설정 변경이다.

---

## 갭 1 — 계층 방향: harness engineering은 context engineering의 부분집합

**내 직관이 틀렸던 부분**: 하네스가 최상위 개념이 아님.

**실제 계층 (a06)**:
```
context engineering  ← 가장 넓은 개념
  └─ harness engineering  ← context engineering의 부분집합
        └─ prompt engineering  ← 가장 좁은 개념
```

- **Prompt engineering**: 하나의 프롬프트를 잘 쓰는 기술. 입력 최적화.
- **Context engineering**: AI 에이전트의 컨텍스트 윈도우에 무엇이 들어가는지를 체계적으로 관리하는 모든 기술. Dex Horthy (12-factor agents)가 명명.
- **Harness engineering**: context engineering 중에서 특히 **코딩 에이전트의 구성 지점(CLAUDE.md·훅·스킬·서브에이전트·MCP)을 활용해 성능과 신뢰성을 높이는 실무**.

**실무적 의미**: 프롬프트를 잘 쓰는 것(prompt engineering)은 harness가 없는 상태에서의 임시방편. harness가 갖춰지면 프롬프트 자체는 오히려 더 짧아져도 된다.

---

## 갭 2 — 구성 레버 조합 순서

**단계별 권장 순서 (a06)**:

1. **CLAUDE.md부터** — 다른 설정 전에 먼저. 가장 직접적인 시스템 프롬프트 레이어.
2. **Skills** — 반복되는 지식·절차를 모듈화. 필요할 때만 로드(progressive disclosure).
3. **Sub-agents** — 복잡한 태스크, 긴 컨텍스트 작업. "context firewall"로서 중간 소음이 상위 스레드에 쌓이지 않게 격리.
4. **Hooks** — 자동화된 통합, 결정적 제어 흐름 필요 시. (예: 종료 전 검증 실행)
5. **MCP** — 외부 도구 연결이 필요할 때.

**비개발자 관점의 진입 순서**:
- 지금 당장 쓸 수 있는 것: **CLAUDE.md** (텍스트 파일, 코드 없음)
- 다음 단계: **Skills** (markdown 파일로 작성 가능)
- 나중 단계: Hooks/MCP (설정 파일 또는 스크립트 필요)

**중요 원칙**: 레버를 많이 쌓는다고 좋아지지 않는다. ETH Zurich 연구에서 agentfile이 많을수록 오히려 성능이 낮아진 사례가 있음 (아래 갭 3).

---

## 갭 3 — LLM 생성 CLAUDE.md가 왜 해로운가

**ETH Zurich 연구 결과 (a06)**:
138개 agentfile(CLAUDE.md·AGENTS.md류) 검증:
- LLM 자동 생성: 성능 **악화** + 토큰 비용 20%+ 증가
- 사람이 쓴 것: 약 4% 개선 (미미하지만 양수)

**메커니즘 — 왜 LLM 생성이 해로운가**:
1. **"중요한 것"이 너무 많아지면 아무것도 중요하지 않다**: LLM이 쓴 파일은 과도한 지시가 들어있음. 에이전트가 locally pattern-matching만 하고 전체 의도를 놓침.
2. **컨텍스트를 잡아먹는다**: 거대한 agentfile은 실제 태스크·코드·관련 문서가 들어올 공간을 빼앗음.
3. **로팅(rotting)**: LLM이 생성한 내용은 금방 구식이 됨. 사람이 유지보수하지 않으면 "현실과 맞지 않는 유인물"이 됨.
4. **추론 토큰 낭비**: 에이전트가 agentfile 지시를 처리하는 데 reasoning 토큰을 14~22% 더 소비하고, 더 많은 툴 호출 단계를 거침.

**결론 — 내가 바꿔야 할 것**:
- AI에게 CLAUDE.md 작성 일임 → 중단
- 짧게, 직접 쓰기: "Less is more." 필요한 지시만, 최소한으로.
- 수시로 검토·정리: 틀린 내용, 오래된 내용은 제거.

---

## 갭 4 — "재질의"에서 "영구 차단"으로

**현재 방식**: AI가 실수 → 원인 추적 → 재질의 (매 세션 반복)

**하네스 방식**: AI가 실수 → 원인 추적 → **CLAUDE.md·스킬·훅에 규칙 추가** → 같은 실수는 다음 세션부터 자동 방지

**Mitchell Hashimoto 정의 (c13)**:
> "It is the idea that anytime you find an agent makes a mistake, you take the time to engineer a solution such that the agent **never makes that mistake again**."

**구체적 전환 방법**:

| 상황 | 재질의 방식 (현재) | 하네스 방식 (목표) |
|------|-------------------|-------------------|
| 에이전트가 한국어 대신 영어로 응답 | 매번 "한국어로 답해줘" 추가 | CLAUDE.md에 `항상 한국어로 응답` 한 줄 추가 |
| 에이전트가 특정 형식 무시 | 매번 형식 재지시 | CLAUDE.md에 출력 형식 규칙 고정 |
| 에이전트가 승인 없이 파일 수정 | 매번 "확인 먼저"라고 지시 | Hooks — `PreToolUse`에서 파일 수정 전 승인 요구 |
| 에이전트가 매번 같은 오류 반복 | 매번 정정 | Skills에 "이 작업에서 흔한 실수" 참고 문서 추가 |

**비개발자 진입점**: CLAUDE.md만으로 시작 가능. 훅·스킬은 나중.

---

## §6 질문 답변

### Q1. 재질의 → 영구 차단 전환의 첫 걸음은?

"실수 로그"를 만든다. AI가 같은 실수를 두 번 하면 그 규칙을 CLAUDE.md에 추가한다는 개인 원칙을 세운다. 처음엔 1~2줄짜리 규칙으로 충분. 단, AI가 아닌 **본인이 직접 쓸 것**.

### Q2. Context engineering과 harness engineering의 실무 경계는?

- Harness engineering = Claude Code·Codex 같은 코딩 에이전트의 **구성 파일·툴 레이어** 조정
- Context engineering = 그보다 넓음 — 어떤 AI 시스템이든 컨텍스트 윈도우에 무엇을 넣고 뺄지를 설계하는 것 전체

**실무 판단**: Claude Code를 쓴다면 harness engineering이 primary. 만약 API 직접 호출이나 LangChain 계열이라면 context engineering 개념이 더 직접 적용됨.

### Q3. 비개발자 업무(문서·분석·기획)에 같은 원칙이 적용되는가?

**Yes — 핵심 원칙은 동일하다** (a06, c13 모두 코딩에 국한하지 않음):
- "실수 → 영구 차단"은 코드 작업이 아닌 문서 작업에도 적용 가능
- "CLAUDE.md에 출력 형식 규칙"은 업무 문서 작성에도 직접 사용 가능
- 단, "자동 검증(테스트 통과 여부)"은 비개발자 업무에서 직접 구현이 어려움 → **체크리스트 형식의 명시적 성공 기준**으로 대체 가능

---

## 이 Part 읽기 후 업데이트할 §5

| §5 항목 | 상태 |
|---------|------|
| 계층 방향 역전 | ✅ 해소 — context engineering ⊃ harness engineering |
| 구성 레버 조합 방법 | ✅ 해소 — CLAUDE.md → Skills → Sub-agents → Hooks → MCP 순 |
| LLM 생성 CLAUDE.md 메커니즘 | ✅ 해소 — ETH Zurich 4가지 이유 |
| 영구 차단 메커니즘 없음 | ✅ 해소 — 방법 파악, 실습이 다음 단계 |

---

## 실습 하네스 후보 (Part 1 → project-1)

**선정 기준**: §5 갭 4개 중 "비개발자가 지금 당장 적용 가능한 것"

**후보**: CLAUDE.md 재작성 하네스
- 현재 AI 작성 CLAUDE.md → 직접 작성 방식으로 전환
- 실제 업무에서 에이전트가 반복하는 실수 2~3개를 CLAUDE.md 규칙으로 고정
- 성공 기준: "같은 실수에 재질의 없이 세션이 완료됐다"

→ 승인되면 `/harnesses/project-1/` 로 진행
