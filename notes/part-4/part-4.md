# Part 4 — 하네스 구현 사례 (코드 레벨)

**상태**: Clarify 단계 대기 (Part 3 완료 후 진입)
**작성 시작**: 2026-04-23

---

## 1. Part 주제

두 개의 대비되는 **실제 구동하는 하네스 구현**을 비교 분석한다. 하나는 "spec-first workflow engine" (Ouroboros), 다른 하나는 "blocker-bypass scraper" (insane-search). 서로 다른 문제를 다루지만 둘 다 **진짜 문제 정의 → 다단 검증 → 확실한 실패 선언**이라는 공통 구조를 쓴다.

## 2. 매핑 소스

| ID | 소스 | 왜 이 Part인가 |
|----|------|----------------|
| a04 | Ouroboros (Q00/ouroboros) README | Specification-first workflow engine. Claude Code/Codex/Hermes/OpenCode 런타임 지원. 6 Phase 구조 |
| a05 | insane-search (fivetaku) README | WAF/차단 우회 하네스. 5-Phase adaptive scheduler. No-Site-Name 편향 방지 원칙 |
| (Part 진행 시) | Ouroboros 코드 본체 일부 | Part 시작 시 필요 영역만 선택 수집 (예: `reflect.py`, runtime-guides) |

---

## 3. 자료가 다루는 핵심 개념 (사용자 참조용)

### 3.1 Ouroboros 포지셔닝 (a04)

> "Stop prompting. Start specifying."

- 사용자와 AI 런타임(Claude Code·Codex CLI·Hermes·OpenCode) **사이**에 위치
- 즉흥 프롬프팅 → 구조화된 specification-first workflow로 교체
- "Most AI coding fails at the **input**, not the output. The bottleneck is not AI capability — it is human clarity."

### 3.2 Ouroboros 문제 정의 프레임

| 문제 | 기본 AI 코딩 | Ouroboros 해법 |
|------|-------------|----------------|
| Vague prompts | AI가 추측, 사용자가 재작업 | Socratic interview가 숨은 가정 노출 |
| No spec | 중간에 아키텍처 drift | Immutable seed spec이 의도 고정 |
| Manual QA | "좋아 보임" = 검증 아님 | 3-stage 자동 평가 게이트 |

### 3.3 Ouroboros 6 Phase 루프

```
Interview → Seed → Execute → Evaluate
    ↑                           ↓
    └─── Evolutionary Loop ─────┘
```

| Phase | 기능 |
|-------|------|
| **Interview** | Socratic 질문으로 숨은 가정 노출 |
| **Seed** | 답변을 immutable spec으로 결정화. Ambiguity ≤ 0.2 게이트 |
| **Execute** | Double Diamond: Discover → Define → Design → Deliver |
| **Evaluate** | 3-stage gate: Mechanical ($0) → Semantic → Multi-Model Consensus |
| **Evolve** | "What do we still not know?" → Reflect → 다음 세대 seed |

- **Convergence 조건**: ontology similarity ≥ 0.95
- `reflect.py` 주석: "This is where the Ouroboros eats its tail: the output of evaluation becomes the input for the next generation's seed specification."

### 3.4 Ouroboros Ralph 확장

- `ooo ralph` — evolutionary loop를 convergence까지 persistent 실행
- **Stateless**: EventStore가 full lineage 재구성 → 머신 재시작에도 같은 지점에서 재개
- Part 3 Ralph보다 구조화된 상위 계층

### 3.5 Ouroboros 진입점

| 방식 | 사용 |
|------|------|
| `ooo <cmd>` 스킬 | AI coding agent 세션 내부 |
| `ouroboros` CLI | 터미널 |
| Claude Code plugin | `claude plugin marketplace add Q00/ouroboros` |
| pip/uv/pipx | `ouroboros-ai[claude\|litellm\|mcp\|tui\|all]` extras |

### 3.6 insane-search 포지셔닝 (a05)

> "The scraper that's too stubborn to quit."

- "No pre-judged 'this site can't be accessed' labels. Every site gets the full chain."
- 의존성 자동 설치 (curl_cffi, feedparser, yt-dlp)
- API 키·설정·OAuth 전혀 필요 없음

### 3.7 insane-search 4(+1) Phase Adaptive Scheduler

