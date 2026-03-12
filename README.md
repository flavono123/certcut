# certcut

Shortcut to CNCF certification. AI-generated minimum questions to target your weak spots and pass.

## What

Claude Code skills that drill you on CNCF exam topics with the minimum number of questions needed to reach passing readiness. Designed for experienced practitioners who don't need to grind 60 practice questions — just fill the gaps.

**Supported exams (11):** KCA, KCNA, PCA, CCA, ICA, OTCA, KCSA, CBA, CGOA, CAPA, CNPA

## How it works

```
install.sh
    │
    ▼
/certcut-init ── admission (12-15 questions) → ALL exam passability → primary 설정
    │
    ▼
/certcut ◄──── schedule (daily) or manual
    │  domain-hints 기반 약점 드릴 4-8문제 (English, exam-realistic)
    │  status.json 갱신 (compacted, no raw history)
    ▼
/certcut-status  진척 확인 + weaknesses (프롬프트 활용 가능)
```

### 1분 시작 가이드

1. `bash ~/P/certcut/install.sh`
2. `/certcut-init` → 목표 설정, admission 평가, 11개 시험 passability 확인, 스케줄 설정
3. 끝. 스케줄이 매일 `/certcut` 호출. 앉아서 문제 풀면 됨.

## Core features

### Exam-realistic questions

모든 문제는 영어로 출제 (실제 시험과 동일). MCQ 4지선다 + fill-in-the-blank 타이핑. 가이드와 피드백은 설정 언어로 제공.

문제 품질은 `domain-hints.json`으로 보장:
- **Misconceptions**: 흔한 오해를 오답 선지에 반영
- **Distractor patterns**: 그럴듯한 오답 패턴
- **Scenario templates**: 도메인별 시나리오 뼈대
- **Key terms**: fill-blank 대상 핵심 용어

### Cross-exam passability

Admission에서 11개 전체 시험의 합격 가능성을 추정. 목표 시험 외에도 가까운 시험을 발견할 수 있음.

```
★ KCSA   84%  ✅ PASS     Ready!
  CGOA   78%  🔶 LIKELY   ~2 sessions   ← 목표에 없지만 가까움
★ ICA    49%  ❌ NOT YET  ~4 sessions
```

`domain-overlaps.json`으로 시험 간 겹치는 토픽을 활용해 한 문제로 여러 시험의 도메인을 동시 업데이트.

### Weaknesses as prompt

약점 섹션은 다른 세션에서 학습 프롬프트로 바로 사용할 수 있도록 설계:

```
Weaknesses:
  • Traffic Management (40%): VirtualService route weight로 트래픽 분할 — DestinationRule과 혼동 주의
  • Resilience (20%): 미평가 — circuit breaker, fault injection 학습 필요
```

### Reference links

모든 피드백에 공식 문서 링크. 틀린 문제는 2개 링크 (개념 + 심화)로 자기주도 학습.

### Schedule

매일 자동 드릴. 사용자는 시작을 고민할 필요 없음.

```bash
claude schedule daily 9am -- "/certcut"
```

## Install

```bash
git clone https://github.com/flavono123/certcut.git ~/P/certcut
bash ~/P/certcut/install.sh
```

## Usage

### Initialize

```
/certcut-init
```

목표 시험 또는 관심 분야 선택 → 레벨 설정 → admission 평가 → 전체 시험 passability → 스케줄 설정.

### Drill session

```
/certcut          # active cert 드릴
/certcut ICA      # 특정 시험 드릴
```

One session = opening verdict → weak domain drill (4-8 questions) → status update → closing verdict.

### Check status

```
/certcut-status          # active cert + target exams overview
/certcut-status ICA      # specific cert detail + weaknesses
```

## Readiness model

Weighted domain accuracy:

```
weighted_readiness = Σ(domain_mastery × domain_weight)
```

- **PASS**: readiness ≥ 80% AND all assessed domains ≥ 50%
- **LIKELY**: readiness ≥ 70%
- **NOT YET**: readiness < 70%

## Question formats

| Format | Style | Interaction |
|--------|-------|-------------|
| **MCQ** (4-choice) | scenario, config, terminology | `AskUserQuestion` 4 options |
| **Fill-blank** | keyword recall, CLI commands | 타이핑 only (chat 입력) |

Format mix adjusts based on domain mastery and user level (`difficulty-calibration.json`). Questions always in English.

## Data

### User data

Single status file: `~/.claude/certcut/status.json`

No per-cert directories. No raw question history — compacted aggregates only.

### Skill data

Installed to `~/.claude/skills/certcut/data/`:

| File | Purpose |
|------|---------|
| `exam-metadata.json` | 11개 시험 도메인, weight, subtopics, 공식 문서 URL |
| `style-reference.json` | 3가지 문제 스타일 패턴 |
| `domain-hints.json` | 도메인별 misconceptions, distractor patterns, scenario templates, key terms |
| `domain-overlaps.json` | Cross-exam 토픽 클러스터 매핑 |
| `difficulty-calibration.json` | Mastery/level별 문제 포맷 비율 |

## Development

### QA agents

Skills 품질 검증/개선을 위한 에이전트 루프. **사용자에게 설치되지 않는 개발자 전용 도구** (`install.sh`는 `skills/certcut*`만 복사하므로 `qa/`는 자동 제외).

```
출제자 → 검수자 → 참조 수집가 → 준비생 시뮬레이션 → feedback → domain-hints 개선 → 반복
```

4개 에이전트는 각각 자기 역할에만 집중하며 다른 에이전트의 존재를 모름.

```
qa/
  skills/                               — QA agent skills (사용자 미설치)
    certcut-qa-generate/SKILL.md        — seed example 문제 생성
    certcut-qa-review/SKILL.md          — 기술 정확성/모호성 검수
    certcut-qa-annotate/SKILL.md        — 공식 문서 참조 URL 첨부
    certcut-qa-simulate/SKILL.md        — 페르소나 기반 시뮬레이션
  seed-examples/{EXAM}.json             — 132문제 (11시험 × 12), all pass
  feedback/                             — 20개 시뮬레이션/검수 리포트
  personas.json                         — 5개 테스트 페르소나
```

### Acceptance criteria

All criteria met as of 2026-03-12:

| AC | Criterion | Result | Status |
|----|-----------|--------|--------|
| AC1 | NOT_YET readiness +15pp | +54.2pp (4 sessions) | PASS |
| AC2 | Ambiguous questions < 10% | 0-6.25% | PASS |
| AC3 | Misconception match >= 80% | 100% | PASS |
| AC4 | Cross-exam updates >= 1.5 | 3-5 per session | PASS |

## Uninstall

```bash
bash ~/P/certcut/uninstall.sh
```

## License

MIT
