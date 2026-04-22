# sources.md — 수집 대상 소스 목록

**상태**: v3 (A·B 트랙 수집 완료, C 트랙 탐색 진행)
**수집 방식**: insane-search 스킬 경유 — Jina Reader(웹) + GitHub API(레포) + tarball(디렉터리)
**제약**: 공개 자료만, 유료/로그인 영역 제외
**수집 저장 위치**: `/sources/raw/{a-main|b-ralph|c-korea}/`

---

## 수집 원칙

- URL + 왜 수집하는지(한 줄) + 수집일 + 상태(대기/완료/제외)
- 수집 후 해당 자료가 어느 Part에 매핑될지 임시 태깅
- 유료·로그인 벽 확인 시 즉시 "제외" 처리, 이유 기록

---

## A. 메인 트랙 — 하네스 엔지니어링 코어

### 공식 문서 · 레퍼런스

1. **Claude Code 공식 문서** — https://docs.claude.com/en/docs/claude-code/overview
   → 하네스 구성 요소(슬래시 커맨드, 훅, MCP, 서브에이전트)의 공식 사양. 모든 Part의 베이스라인.
   → ✅ 수집: 2026-04-23, `sources/raw/a-main/a01-claude-code-overview.md` (19KB)

2. **Anthropic Engineering — "Building effective agents"** — https://www.anthropic.com/engineering/building-effective-agents
   → 하네스/에이전트 설계 원칙의 공식 레퍼런스. Clarify·Plan 단계 설계 근거.
   → ✅ 수집: 2026-04-23, `sources/raw/a-main/a02-anthropic-building-effective-agents.md` (21KB)

