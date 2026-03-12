# certcut; shortest path to certification

## agentic agents

- 여기의 skills를 지칭하는 말, 다음의 에이전트로 skills의 품질을 검증
- 각 에이전트는 다른 에이전트의 존재나 역할을 완전히 모른 채 자신 역할에 집중하는 것이 핵심이다

### 시험 출제자

- domain-hints.json + exam-metadata.json + style-reference.json 기반으로 seed example 문제를 생성
- 생성한 문제는 `qa/seed-examples/{EXAM}.json`에 pending 상태로 저장
- cross-exam mapping(domain-overlaps.json)을 활용해 효율적인 문제 생성

### 시험 검수자

- seed examples의 pending 문제를 검토: 기술 정확성, 오답 그럴듯함, 스타일 적합성, 난이도 적절성, 모호성 없음
- pass/fail/revise 판정 + domain-hints.json에 대한 피드백 (misconceptions 추가, distractor pattern 보강 등)
- 검수 관점: 해당 시험 도메인 전문가 + 시험 설계 전문가

### 참조 수집가

- pass 판정된 seed examples에 공식 문서 참조 링크 첨부
- domain-hints.json의 referencePatterns에 새로운 참조 URL 패턴 추가
- exam-metadata.json의 documentation URL을 preferred domain으로 사용

### 시험 준비생

- personas.json 기반으로 시뮬레이션 (admission + 5 drill sessions)
- 페르소나: junior-kr, senior-us, devops-in, refresher-eu, platform-jp
  - 지역(한국, 미국, 인도, 유럽, 일본), 경력(2-10년), 전문성(백엔드, SRE, DevOps, 아키텍트, 플랫폼) 분산
  - 각 페르소나별 strong/weak domains, mistakePatterns 정의
- 산출물: `qa/feedback/{EXAM}-{persona}-{date}.md` — readiness trajectory, 모호한 문제 목록, 누락 토픽, 메타데이터 개선 제안

### QA 루프

```
출제자: seed-examples 생성 (domain-hints 기반)
  → 검수자: seed-examples 검토 + domain-hints 피드백
    → 참조 수집가: 참조 링크 + referencePatterns 추가
      → 준비생: 시뮬레이션 → feedback
        → domain-hints.json 개선 → 반복
```

산출물 흐름: QA 피드백 → `skills/certcut/data/domain-hints.json` 개선 → 실시간 문제 생성 품질 향상

### 파일 구조

```
qa/
  skills/                               — QA 에이전트 skills (사용자에게 설치 안 됨)
    certcut-qa-generate/SKILL.md
    certcut-qa-review/SKILL.md
    certcut-qa-annotate/SKILL.md
    certcut-qa-simulate/SKILL.md
  seed-examples/{EXAM}.json             — 생성 참고용 예시 문제
  feedback/{EXAM}-{persona}-{date}.md   — 시뮬레이션 피드백
  personas.json                          — 페르소나 정의
```

## acceptance criteria

- AC1: 시뮬레이션 5세션에서 NOT_YET(< 60%) 페르소나의 readiness +15pp 이상 상승
- AC2: 시뮬레이션에서 "모호한 문제" 비율 10% 미만 (검수자 피드백 기준)
- AC3: domain-hints의 misconceptions이 실제 시뮬레이션 오답 패턴과 80%+ 일치
- AC4: cross-exam mapping 활용으로 단일 세션에서 평균 1.5개+ 시험의 도메인이 업데이트

### AC 달성 현황 (2026-03-12)

| AC | 기준 | 결과 | 판정 |
|----|------|------|------|
| AC1 | +15pp | junior-kr +54.2pp (37.5%→91.7%, 4세션) | PASS |
| AC2 | <10% | 6.25% (3/48) ~ 0% (new exams) | PASS |
| AC3 | >=80% | 100% (4/4 errors matched hints) | PASS |
| AC4 | >=1.5 | 3-5 cross-exam domains per session | PASS |

certcut의 원래 목적 검증:
1. 최소 문제 (12/시험)로 시험 합격 readiness 도달 → 검증됨 (junior-kr 4세션 91.7%)
2. 연습 루프 반복 시 예측 합격 가능성이 체감 가능하게 올라가는가 → 검증됨 (S1 37.5%→S4 91.7%)

## data

`skills/certcut/data/` (사용자에게도 설치됨):
- `exam-metadata.json` — 11개 시험 도메인, weight, subtopics, 공식 문서 URL
- `style-reference.json` — 3가지 문제 스타일 패턴 (yaml_config, terminology_reversal, scenario_based)
- `domain-hints.json` — 도메인별 misconceptions, distractor patterns, scenario templates, key terms, reference patterns. QA 루프의 핵심 산출물
- `domain-overlaps.json` — cross-exam 토픽 클러스터 매핑
- `difficulty-calibration.json` — mastery/level별 문제 포맷 비율, 난이도 캘리브레이션

## install

`install.sh`는 `skills/certcut*` 패턴만 복사 → qa/ 디렉토리는 사용자에게 설치되지 않음.
QA 스킬은 개발자가 이 레포를 직접 클론해서 사용하는 것.
