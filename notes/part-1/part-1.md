# Part 1 — 하네스의 정의와 원칙 (What & Why)

**상태**: Clarify 단계 — 사용자 작성 대기
**작성 시작**: 2026-04-23

---

## 1. Part 주제

하네스 엔지니어링이라는 개념이 **왜 등장했는지**, **무엇인지**, **어디까지 포함하는지**를 정리한다. 도구·구현보다 정의와 원칙이 우선.

## 2. 매핑 소스

| ID | 소스 | 왜 이 Part인가 |
|----|------|----------------|
| a06 | HumanLayer — "Skill Issue: Harness Engineering for Coding Agents" | 가장 상세한 정의·구성 레버 분해. `coding agent = AI model(s) + harness` 공식 및 context engineering 관계 명시 |
| a07 | OpenAI — "Harness engineering: leveraging Codex in an agent-first world" (Ryan Lopopolo, 2026-02-11) | 엔지니어 역할 재정의, "Humans steer. Agents execute." 철학. 1M LOC/0 수동 코드 실험 |
| c13 | Mitchell Hashimoto — "My AI Adoption Journey" (2026-02-05) | 6단계 AI 채택 여정 중 Step 5 "Engineer the Harness"에서 용어 정립 |
| a02 | Anthropic Engineering — "Building Effective AI Agents" | 하네스 논의 이전의 에이전트 설계 원칙 배경 |

---

## 3. 자료가 다루는 핵심 개념 (사용자 참조용)

> 아래는 Claude가 소스에서 추출한 개념 목록이다. 읽고서 §4–§6을 작성할 때 체크리스트로 쓴다.

### 3.1 정의

- **하네스 = 모델 바깥의 모든 것**: 시스템 프롬프트, 도구/MCP, 컨텍스트, 서브에이전트, 훅, 스킬, 메모리, AGENTS.md/CLAUDE.md 파일 등 (a06)
- **harness engineering**: Viv Trivedy가 명명. "configuration points를 활용해 coding agent의 출력 품질과 신뢰성을 개선하는 실무" (a06)
- **Mitchell Hashimoto 정의**: "에이전트가 실수를 할 때마다, 그 실수를 다시는 하지 않도록 해결책을 설계한다" (c13 Step 5)
- **OpenAI 관점**: 에이전트 런타임 **바깥**의 모든 것 — 백프레셔와 검증 메커니즘 중심 (a07, 단 a06 저자는 이 해석이 불명확하다고 지적)

### 3.2 왜 하네스인가 (모델이 아닌 이유)

- "better models, GPT-6 will fix it" 가설의 실패: 더 똑똑한 모델에게는 더 큰 문제를 맡기게 됨 → 실패 모드는 사라지지 않음 (a06)
- "configuration problem" — 모델이 아니라 설정 문제 (a06)
- **Terminal Bench 2.0 근거**: Opus 4.6 on Claude Code = #33위, 다른 하네스에 넣으면 #5위. 모델이 특정 하네스에 over-fit될 수 있음 (a06)

### 3.3 구성 레버 (Harness Configuration Points)

- **CLAUDE.md / AGENTS.md**: 시스템 프롬프트에 결정적으로 주입되는 repo 최상위 마크다운 (a06)
- **Skills**: 지식의 progressive disclosure (a06; Dex는 "Instruction Modules"로 명명)
- **MCP servers**: 외부 도구 프로토콜 (a06)
- **Sub-agents**: "context firewall" — 격리된 컨텍스트 윈도우로 복잡 작업 조율 (a06)
- **Hooks**: 자동화 통합 + 결정적 제어 흐름 (a06)
- **Memory**: 세션 간 컨텍스트 유지

### 3.4 컨텍스트 엔지니어링과의 관계

- Dex Horthy: context engineering = prompt engineering의 상위집합 (12-factor agents)
- harness engineering = context engineering의 **부분집합** (a06)
- 하네스 설계의 핵심 질문: "컨텍스트 윈도우를 어떻게 부풀리지 않고 관리할 것인가"

### 3.5 ETH Zurich CLAUDE.md 연구

- 138개 agentfile 검증 결과:
  - LLM 자동 생성 파일 → 성능 **악화** + 20%+ 비용 증가
  - 사람 작성 파일 → 약 4% 개선
  - 파일이 있으면 reasoning 토큰 14–22% 증가, 완료 단계 더 많이 소비
- 시사점: 하네스 구성 요소도 **무조건 많이 = 좋음 아님**. 신중한 설계 필요

### 3.6 엔지니어 역할 재정의 (a07 OpenAI 사례)

- 5개월 / 1M LOC / 0 수동 작성 코드 / 3→7명 팀
- 병목이 QA 용량으로 이동 → 해결: "application legibility" (앱 자체를 에이전트가 읽기 쉽게)
- Chrome DevTools MCP, LogQL/PromQL, worktree당 observability stack
- **AGENTS.md = 목차, 아닌 백과사전**. 100줄 내외. docs/ 구조화된 knowledge base가 system of record