```
Phase 0: Special endpoint index (공식 API 우선)
  ↓ not in index / 실패
Phase 1: Lightweight probes (병렬)
  · WebFetch + Jina Reader
  · curl with Chrome/Mobile/Googlebot UAs
  · URL variants: m.{domain}, .json, /rss, /feed
  · Sidecar: AMP cache, archive.today, Wayback
  ↓ 403/429/WAF headers/challenge body 감지
Phase 2: TLS impersonation + identity spoofing
  · curl_cffi with safari → chrome → firefox
  · Homepage cookie warming → referrer chain → locale headers
  · Akamai _abck 행동 챌린지 감지 → Phase 3으로 스킵
  ↓ TLS bypass 실패 / JS 챌린지 감지
Phase 3: Full browser
  · Playwright MCP (navigate → snapshot → evaluate)
  · 숨은 API 발견 (network_requests 분석)
  ↓ login/paywall 감지
Exit: "authentication required" — 어떤 phase로도 못 뚫음
```

### 3.8 insane-search 설계 불변식

- **단일 진입점**: `python3 -m engine <URL>` 또는 `from engine import fetch`
- **편향 금지 (No-Site-Name Rule)**: `engine/**`, `waf_profiles.yaml`에 특정 사이트 하드코딩 금지
- **힌트는 런타임에만**: 사이트 고유 정보는 CLI/`user_hint` 경유
- **4-계층 검증 AND**: 챌린지 마커 / 크기 / 쿠키 / success_selectors
- **HTTP 200은 검사 시작 조건이지 성공 아님** — 첫 200에서 탈출 금지
- **실패 선언은 전수 시도 후에만** — 격자(URL × TLS × Referer × Playwright) 전부 돌린 뒤

### 3.9 insane-search 고급 룰 (R7 — WAF 조기 감지 시 병렬 경로)

- engine을 background로 띄우고, Claude는 MCP Playwright로 정찰
- `browser_network_requests`로 내부 API 엔드포인트 추출 → engine 재호출
- "SPA + WAF 사이트는 HTML만 보호하고 내부 API는 얕은 방어"라는 관찰
- 경제성: HTML 격자 65초 vs MCP 정찰 + API 재호출 5.5초

### 3.10 두 하네스의 공통 구조

| 단계 | Ouroboros | insane-search |
|------|-----------|---------------|
| 진짜 문제 정의 | Interview (Socratic) | 의도 분류 (URL/핸들/키워드) |
| 다단 검증 | Evaluate 3-stage (Mechanical/Semantic/Consensus) | 4-계층 검증 (marker/size/cookie/selector) |
| 명확한 실패 선언 | non-convergence 종료 | `authentication required` exit |
| 재사용 가능 단위 | Skills/CLI `ooo <cmd>` | Phase 0 index + `waf_profiles.yaml` |
| 편향 방지 | Seed spec immutable | No-Site-Name Rule |

### 3.11 대비점

| | Ouroboros | insane-search |
|---|-----------|---------------|
| 문제 영역 | 소프트웨어 생성 (generate code) | 정보 수집 (fetch content) |
| 루프 종류 | Evolutionary (ontology 수렴) | Escalating (phase 상승) |
| 상태 관리 | EventStore (stateless 재구성) | Runtime only (힌트 저장 금지) |
| 성공 지표 | Semantic + Consensus | 4-계층 AND |
| 적합한 Ralph | `ooo ralph` — 수렴까지 | 적합하지 않음 (1회성 fetch) |

---

## 4. 내가 이미 아는 것

- [ ] (비워둠)

## 5. 내가 모르는 것

- [ ] (비워둠)

## 6. 질문 · 검증하고 싶은 것

- (비워둠)

## 7. 실습 하네스 후보 (Clarify 후 결정)

§4–§6 작성 후 두 갈래 중 택 1:
- **A안** — 본인 작업에서 "입력 불명확으로 재작업 반복" 문제 → Ouroboros 스타일 interview/seed 단계 적용
- **B안** — 본인 작업에서 "검증 단계 모호" 문제 → insane-search의 다단 검증 + 실패 선언 구조 채택

→ `/harnesses/project-4/` 진행.

---

## 부록: 읽기 순서 (제안)

1. **a04 Ouroboros README (21KB)** — 6 Phase + Ralph 확장 + 설치
2. **a05 insane-search README (10KB)** — 5 Phase + 편향 방지 원칙
3. (필요 시) Ouroboros `reflect.py` / insane-search `engine/fetch_chain.py` 코드 본체 선택 수집
