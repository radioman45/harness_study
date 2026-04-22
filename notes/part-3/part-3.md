# Part 3 — Ralph 루프 (단일 프롬프트 자율 실행 패턴)

**상태**: Clarify 단계 대기 (Part 2 완료 후 진입)
**작성 시작**: 2026-04-23

---

## 1. Part 주제

하네스의 가장 극단적인 사례 중 하나인 **Ralph Wiggum Technique**를 정확히 이해한다. 순수 bash 루프에서 Claude Code Stop 훅 구현까지, 그리고 이 기법이 어디서 통하고 어디서 망가지는지까지.

> "Ralph is a Bash loop." — Geoffrey Huntley

## 2. 매핑 소스

| ID | 소스 | 왜 이 Part인가 |
|----|------|----------------|
| b08 | Geoff Huntley — "Ralph Wiggum as a software engineer" (2025-07-14) | 원전. 철학·최초 정의·CURSED lang 사례 |
| b09 | Anthropic ralph-wiggum 플러그인 (전체 파일) | 공식 구현 — Stop 훅 기반, commands·hooks·scripts 코드 확인 가능 |
| b10 | HumanLayer — "A Brief History of Ralph" (2026-01-06) | 2025-06 → 2026-01 타임라인, 실증 사례 7+, 실패 교훈 |
| a07§Ralph | OpenAI 블로그의 Ralph Wiggum Loop 인용 | 빅테크 채택 근거 |

---

## 3. 자료가 다루는 핵심 개념 (사용자 참조용)

### 3.1 순수 형태의 정의 (b08)

```bash
while :; do cat PROMPT.md | claude-code ; done
```

- 이게 전부다. Ralph = 무한 bash 루프 + 고정 프롬프트 파일
- "Ralph can be done with any tool that does not cap tool calls and usage"
- 초기 구현은 Amp 기반: `while :; do cat PROMPT.md | npx --yes @sourcegraph/amp ; done`

### 3.2 핵심 철학 (b08·b09)

- **"deterministically bad in an undeterministic world"** — 결정적으로 나쁘지만, 비결정 세상에서는 그게 장점
- **Eventual consistency에 대한 믿음** — 결국 수렴한다
- **Ralph를 guitar처럼 튜닝** — 실패할 때마다 프롬프트에 "sign"을 추가 ("SLIDE DOWN, DON'T JUMP, LOOK AROUND")
- **Operator skill matters** — 좋은 모델이 아니라 좋은 프롬프트가 핵심
- **Persistence wins** — 자동 재시도 로직

### 3.3 두 가지 구현 방식