3. **Claude Agent SDK 문서** — https://docs.claude.com/en/api/agent-sdk/overview
   → 커스텀 하네스 제작 시 SDK 수준 제어 지점 파악용. Ouroboros(#4)의 기반.
   → ✅ 수집: 2026-04-23, `sources/raw/a-main/a03-agent-sdk-overview.md` (23KB)

### 실습 레퍼런스 레포

4. **Ouroboros (Q00)** — https://github.com/Q00/ouroboros
   → 하네스 엔지니어링 Python 구현체, 6 Phase + Claude Agent SDK 통합. 메인 트랙의 코드 레퍼런스.
   → ✅ 수집(README만): 2026-04-23, `sources/raw/a-main/a04-ouroboros-README.md` (21KB)
   → ⚠️ 추가 권장: 코드 본체는 Part 진행 시 필요 영역만 선택 수집

5. **insane-search (fivetaku)** — https://github.com/fivetaku/insane-search
   → 본 프로젝트 수집 도구 자체. 하네스 설계 철학 예시(차단 우회 자동화)로도 학습 대상.
   → ✅ 수집(README만): 2026-04-23, `sources/raw/a-main/a05-insane-search-README.md` (10KB)

### ETH Zurich 60줄 원칙 계열

6. **HumanLayer — "Skill issue: harness engineering for coding agents"** — https://humanlayer.dev/blog/skill-issue-harness-engineering-for-coding-agents
   → 60줄 원칙 계열 실무 정리. Plan·Generate 단계 설계 근거.
   → ✅ 수집: 2026-04-23, `sources/raw/a-main/a06-humanlayer-skill-issue.md` (32KB)

7. **OpenAI — "Harness engineering" (2026.02.11, Ryan Lopopolo)** — https://openai.com/index/harness-engineering/
   → 공식 블로그 관점의 하네스 정의. 용어·개념 정렬용.
   → ✅ 수집: 2026-04-23, `sources/raw/a-main/a07-openai-harness-engineering.md` (29KB)

---

## B. 보너스 공개 트랙 — Ralph Wiggum Technique

8. **Geoff Huntley — "Ralph"** — https://ghuntley.com/ralph/
   → Ralph Wiggum 기법 원작자 글. 단일 프롬프트 루프 기반 접근의 원전.
   → ✅ 수집: 2026-04-23, `sources/raw/b-ralph/b08-ghuntley-ralph.md` (43KB)

9. **Claude Code 플러그인 — ralph-wiggum** — https://github.com/anthropics/claude-code/plugins/ralph-wiggum
   → 원작자 기법의 Anthropic 공식 플러그인 구현.
   → ✅ 수집(플러그인 전체): 2026-04-23, `sources/raw/b-ralph/b09-ralph-wiggum-plugin/`
   → 포함: README.md, .claude-plugin/plugin.json, commands/*.md (3개), hooks/*.{json,sh}, scripts/setup-ralph-loop.sh

10. **HumanLayer — "A brief history of Ralph"** — https://humanlayer.dev/blog/brief-history-of-ralph
    → 기법의 맥락·변천사 정리. 실습 하네스 설계 시 선택 근거 자료.
    → ✅ 수집: 2026-04-23, `sources/raw/b-ralph/b10-humanlayer-history-ralph.md` (14KB)

---

## C. 한국 커뮤니티 트랙 — URL 특정 완료

11. **전현준 (Hyunjun Jeon) — FastCampus 강의 + 공개 레포** — https://github.com/HyunjunJeon
    → FastCampus "전현준의 하네스 엔지니어링: Claude code · Codex 완벽 가이드" 강사. 유료 강의 본체는 범위 밖, 공개 GitHub 자료만 수집.
    → ✅ 수집 (공개 자료만):
      - GitHub 프로필: `c-korea/c11-hyunjunjeon-github-profile.md` (30KB)
      - `fastcampus-harness-engineering-course` README: `c11a-...-README.md` (placeholder 57B) + 공개 트리 구조: `c11a-...-TREE.md` (1.3KB)
      - `claude-code-guide` README: `c11b-...-README.md` (2.6KB) — Claude Code 한국어 12모듈 가이드북
      - `oh-my-claudecode` README: `c11c-...-README.md` (10KB) — Teams-first Multi-agent orchestration
    → ⚠️ FastCampus 강의 본체: https://fastcampus.co.kr/data_online_harness (유료, 수집 제외)

12. **랄프톤 (Ralphthon) — 팀어텐션 주최 한국 최초 AI 에이전트 해커톤** — 다중 기사
    → 주최: 팀어텐션(정구봉 대표), 2026-02-28 서울 1회차 / 2026-03-29 서울+샌프란시스코 2회차. 후원: 네이버 D2SF, 카카오벤처스, 오픈AI.
    → '랄프' = AI가 코드 작성·테스트·오류수정·배포를 반복 수행하는 자율 개발 방식. 인간은 설계·감독만.
    → ✅ 수집:
      - 서울경제 "랄프톤 한국 상륙": https://www.sedaily.com/article/20015256 → `c12a-...-kr-arrival.md` (43KB)
      - 서울경제 "미국 확대·후원사 증가": https://www.sedaily.com/article/20023526 → `c12b-...-us-expansion.md` (41KB)
      - 뉴시스 "네카오·오픈AI 주목": https://www.newsis.com/view/NISX20260325_0003563813 → `c12c-newsis-ralphthon.md` (23KB)
    → ❌ 제외: LinkedIn Brian Jang 후기 (로그인 벽, 브리프 제약 조건)

13. **Mitchell Hashimoto — "My AI Adoption Journey"** — https://mitchellh.com/writing/my-ai-adoption-journey
    → 2026-02-05 게시. 6단계 중 "Engineer the Harness" 섹션 포함. Agent = Model + Harness 정의의 원전.
    → ✅ 수집: 2026-04-23, `c-korea/c13-mitchellh-ai-journey.md` (16KB)
    → 참고: 이 자료는 영어권이지만 원래 C 트랙에 배정되었으므로 위치 유지

---

## 수집 진행 현황

- ✅ **A 트랙** (#1–#7): 7/7 수집 완료 (2026-04-23)
- ✅ **B 트랙** (#8–#10): 3/3 수집 완료 (2026-04-23, 플러그인 하위 8개 파일 포함)
- ✅ **C 트랙** (#11–#13): URL 특정 완료, 공개 범위 내 수집 완료 (LinkedIn 1건 제외)

---

## 다음 단계 제안

1. 수집된 13개 소스(+서브파일) 1차 리뷰 → Clarify 단계로 진입
2. 각 소스의 Part 매핑(예: #1·#3 → Part "Claude Code 기본 구성", #6·#7·#13 → Part "하네스 정의·원칙", #8·#9·#10 → Part "Ralph 루프 패턴", #4 → Part "Python 구현 사례", #12 → Part "한국 커뮤니티 맥락")
3. Ouroboros(#4) 코드 본체와 fastcampus-harness-course(#11a) 세부 파일은 Part 진행 시 필요 영역만 선택 수집
4. FastCampus 유료 강의 내용은 수집·인용 대상 아님 (브리프 제약)
