# CGOA Seed Examples Review - 2026-03-12

## Summary

- **Total questions**: 8
- **PASS**: 6 (CGOA-001, CGOA-002, CGOA-003, CGOA-006, CGOA-007, CGOA-008)
- **REVISE**: 2 (CGOA-004, CGOA-005)
- **FAIL**: 0
- **Overall quality**: Good. Core GitOps principles are well-represented with accurate terminology and well-crafted distractors. Two questions need minor revisions for metadata alignment and ambiguity.

---

## Per-Question Review

### CGOA-001 | PASS
| Criterion | Score |
|-----------|-------|
| Technical accuracy | 4/5 |
| Distractor plausibility | 5/5 |
| Style conformance | 4/5 |
| Difficulty appropriateness | 5/5 |
| Ambiguity check | 5/5 |

**Issues**: Option B states "in-cluster agent" but OpenGitOps Principle 3 says "software agents" which can also be external reconcilers. Minor imprecision that does not affect the answer's correctness.

**Suggested fix**: Change "an in-cluster agent that pulls" to "a software agent that automatically pulls" in option B for spec-precise wording.

---

### CGOA-002 | PASS
| Criterion | Score |
|-----------|-------|
| Technical accuracy | 5/5 |
| Distractor plausibility | 5/5 |
| Style conformance | 5/5 |
| Difficulty appropriateness | 5/5 |
| Ambiguity check | 5/5 |

**Issues**: `misconceptionTargeted` was "push-based deployment도 GitOps" which does not align with the question's focus on continuous reconciliation and drift correction. Updated to "drift 발생 시 Git을 업데이트해야 한다".

**Suggested fix**: Already applied in the JSON.

---

### CGOA-003 | PASS
| Criterion | Score |
|-----------|-------|
| Technical accuracy | 5/5 |
| Distractor plausibility | N/A (fill_blank) |
| Style conformance | 4/5 |
| Difficulty appropriateness | 5/5 |
| Ambiguity check | 5/5 |

**Issues**: None. Context clues (listing the other 3 principles + "what vs how" hint) make the answer unambiguous.

---

### CGOA-004 | REVISE
| Criterion | Score |
|-----------|-------|
| Technical accuracy | 5/5 |
| Distractor plausibility | 4/5 |
| Style conformance | 4/5 |
| Difficulty appropriateness | 3/5 |
| Ambiguity check | 5/5 |

**Issues**:
1. `misconceptionTargeted` was "CI와 CD 역할 혼동" -- completely misaligned with a question about drift terminology. Updated to "reconciliation과 drift 개념 혼동".
2. The question is pure definition recall ("which term describes X?"). For a CNCF certification exam, even foundational questions should involve minimal reasoning. This reads more like flashcard material.

**Suggested fix**: Add a 1-2 sentence scenario context. Example: "After a weekend deployment, a team notices their staging cluster running containers with different image tags than what their Git manifests specify. In GitOps, which term describes this condition...?"

---

### CGOA-005 | REVISE
| Criterion | Score |
|-----------|-------|
| Technical accuracy | 5/5 |
| Distractor plausibility | N/A (fill_blank) |
| Style conformance | 4/5 |
| Difficulty appropriateness | 4/5 |
| Ambiguity check | 3/5 |

**Issues**:
1. **Ambiguity risk**: "state store" is the correct OpenGitOps term, but candidates could reasonably write "desired state store" (also used in the spec) or "source of truth" (a closely related concept). Currently only "state store" / "State Store" / "State store" are accepted.
2. The trailing sentence "In practice, this is most commonly implemented using a Git repository" is helpful for ruling out "Git repository" as an answer but makes the question slightly leading.

**Suggested fix**:
- Add "desired state store" to `acceptableAnswers`
- Move the "In practice..." sentence to the explanation
- Rephrase ending: "...is called the __________."

---

