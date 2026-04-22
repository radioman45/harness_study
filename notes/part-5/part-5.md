# Part 5 — 한국 커뮤니티 맥락

**상태**: Clarify 단계 대기 (Part 4 완료 후 진입)
**작성 시작**: 2026-04-23

---

## 1. Part 주제

하네스 엔지니어링이 **한국 커뮤니티에서 어떻게 수용·확장되고 있는지** 정리한다. 두 축: (1) 개인 실무자 — 전현준의 공개 자료, (2) 이벤트 — 랄프톤. 한국 맥락에서 "영어권 수입 vs 자체 기여"를 분리해서 본다.

## 2. 매핑 소스

| ID | 소스 | 왜 이 Part인가 |
|----|------|----------------|
| c11 | HyunjunJeon GitHub 프로필 + 공개 레포 4건 | 한국 대표 실무자의 공개 산출물 지도 |
| c11a | fastcampus-harness-engineering-course (TREE만) | 강의 실습 레포의 공개 구조 (유료 본체 제외) |
| c11b | claude-code-guide README | 12모듈 한국어 Claude Code 가이드북 |
| c11c | oh-my-claudecode README | 실제 프로덕션 플러그인 (Team/Ralph 등 5개 mode) |
| c12a | 서울경제 — "랄프톤 한국 상륙" | 1회차 이벤트 개요 (2026-02-28 서울) |
| c12b | 서울경제 — "미국 확대" | 2회차 이벤트 + 후원사 증가 |
| c12c | 뉴시스 — "네카오·오픈AI 주목" | 산업 맥락 (인재 경쟁, 오픈클로 영입) |

---

## 3. 자료가 다루는 핵심 개념 (사용자 참조용)

### 3.1 전현준(HyunjunJeon) 공개 포지션

- **FastCampus 강사**: "전현준의 하네스 엔지니어링 — Claude code · Codex 완벽 가이드" (유료 강의 본체는 수집·인용 범위 밖)
- **GitHub**: https://github.com/HyunjunJeon — 2026년 4월 기준 활발한 업데이트
- **활동 영역**: Multi-Agent, Context Engineering, Claude Code·Codex CLI 동시 지원

### 3.2 전현준 공개 레포 지도

| 레포 | 최근 업데이트 | 핵심 |
|------|---------------|------|
| `fastcampus-harness-engineering-course` | 2026-04-22 | 강의 실습 레포. part0~partN 구조 (TREE만 수집, 저작권 범위 고려) |
| `claude-code-guide` | 2026-04-22 | 한국어 12모듈 Claude Code 공개 가이드북 |
| `Deepagent-research-context-engineering` | 2026-04-21 ⭐48 | DeepAgent 기반 Research Multi-Agent + Context Engineering 구현 |
| `andrej-karpathy-skills` | 2026-04-19 | Karpathy 스타일 Skills 구현 |
| `claw-code` | 2026-04-19 | 별도 Claude 기반 툴 |
| `open-langgraph-platform` | 2026-04-16 ⭐19 | Self-hosted LangGraph Platform (Agent Protocol) |
| `oh-my-claudecode` | — | Multi-agent orchestration (c11c에서 분석) |
| `oh-my-codex` | 2026-02-21 | Codex CLI용 대응판 |
| `FastCampus_MCP_A2A_Basic` | 2026-03-03 ⭐10 | 이전 강의 MCP/A2A 자료 |
| `vibecoding-lg-mcp-a2a` | 2026-01-24 ⭐22 | 바이브코딩 컨퍼런스 라이브 코딩 |

### 3.3 oh-my-claudecode 주요 관찰점 (c11c)

- **npm 패키지명**: `oh-my-claude-sisyphus` (repo/플러그인은 `oh-my-claudecode`)
- **설치**: `/plugin marketplace add` → `/plugin install` → `/omc-setup`
- **Team mode가 canonical**: `team-plan → team-prd → team-exec → team-verify → team-fix`
- **5개 orchestration mode**: Team / Autopilot / Ultrawork / **Ralph** / Pipeline
- **자연어 엔트리**: "autopilot: build a REST API for managing tasks"
- → Part 3 Ralph가 한국 커뮤니티 실무 스택에 정식 채용된 증거

### 3.4 랄프톤(Ralphthon) 이벤트 팩트시트

