# Part 2 — Claude Code 구성 요소 (재료)

**상태**: Clarify 완료 — 노트 작성 완료 (part-2-notes.md)
**작성 시작**: 2026-04-23

---

## 1. Part 주제

Claude Code라는 하네스의 **실체적 부품**을 빠짐없이 파악한다. Part 1이 "왜"라면 이 Part는 "무엇으로 이루어졌는가". 각 부품의 목적·경계·조합 방법을 정리해 Part 3 이후의 실습 토대를 만든다.

## 2. 매핑 소스

| ID | 소스 | 왜 이 Part인가 |
|----|------|----------------|
| a01 | Claude Code overview (공식) | 공식 기능 지도 — 진입점, 통합, 확장 방식 전체 조감 |
| a03 | Agent SDK overview (공식) | SDK 레벨 제어지점. Python/TypeScript 라이브러리로서의 Claude Code |
| c11b | 전현준 — claude-code-guide | 한국어 12모듈 실무 정리. 공식 문서와 교차 검증 |
| c11c | 전현준 — oh-my-claudecode | 실제 프로덕션 플러그인으로서 부품들을 어떻게 조합했는지의 레퍼런스 |

---

## 3. 자료가 다루는 핵심 개념 (사용자 참조용)

### 3.1 진입점 (Surfaces)

- Terminal CLI (native install, Homebrew, WinGet, PowerShell)
- VS Code / Cursor 확장
- Desktop app (macOS / Windows x64/ARM64)
- Web (claude.ai/code)
- JetBrains (IntelliJ, PyCharm, WebStorm)
- Slack, GitHub Actions, GitLab CI/CD

### 3.2 Core concepts (공식 문서 목차)

- How Claude Code works (에이전트 루프)
- Extend Claude Code (확장 진입점)
- `.claude` 디렉터리 구조
- Context window 관리
- Memory / Permission modes

### 3.3 확장점 12 모듈 (c11b 정리)

| # | 모듈 | 핵심 |
|---|------|------|
| 01 | Slash Commands | 사용자 명령어 단축 |
| 02 | Memory | `CLAUDE.md` 기반 세션 간 컨텍스트 |
| 03 | Skills | 재사용 가능한 자동화 기능 (progressive disclosure) |
| 04 | Subagents | 전문 AI 어시스턴트 위임 (context firewall) |
| 05 | MCP | 외부 도구 연결 프로토콜 |
| 06 | Hooks | 이벤트 기반 자동화 (26개 이벤트) |
| 07 | Plugins | 기능 번들 패키지 |
| 08 | Checkpoints | 세션 저장·되감기 |
| 09 | Advanced | 플래닝 모드, 백그라운드, 권한 |
| 10 | CLI Reference | 터미널 명령어 |
| 11 | Deployment & Admin | Bedrock, Vertex, Foundry, 정책 |
| 12 | Agent SDK | SDK 기반 에이전트 개발 |

### 3.4 Agent SDK (a03)

- 과거 "Claude Code SDK" → "Claude Agent SDK"로 리네이밍
- Python / TypeScript 양쪽 지원 (TypeScript V2 preview 존재)
- Opus 4.7은 Agent SDK v0.2.111+ 필요
- 범주:
  - Core: agent loop, sessions, Claude Code features 재사용
  - I/O: streaming input, approvals, streaming output, structured outputs
  - Tools: custom tools, MCP, tool search (도구 스케일링), subagents
  - Customize: system prompt modification, slash commands, skills, plugins in SDK
  - Control: permissions, hooks, file checkpointing, cost tracking, OpenTelemetry, todo tracking
  - Deployment: hosting, secure deployment

### 3.5 오케스트레이션 패턴 (c11c 실증)

| Mode | 설명 | 용도 |
|------|------|------|
| Team (canonical) | `team-plan → team-prd → team-exec → team-verify → team-fix` 단계 파이프라인 | 공유 태스크 리스트 조율 |
| Autopilot | 단일 리드 에이전트 자율 실행 | 최소 절차의 엔드투엔드 |
| Ultrawork | 최대 병렬 (비-Team) | 버스트 병렬 수정/리팩터 |
| Ralph | verify/fix 루프 지속 모드 | 완전 완료 필수 (silent partial 금지) |
| Pipeline | 순차 단계 처리 | 엄격한 순서의 다단 변환 |
| Swarm / Ultrapilot (legacy) | Team으로 라우팅되는 호환 파사드 | 기존 워크플로우 호환 |

요구 설정: `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS: "1"` in `~/.claude/settings.json`

### 3.6 MCP의 위치

- a01: "Model Context Protocol is an open standard for connecting AI tools to external data sources"
- Google Drive 디자인 문서, Jira 티켓, Slack 데이터, 커스텀 툴링 연결
- a03에서 "Connect to external tools with MCP", "Scale to many tools with tool search"로 세분

### 3.7 결합 구조 (Harness 관점에서의 배치)

- **결정적 주입 레이어**: CLAUDE.md/AGENTS.md, Slash Commands 정의
- **이벤트 레이어**: Hooks (PreToolUse, PostToolUse, Stop 등 26개)
- **런타임 연결 레이어**: MCP 서버, 커스텀 도구
- **지식 모듈화 레이어**: Skills (필요 시 로드), Subagents (격리 실행)
- **관측·제어 레이어**: Permissions, Checkpoints, OpenTelemetry

### 3.8 Claude Code vs Agent SDK 선택 기준

- Claude Code: 대화형 개발, 인간이 직접 지시·검토
- Agent SDK: 프로그램적 에이전트 구성, 서비스 임베딩, 자동화 파이프라인
- 두 방식 모두 동일 agent loop·context management 공유

---

## 4. 내가 이미 아는 것

- [x] **CLAUDE.md (Memory)** — Project 1에서 직접 작성·배포까지 완료
- [x] **Slash Commands** — 매 세션 직접 사용 중 (/plugin, /pdca 등)
- [x] **Skills** — bkit를 통해 로드·실행 구조 경험
- [x] **Plugins** — /plugin install·marketplace 직접 사용
- [x] **Ralph** — Part 3 학습으로 개념 파악 (bash 루프 + Stop 훅)

## 5. 내가 모르는 것

- [ ] **Hooks** — 이름은 알지만 26개 이벤트가 무엇인지, 실제 어떻게 설정하는지 불명확
- [ ] **Checkpoints** — 존재 자체를 처음 알았음
- [ ] **Agent SDK** — Python/TypeScript 라이브러리로서의 Claude Code 개념이 생소
- [ ] **MCP, Subagents** — 직접 써본 적 없음 (별도 확인 필요)

## 6. 질문 · 검증하고 싶은 것

- Hooks: 비개발자가 실제로 쓸 수 있는 훅 사례가 있는가?
- Checkpoints: 어느 시점에 저장하고, 어떻게 되감는가?
- Agent SDK: 비개발자에게도 관련이 있는가, 아니면 개발자 전용인가?

## 7. 실습 하네스 후보 (Clarify 후 결정)

§4–§6 작성 후, "모르는 것" 중 본인 작업에 실제 필요한 1개 부품을 선정해 `/harnesses/project-2/`로 진행.

---

## 부록: 읽기 순서 (제안)

1. **a01 Claude Code overview (19KB)** — 전체 지도
2. **c11b claude-code-guide README (2.6KB)** — 한국어 12모듈 체크리스트
3. **a03 Agent SDK overview (23KB)** — SDK 관점 교차 검증
4. **c11c oh-my-claudecode README (10KB)** — 실전 조합 사례
