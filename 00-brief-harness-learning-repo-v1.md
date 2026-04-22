# 브리프 — 하네스 엔지니어링 실습 학습 저장소 구축

**영역**: 개인
**작성일**: 2026-04-23
**버전**: v1

---

## 1. 과제 정의

- **과제명**: 하네스 엔지니어링 실습 학습 저장소 구축
- **Input**: insane-search로 수집한 공개 자료(강사 블로그·GitHub·트윗·유튜브·컨퍼런스) + 본인 실습 기록
- **Output**: GitHub 리포 1개 — (a) Part별 요약 노트, (b) 직접 만든 하네스 파일들, (c) 재사용 템플릿 모음
- **Done 기준**: 새 사이드 프로젝트를 하네스 방식(Clarify→Context→Plan→Generate→Evaluate)으로 타인 도움 없이 시작·완주할 수 있다

## 2. 5단계 매뉴얼

### Clarify
- 각 Part별로 "이 주제에서 내가 이미 아는 것 / 모르는 것"을 먼저 나열
- 공개 자료 부족한 Part는 빈칸 그대로 두고 진행 (추측 금지)

### Context Gather
- 1차: insane-search로 공개 소스 수집 (전현준·랄프톤 GitHub, 트윗, 유튜브, 블로그, HN/Reddit 논의)
- 2차: 공개 Ouroboros 레포, Claude Code 공식 문서, ETH Zurich 하네스 문서
- 유료 결제 영역·로그인 벽은 수집 대상 아님

### Plan
- 리포 구조: `/notes/part-N`, `/harnesses/project-N`, `/templates`, `/sources.md`
- Part 단위 진행, Part마다 "노트 → 실습 하네스 1개 → 템플릿 추출" 3세트 완성 후 다음으로

### Generate
- Claude Code에 이 브리프 + Part별 `part-N.md` 페이지 물려서 진행
- 실습 하네스는 본인이 실제 하고 있는 작업에 적용

### Evaluate
- Part 종료 시 자가 체크: "이 Part의 하네스 없이 같은 작업 해봤을 때 품질·시간 차이가 보이는가"
- 전체 종료 시: 무관한 신규 과제 1개를 하네스로 시작 → 완주 여부가 최종 검증

## 3. 제약사항

- **저작권**: 개인 학습 용도로만. 수집 자료·노트 리포는 **비공개(private)** 로 유지, 외부 배포·게시 금지
- **insane-search 범위**: 공개 API·오픈 리더 대상만. 유료 결제·로그인 영역 접근 금지 (레포 설계 철학)
- **출처 기록**: 모든 수집 자료는 `sources.md`에 URL·수집일 기록 (나중에 인용 여부 판단용)
- **금지**: 강의 커리큘럼·챕터 제목을 그대로 복제한 폴더 구조

## 4. 포인터

- 하네스 5단계: `00-harness-5steps.md`
- 브리프 템플릿: `00-brief-template.md`
- insane-search 레포: github.com/fivetaku/insane-search