| 항목 | 1회차 | 2회차 |
|------|-------|-------|
| 일자 | 2026-02-28 | 2026-03-29 |
| 장소 | 서울 | 서울 + 샌프란시스코 동시 |
| 주최 | 팀어텐션 (정구봉 대표) | 팀어텐션 |
| 후원 | (초기) | 네이버 D2SF, 카카오벤처스, 오픈AI, 한강파트너스, 베이스벤처스 |
| 참가 | 본선 9팀 | — |
| 산출 | 50만+ 라인 코드 | — |

### 3.5 랄프톤 포맷의 특징

- **"인간은 설계만, AI가 코딩"** — 참가자는 아이디어·설계도만 제시
- **'랄프(Ralph)' 정의**: AI 에이전트가 코드 작성·테스트·오류수정·배포 전 과정을 반복 수행하는 자율 개발 방식
- **밤새 코딩 메타포**: "인간은 자고 AI가 밤새 코딩"
- **빨간 가재 집게 모자** — 오픈클로(OpenClaw)를 상징하는 서브컬처 요소

### 3.6 랄프톤이 드러내는 산업 맥락 (c12c 뉴시스)

- **빅테크 인재·커뮤니티 선점 경쟁**: 에이전트 중심 개발로 전환되면서 "누가 먼저 개발 문화와 빌더 커뮤니티 확보하는가"가 핵심
- **오픈AI 사례**: 오픈클로 개발자 **피터 슈타인베르거** 영입
- **메타 사례**: AI 에이전트 소셜 플랫폼 '몰트북' 공동창업자 영입 (초지능연구소 MSL)
- **한국 → 미국 역수출**: K-스타트업이 해커톤 포맷을 미국으로 확장

### 3.7 한국 맥락의 특이점

- **커뮤니티 → 대기업 후원 축적**: 팀어텐션 주도, 네이버·카카오·오픈AI 연쇄 후원
- **Claude·Codex 동시 스택**: 전현준 레포도 oh-my-claudecode와 oh-my-codex를 병행
- **한국어 학습 자료 자체가 하나의 산업**: FastCampus, 패스트캠퍼스, 짐코딩, aivibecoding.kr, 유데미 등 다수 강의 공존
- **Ralph 기법이 기법 그 이상으로 문화 코드화** — "랄프톤"이라는 이벤트 명명 자체가 기법 단계 상승의 증거

### 3.8 이 Part가 Part 1~4와 어떻게 연결되는가

- Part 1 (정의·원칙): 한국 커뮤니티도 동일 정의 채택 (`agent = model + harness`) — 전현준 자료에서 교차 검증
- Part 2 (구성 요소): oh-my-claudecode가 Claude Code 부품을 실제로 어떻게 조립했는지 보여주는 실증
- Part 3 (Ralph): 한국에서 Ralph가 기법·제품·이벤트 세 층위로 구현됨
- Part 4 (구현 사례): Ouroboros/insane-search와 같은 결을 가진 한국 오픈소스 존재 여부는 추가 탐색 대상

---

## 4. 내가 이미 아는 것

- [ ] (비워둠)

## 5. 내가 모르는 것

- [ ] (비워둠)

## 6. 질문 · 검증하고 싶은 것

- (비워둠)

---

## 7. 검증·추가 탐색 대상 (§6과 별개)

수집 시점에 명확히 답 못 한 것들 — Part 5 진행하며 필요하면 재탐색:

- 랄프톤 각 참가팀 산출물 레포 공개 여부 (기사에서 명시되지 않음)
- 전현준 외 다른 강사의 하네스 교육 과정 비교 (짐코딩·aivibecoding·ai-campus 등)
- 영어권 기법 수입 vs 한국 자체 기여 분리 (예: oh-my-claudecode의 Team mode는 독자 설계인가 포트인가)
- revfactory/harness 레포 — "Claude Code 소스 유출로 하룻밤 만에 탄생한 오픈소스 하니스 엔진" (별도 한국 개발자)

## 8. 실습 하네스 후보 (Clarify 후 결정)

§4–§6 작성 후, 본인 작업에 한국어 자료·도구(예: oh-my-claudecode, claude-code-guide)를 접목한 하네스 1건 설계 → `/harnesses/project-5/`.

---

## 부록: 읽기 순서 (제안)

1. **c12c 뉴시스 (23KB)** — 랄프톤 전체 맥락 가장 명료
2. **c12a·c12b 서울경제** — 1·2회차 이벤트 팩트 크로스체크
3. **c11b claude-code-guide README** — 전현준의 12모듈 가이드북 입구
4. **c11c oh-my-claudecode README** — Ralph 포함 orchestration 실제 구현
5. **c11 프로필 + c11a TREE** — 공개 레포 전체 지도 확인