### 3.7 Mitchell Hashimoto 6단계 (c13)

1. Drop the Chatbot (챗봇 버리기 → 에이전트 사용)
2. Reproduce Your Own Work (수작업 커밋을 에이전트로 재현하며 숙련)
3. End-of-Day Agents (퇴근 30분 전 에이전트 킥오프)
4. Outsource the Slam Dunks (확신 작업만 위임, 나머지는 직접)
5. **Engineer the Harness** (이 Part의 주제)
6. Always Have an Agent Running

### 3.8 원칙 (자료에서 반복되는 것)

- **Humans steer. Agents execute.** (a07)
- **주니어 개발자처럼 대하라** (Claude Code 해커톤 우승자 팁 — c-korea)
- **실수 → 하네스로 영구 차단** (c13 Mitchell)
- **over-fitting 주의**: 포스트트레이닝된 하네스에만 의존 금지 (a06)

---

## 4. 내가 이미 아는 것

> 위 §3 개념 중 이미 실무에서 경험·이해하고 있는 것들을 여기 기록. 체크박스로 정리하거나 자유 서술.

### 주제 1 — 하네스의 정의 (Q1, 2026-04-23)

**본인 정의**:
> "AI에게 제약을 줌으로써 내가 원하는 결과를 만들도록 강제하는 워크 프로세스. AI의 성능이 비약적으로 발전했으나 결과물을 사용자가 원하는 양식 및 수준으로 통제하기는 어려워지고 있음."

### 주제 2 — 왜 하네스인가 (Q2, 2026-04-23)

**본인 답변**:
> "모델의 성능은 결국 상향 평준화 될 것으로 결국 하네스 엔지니어링 역량이 차별화 포인트가 될 것"

**§3 매핑**:
- ✅ §3.2의 핵심 결론과 일치 — "더 똑똑한 모델에게는 더 큰 문제를 줌 → 실패 모드는 사라지지 않음"의 실천적 해석
- ✅ "하네스 역량이 경쟁 우위"라는 전략적 프레이밍 — §3.8 "반복 원칙"과 연결
- ✅ 모델을 쫓지 않겠다는 방향 결정 내포

---

**§3 매핑** (주제 1):
- ✅ §3.1 정의의 **"워크 프로세스"** 축을 잡고 있음 (자료의 "configuration points 활용 실무"와 같은 결)
- ✅ §3.2 "왜 하네스인가"의 문제의식을 선제적으로 포함 — "모델 성능↑이어도 통제는 어려움"이라는 a06의 핵심 논지와 일치
- ✅ "프로세스"로 개념화 (단발 프롬프트가 아닌 반복 가능한 구조라는 감각)

---

### 주제 8 — 반복 원칙 (Q8, 2026-04-23)

**본인 답변**: AI가 같은 실수 반복 시 → 원인 추적해 재질의, 또는 다른 AI 답변 붙여넣어 비교 분석 요청.

**§3 매핑**:
- ✅ 원인을 추적하는 습관 있음 — 좋은 시작점
- ⚠️ §3.8 Mitchell 핵심 원칙과 갭: "실수 → **그 자리에서 다시 지시**"는 매 세션마다 반복. "실수 → **하네스로 영구 차단**"(CLAUDE.md 규칙 추가, 훅 설정 등)으로의 전환이 이번 학습의 핵심 전환점

---

### 주제 7 — Mitchell Hashimoto 6단계 (Q7, 2026-04-23)

**본인 답변**: 최근까지 챗봇(Q&A) 방식 → 지금은 Claude Code·Databricks Genie Code(사내)로 결과 보면서 수정하는 방식 전환 중.

**§3 매핑**:
- ✅ §3.7 Mitchell 6단계 기준 현재 위치: **Step 1 완료(챗봇 탈출) → Step 2 진입 중(결과+수정 반복)**
- Step 3 (End-of-Day Agents) 이후는 아직 미경험
- → "지시만 하고 결과만 받는" 위임 위주 방식으로의 전환이 다음 목표

---

### 주제 6 — 엔지니어 역할 재정의 (Q6, 2026-04-23)

**본인 답변**: 사내 LLM 서비스(ChatGPT·Claude·Gemini), MS Azure ML, Databricks 기반 AI Agent 개발·배포 환경 있음. 다만 리소스 제약 + 비개발자 초보라 진입장벽 높음.

**§3 매핑**:
- ✅ §3.6 "엔지니어 역할 재정의" 맥락 — 도구 인프라는 갖춰진 환경, 하지만 아직 질의응답 수준 사용이 중심
- ✅ 중요 맥락 추가: **비개발자, 초보** — 이 Part 전체의 독해 기준
- → "Humans steer. Agents execute." 원칙이 아직 본인에게 실현되지 않은 상태

---