| | 원전 Bash 루프 (b08) | Anthropic Stop 훅 (b09) |
|---|---|---|
| 실행 위치 | 외부 셸 | Claude Code 세션 **내부** |
| 루프 메커니즘 | `while :; do ... done` | Stop 이벤트를 훅이 가로챔 |
| 종료 조건 | 수동 Ctrl+C | `--max-iterations` + `--completion-promise` |
| 구성 파일 | PROMPT.md 1개 | hooks.json + stop-hook.sh + commands/*.md |

### 3.4 b09 플러그인 실제 구조

```
.claude-plugin/plugin.json
commands/
  ├─ ralph-loop.md      # /ralph-loop 슬래시 커맨드 정의
  ├─ cancel-ralph.md    # /cancel-ralph 취소
  └─ help.md
hooks/
  ├─ hooks.json         # Stop 이벤트 → stop-hook.sh
  └─ stop-hook.sh       # 종료 가로채서 프롬프트 재주입
scripts/
  └─ setup-ralph-loop.sh
```

**hooks.json 핵심**:
```json
{
  "hooks": {
    "Stop": [{
      "hooks": [{
        "type": "command",
        "command": "${CLAUDE_PLUGIN_ROOT}/hooks/stop-hook.sh"
      }]
    }]
  }
}
```

**사용**:
```bash
/ralph-loop "<prompt>" --max-iterations <n> --completion-promise "<text>"
```

**CRITICAL RULE** (b09 commands/ralph-loop.md): completion-promise는 **실제로 완료됐을 때만** 출력. loop 탈출용 거짓 promise 금지.

### 3.5 프롬프트 작성 원칙 (b09)

1. **Clear Completion Criteria** — "good"이 아니라 측정 가능한 목록 + `<promise>COMPLETE</promise>`
2. **Incremental Goals** — Phase 1/2/3 단계 분리
3. **Self-correction (TDD)** — 실패 테스트 → 구현 → 테스트 → 수정 반복
4. **Escape Hatches** — `--max-iterations`는 필수. 막히면 "document blockers, list attempts, suggest alternatives" 지시 포함

### 3.6 적용 가능 영역 (b09)

**Good for**:
- 명확한 성공 기준
- 자동 검증 가능 (테스트, 린터)
- 그린필드 프로젝트
- 사용자가 자리 비울 수 있는 태스크

**Not good for**:
- 인간 판단·디자인 결정 필요
- 일회성 작업
- 불명확한 성공 기준
- 프로덕션 디버깅

### 3.7 실증 사례 타임라인 (b10)

| 시점 | 사건 |
|------|------|
| 2025-06-19 | Geoff가 Twitter GC meetup에서 Ralph 데모. "overbaking" 현상 언급 (오래 두면 post-quantum cryptography 같은 기괴한 창발) |
| 2025-07 | 공식 블로그 런칭. CURSED lang 개발 시작 |
| 2025-08 | Y Combinator hackathon — "6 repos overnight"에 bash 루프 적용, $297 API 비용으로 $50k 계약 완성 |
| 2025-08 | HumanLayer의 React 리팩터 실험 — 6시간 실행, PR은 머지 컨플릭트로 닫힘 → 교훈 도출 |
| 2025-09 | CURSED lang 공식 출시. stage-2 컴파일러(CURSED로 CURSED 컴파일) |
| 2025-10 | Claude Code Anonymous SF에서 5분 라이트닝 토크 |
| 2026-01 | Geoff Huntley와 "AI That Works" 심층 인터뷰 |
| 2026 Q1 | Anthropic 공식 ralph-wiggum 플러그인 채택 (b09) |
| 2026-02 | OpenAI 블로그(a07)가 자사 Codex workflow를 "effectively a Ralph Wiggum Loop"로 표현 |

### 3.8 Ralph 실패 교훈 (b10)

- **specs 엉망이면 결과도 엉망** — 대충 쓴 specs로 Ralph 돌리면 결과도 대충
- **desired end state 모르면 완료 판단 불가** — 어떻게 테스트할지 모르면 멈출 시점도 못 정함
- **iterating/exploring 중이면 Ralph 부적합** — 애초에 Ralph가 답이 아님
- **code is cheap** — 머지 컨플릭트나면 rebase보다 Ralph 재실행이 쉬움
- **변경 범위 관리**: 기존 코드베이스는 "1일 1개 작은 리팩터 cron"이 "50개 한 번"보다 낫다

### 3.9 연관 개념 (이후 Part에서 확장)

- **ETH Zurich CLAUDE.md 연구** (Part 1) — Ralph의 프롬프트 파일도 같은 함정 (자동생성 금지, 적게가 많이)
- **Stop 훅 일반화** (Part 2) — Ralph는 Stop 훅의 가장 극단적 활용 1건
- **Ouroboros `ooo ralph`** (Part 4) — convergence까지 persistent, stateless EventStore 기반 확장형 Ralph

---

## 4. 내가 이미 아는 것

- [ ] (비워둠)

## 5. 내가 모르는 것

- [ ] (비워둠)

## 6. 질문 · 검증하고 싶은 것

- (비워둠)

## 7. 실습 하네스 후보 (Clarify 후 결정)

실제 본인 작업 중 "명확한 성공 기준 + 자동 검증" 조건을 만족하는 1건을 선정 → Ralph 루프 기반 `/harnesses/project-3/`로 진행.

---

## 부록: 읽기 순서 (제안)

1. **b08 ghuntley 원전 (43KB)** — 철학과 원형. 분량 있지만 한 번 정독
2. **b09 플러그인 (README + commands/ralph-loop.md + hooks.json)** — 실제 구현. 작고 명확
3. **b10 HumanLayer history (14KB)** — 타임라인과 교훈, 실증 사례