### CGOA-006 | PASS
| Criterion | Score |
|-----------|-------|
| Technical accuracy | 5/5 |
| Distractor plausibility | 5/5 |
| Style conformance | 5/5 |
| Difficulty appropriateness | 5/5 |
| Ambiguity check | 5/5 |

**Issues**: None. Exemplary question. The inline descriptions in each option (e.g., "two identical environments with instant traffic switch") help distinguish strategies without making the answer obvious.

---

### CGOA-007 | PASS
| Criterion | Score |
|-----------|-------|
| Technical accuracy | 5/5 |
| Distractor plausibility | N/A (fill_blank) |
| Style conformance | 5/5 |
| Difficulty appropriateness | 4/5 |
| Ambiguity check | 5/5 |

**Issues**: None. The contrast with "event-driven" in the same sentence locks in "pull" as the only answer. `acceptableAnswers` properly includes "pull-based".

---

### CGOA-008 | PASS
| Criterion | Score |
|-----------|-------|
| Technical accuracy | 5/5 |
| Distractor plausibility | 5/5 |
| Style conformance | 5/5 |
| Difficulty appropriateness | 5/5 |
| Ambiguity check | 5/5 |

**Issues**: None. Strong scenario-based question. Each option represents a distinct (and commonly held) mental model of CI/CD integration, making all distractors highly plausible.

---

## Domain Coverage Analysis

| Domain | Weight | Questions | Count | Assessment |
|--------|--------|-----------|-------|------------|
| GitOps Terminology | 20% | CGOA-004, CGOA-005 | 2 | Adequate |
| GitOps Principles | 30% | CGOA-001, CGOA-002, CGOA-003 | 3 | Good |
| GitOps Patterns | 20% | CGOA-006, CGOA-007 | 2 | Adequate |
| Related Practices | 16% | CGOA-008 | 1 | Light |
| **Tooling** | **14%** | **None** | **0** | **Missing** |

### Coverage Gaps
- **Tooling domain (14% weight)**: Zero questions. Need questions on reconciliation engines (ArgoCD, Flux), manifest formats (Helm, Kustomize), state store systems, notification/observability integration.
- **Related Practices**: Only 1 question for 16% weight. Missing: IaC, Configuration as Code, DevOps/DevSecOps relationship.
- **GitOps Terminology subtopics missing**: Rollback, Feedback loop, Continuous reconciliation (as a term), GitOps managed software system.

## Difficulty Distribution

| Difficulty | Count | Percentage |
|------------|-------|------------|
| Foundational | 4 | 50% |
| Intermediate | 4 | 50% |
| **Advanced** | **0** | **0%** |

Advanced difficulty questions are entirely absent. The exam needs edge-case scenarios, multi-constraint problems, and architecture trade-off questions.

## Style Distribution

| Style | Count | Percentage |
|-------|-------|------------|
| terminology_reversal_style | 5 | 62.5% |
| scenario_based_style | 3 | 37.5% |
| **yaml_config_style** | **0** | **0%** |

No yaml_config_style questions. For CGOA, this could manifest as ArgoCD Application YAML, Flux GitRepository/Kustomization specs, or HelmRelease configurations.

## OpenGitOps 4 Principles Alignment

| Principle | Directly Tested | Questions |
|-----------|-----------------|-----------|
| Declarative | Yes | CGOA-003 |
| Versioned and Immutable | Mentioned but not directly tested | -- |
| Pulled Automatically | Yes | CGOA-001, CGOA-007 |
| Continuously Reconciled | Yes | CGOA-002 |

**Gap**: "Versioned and Immutable" principle has no dedicated question. Need a question testing why immutability matters (e.g., audit trail, rollback capability, preventing in-place edits).

## Push vs Pull Distinction

The push vs pull distinction is handled well:
- CGOA-001 clearly differentiates push-based CI/CD from pull-based GitOps
- CGOA-007 tests the pull model terminology directly
- CGOA-008 reinforces the separation of CI (which may push to Git) from CD (agent pulls)
- No questions muddy the distinction