### 주제 3 — context engineering과의 관계 (Q3, 2026-04-23)

**본인 답변**:
> "각각은 연결된 개념이고 하네스 엔지니어링이 가장 상위의 개념으로서 나머지를 포함하고 있는 것 같다. 나는 유튜브 등을 통해 하네스 엔지니어링 개념, 유명 레포 등의 정보를 접하고 고수들의 워크플로우를 따라해서 내 일상이나 업무에 적용해 보는 연습을 하는 정도로 실질적 성과를 느끼지는 못하고 있음"

**§3 매핑**:
- ✅ 세 개념이 연결·포함 관계라는 인식 — 맞음
- ✅ 현재 레벨 정직하게 기록: 정보 수집·따라하기 단계, 실질적 성과 미달
- ⚠️ **계층 방향 역전** (→ §5에 기록): 하네스 엔지니어링이 "가장 상위"가 아니라, 자료(a06)에서는 반대 구조 — context engineering이 상위, harness engineering이 그 부분집합

---

## 5. 내가 모르는 것

> 위 §3 개념 중 용어는 들어봤지만 실체가 흐릿하거나, 한 번도 써본 적 없는 것들. "왜 필요한지 모르겠는 것"도 포함.

### 주제 4 — 구성 레버 (Q4, 2026-04-23)

**본인 답변**: CLAUDE.md / Skills / Hooks / MCP / Sub-agents 다섯 가지 모두 맛보기 수준으로 다뤄봄.

**§3 매핑**:
- ✅ §3.3 구성 레버 전체 인식 있음 — 맛보기 수준이지만 접촉은 됨
- → 각 레버의 "언제, 왜 쓰는지"와 "조합 방법"이 다음 확인 대상

---

- [x] **§3.4 계층 방향** (Q3에서 드러남): 자료는 `context engineering ⊃ harness engineering ⊃ prompt engineering` 구조 (하네스가 가장 상위가 아님). 이 역전이 실제로 무엇을 의미하는지 아직 와닿지 않음
### 주제 5 — ETH Zurich CLAUDE.md 연구 (Q5, 2026-04-23)

**본인 답변**: CLAUDE.md를 AI에게 작성 일임. 효과 검증 역량 없음.

**§3 매핑**:
- ⚠️ **§3.5 ETH Zurich 연구와 직결**: 연구 결과 LLM 자동 생성 agentfile은 성능 **악화** + 비용 20%+ 증가. 현재 방식이 연구가 가장 경고하는 패턴에 해당 → a06 정독 시 반드시 확인
- ✅ 검증 방법 자체를 모른다는 것을 인식하고 있음 (정직한 §5 신호)

---

- [x] §3.3 구성 레버 6종 — 맛보기 수준. 각 레버를 언제·왜 쓰는지, 조합 방법 아직 모름
- [x] **§3.5 ETH Zurich 연구** (Q5에서 드러남): LLM 생성 CLAUDE.md가 왜 오히려 성능을 낮추는지 메커니즘 불명. 검증 방법도 모름
- [x] **§3.8 반복 원칙** (Q8에서 드러남): "실수 → 영구 차단" 메커니즘 없음. 현재 방식은 매 세션 재질의 — 하네스에 누적되지 않음
- [ ] §3.5 ETH Zurich 연구 — "사람이 쓴 CLAUDE.md도 4%밖에 개선 안 됨"이 실제로 무엇을 의미하는지

---

## 6. 질문 · 검증하고 싶은 것

> 소스를 읽다 "정말 그런가?" 싶은 것, 실습으로 확인하고 싶은 것.

- **핵심 전환점 검증**: "재질의(세션마다 반복)" → "하네스로 영구 차단(누적)"으로 전환하는 구체적 방법이 무엇인지. CLAUDE.md를 AI가 아닌 내가 직접 쓰면 정말 달라지는가? (a06 정독 시 확인)
- **계층 방향 확인**: context engineering이 하네스의 상위개념이라면, 실무에서 둘의 경계는 어디인가? (a06 §3.4 교차 확인)
- **비개발자 적용 경로**: 위 모든 원칙이 코드 작업 외 업무(문서·분석·기획)에도 같은 방식으로 적용되는가?

---

## 7. 실습 하네스 후보 (Clarify 후 결정)

§4–§6 작성 완료 후, "모르는 것" 중 본인 실제 작업에 적용 가능한 1개를 선정하여 `/harnesses/project-1/` 로 진행.

---

## 부록: 이 Part 읽기 순서 (제안)

1. **c13 Mitchell (16KB)** — 맥락·동기부여. 6단계 서사로 짧음
2. **a06 HumanLayer (32KB)** — 가장 체계적 정의. 길지만 한 번은 정독
3. **a07 OpenAI (29KB)** — 스케일 사례. 추상적이지만 원칙 풍부
4. **a02 Anthropic (21KB)** — 배경 레퍼런스. 위 3개 후 대조용