## domain-hints.json Feedback for CGOA

### GitOps Principles
**Add misconceptions:**
- `{ "wrong": "GitOps agent가 반드시 cluster 내부에서 실행", "correct": "software agent는 in-cluster 또는 external reconciler 모두 가능", "severity": "medium" }`
- `{ "wrong": "versioned/immutable 원칙은 Git 사용만으로 충족", "correct": "모든 변경이 새 commit으로 기록되어야 하며 기존 commit 수정 불가 (force push 금지 등)", "severity": "medium" }`

**Add distractorPatterns:**
- "reconciliation과 deployment를 동의어로 사용"
- "4원칙 중 일부만 충족해도 GitOps라고 주장"

### GitOps Patterns
**Add misconceptions:**
- `{ "wrong": "progressive delivery가 GitOps에 기본 포함", "correct": "기본 reconciler(ArgoCD/Flux)는 sync만, progressive delivery는 Argo Rollouts/Flagger 등 추가 도구 필요", "severity": "medium" }`

### GitOps Terminology
**Add misconceptions:**
- `{ "wrong": "reconciliation과 drift를 같은 개념으로 혼동", "correct": "drift는 상태 불일치 조건, reconciliation은 불일치를 해소하는 프로세스", "severity": "high" }`
- `{ "wrong": "state store와 source of truth를 다른 것으로 분리", "correct": "state store가 곧 single source of truth — 동일 개념의 다른 표현", "severity": "medium" }`

### Related Practices
**Add to scenarioTemplates:**
- "IaC (Terraform/Pulumi)와 GitOps 경계: 인프라 프로비저닝 vs 앱 배포"
- "DevSecOps에서 GitOps 역할: policy-as-code + Git audit trail"

### Tooling (NEW - currently empty in domain-hints.json)
**Recommend adding Tooling section to CGOA hints:**
```json
"GitOps Tooling": {
  "misconceptions": [
    { "wrong": "ArgoCD와 Flux가 동일한 아키텍처", "correct": "ArgoCD는 Application CRD 중심 + UI, Flux는 GitRepository/Kustomization CRD 기반 + composable toolkit", "severity": "medium" },
    { "wrong": "Helm chart는 declarative이므로 GitOps에 완벽 호환", "correct": "Helm의 template 렌더링은 declarative하지만 helm install/upgrade 명령은 imperative — GitOps에서는 rendered manifests를 Git에 저장하거나 agent가 렌더링", "severity": "medium" }
  ],
  "distractorPatterns": [
    "ArgoCD 전용 기능을 Flux 답으로 제시",
    "Kustomize overlay 문법 오류",
    "notification controller와 image automation 혼동"
  ],
  "scenarioTemplates": [
    "multi-tenant ArgoCD: AppProject + RBAC",
    "Flux bootstrap: GitRepository + Kustomization 설정",
    "Helm vs Kustomize 선택: manifest 관리 전략"
  ],
  "keyTerms": ["ArgoCD", "Flux", "Helm", "Kustomize", "Application", "GitRepository", "Kustomization", "HelmRelease", "image automation"],
  "referencePatterns": ["https://argo-cd.readthedocs.io/en/stable/", "https://fluxcd.io/docs/"]
}
```

## Recommended Next Actions

1. **REVISE CGOA-004**: Add scenario context and fix misconceptionTargeted (already done in JSON)
2. **REVISE CGOA-005**: Expand acceptableAnswers and remove leading hint sentence
3. **Generate Tooling domain questions**: At least 2-3 questions covering ArgoCD/Flux basics, manifest formats
4. **Generate 1+ advanced difficulty questions**: Multi-constraint scenarios, architecture trade-offs
5. **Generate 1+ yaml_config_style questions**: ArgoCD Application spec, Flux Kustomization spec
6. **Add a "Versioned and Immutable" principle question**: Test why immutability and audit trail matter
7. **Add CGOA Tooling section to domain-hints.json**: Use the template above
