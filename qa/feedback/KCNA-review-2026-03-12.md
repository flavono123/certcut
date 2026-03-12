# KCNA Seed Examples Review — 2026-03-12

## Summary

- **Total questions reviewed**: 8
- **PASS**: 7 (KCNA-001, KCNA-002, KCNA-003, KCNA-004, KCNA-005, KCNA-006, KCNA-007)
- **REVISE**: 1 (KCNA-008)
- **FAIL**: 0

## Per-Question Review

### KCNA-001 — PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5/5 |
| Distractor plausibility | 5/5 |
| Style conformance | 5/5 |
| Difficulty appropriateness | 5/5 |
| Ambiguity check | 5/5 |

Strong terminology_reversal_style question targeting the Pod = Container misconception. All four options present distinct relationship models, each inverting a different aspect of the real hierarchy. No issues found.

---

### KCNA-002 — PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5/5 |
| Distractor plausibility | 4/5 |
| Style conformance | 5/5 |
| Difficulty appropriateness | 5/5 |
| Ambiguity check | 4/5 |

Realistic scenario. Minor notes:
- Option A (readiness probe) is somewhat weak because the question says "Pods are running and healthy" — attentive readers eliminate it immediately.
- Option A's explanation could be more precise: absence of readiness probes means Pods are always considered ready, so the distractor's premise ("Service cannot find them") is technically backwards.
- Correct answer is unambiguously B regardless.

---

### KCNA-003 — PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5/5 |
| Distractor plausibility | N/A (fill_blank) |
| Style conformance | 4/5 |
| Difficulty appropriateness | 5/5 |
| Ambiguity check | 5/5 |

Only one defensible answer: ReplicaSet. The acceptableAnswers list is comprehensive.

Minor note: The subtopic is "Kubernetes architecture (control plane, nodes)" but the question is about workload management (Deployment/ReplicaSet chain). Consider changing subtopic to "Pods, Deployments, Services" for better categorization.

---

### KCNA-004 — PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5/5 |
| Distractor plausibility | 5/5 |
| Style conformance | 5/5 |
| Difficulty appropriateness | 5/5 |
| Ambiguity check | 5/5 |

Best question in the set. The YAML is syntactically valid. The label mismatch (`app: frontend` vs `app: web-frontend`) is a realistic debugging scenario. Each distractor targets a distinct misconception about Service defaults (port matching, type field, protocol field). All three are clearly wrong but believable to someone without deep knowledge.

---

### KCNA-005 — PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5/5 |
| Distractor plausibility | 4/5 |
| Style conformance | 5/5 |
| Difficulty appropriateness | 5/5 |
| Ambiguity check | 5/5 |

Good yaml_config_style OOMKilled question. The YAML is valid. Option A (CPU confusion) is an excellent distractor. Options C and D are weaker — setting limits to "0" or removing requests are approaches most practitioners would immediately dismiss. Consider strengthening Option D to something like "Add a memory swap configuration to allow the container to use swap space" for better plausibility in future iterations.

---

### KCNA-006 — PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5/5 |
| Distractor plausibility | N/A (fill_blank) |
| Style conformance | 4/5 |
| Difficulty appropriateness | 5/5 |
| Ambiguity check | 5/5 |

Unambiguous fill_blank. "Toleration" is the only defensible answer. The explanation is thorough and correctly clarifies that tolerations permit but do not guarantee scheduling.

Minor note: The style is scenario_based but the scenario is thin (just states a taint exists). Acceptable for foundational difficulty.

---

### KCNA-007 — PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5/5 |
| Distractor plausibility | 5/5 |
| Style conformance | 5/5 |
| Difficulty appropriateness | 5/5 |
| Ambiguity check | 5/5 |

Exemplary terminology_reversal_style. Each option permutes three dimensions (coupling, data ownership, deployment independence). Only option B gets all three right. Option C is an especially good distractor because "loosely coupled + shared database" sounds partially correct.

---

### KCNA-008 — REVISE

| Criterion | Score |
|---|---|
| Technical accuracy | 4/5 |
| Distractor plausibility | 4/5 |
| Style conformance | 5/5 |
| Difficulty appropriateness | 5/5 |
| Ambiguity check | 3/5 |

**Issue**: The correct answer (Option B) claims "GitOps requires an in-cluster agent that pulls desired state." While this aligns with the OpenGitOps specification, Option A ("Git as source of truth + automated apply = GitOps") could be defensibly argued by practitioners who use a broader definition. Without explicitly citing the OpenGitOps specification or CNCF definition, the question is slightly ambiguous.

**Suggested fix**: Applied during this review:
1. Changed Option B to reference the OpenGitOps specification explicitly (now Option C, the new correct answer)
2. Made old Option B a "partially correct but imprecise" distractor (Option B)
3. Updated correct index from 2 to 3
4. Updated all explanations to ground the answer in the authoritative specification

This eliminates the ambiguity by establishing the OpenGitOps specification as the reference frame, which is appropriate since CNCF exams follow CNCF-endorsed standards.

---

## Domain Coverage Assessment

| Domain | Weight | Questions | Coverage |
|---|---|---|---|
| Kubernetes Fundamentals | 46% | 4 (KCNA-001 to 004) | Good |
| Container Orchestration | 22% | 2 (KCNA-005, 006) | Good |
| Cloud Native Architecture | 16% | 1 (KCNA-007) | Minimal |
| Cloud Native Observability | 8% | 0 | Missing |
| Cloud Native Application Delivery | 8% | 1 (KCNA-008) | Minimal |

**Gaps**: No questions cover Cloud Native Observability (Prometheus basics, logs/metrics/traces). Cloud Native Architecture could use a 12-factor app or serverless question. Application Delivery could use a Helm basics question.

---

## domain-hints.json Feedback

### New misconceptions to add

1. **KCNA > Kubernetes Fundamentals**: `{ "wrong": "readiness probe absence causes Service to not find Pods", "correct": "Without a readiness probe, Pods are always considered ready and added to Service endpoints", "severity": "medium" }` — discovered via KCNA-002 distractor analysis.

2. **KCNA > Cloud Native Application Delivery**: Add a new domain entry with:
   - `{ "wrong": "GitOps = Git + any automated deployment", "correct": "GitOps per OpenGitOps spec requires 4 principles: declarative, versioned/immutable, pulled automatically, continuously reconciled", "severity": "high" }` — surfaced by KCNA-008 ambiguity issue.

### Distractor patterns to add

1. **KCNA > Kubernetes Fundamentals**: "readiness probe absence as root cause when Pods are healthy" — a tempting but wrong explanation.
2. **KCNA > Container Orchestration**: "OOMKilled attributed to CPU instead of memory" — already partially captured, but worth making a standalone distractor pattern: "Confusing OOMKilled (memory) with CPU throttling."

### Scenario templates to suggest

1. **KCNA > Cloud Native Observability** (new section needed): "Basic Prometheus scraping: which metric type for a counter that tracks HTTP requests?"
2. **KCNA > Cloud Native Application Delivery**: "Helm chart values override: which flag for custom values file?"

---

## Overall Quality Assessment

**Score: 4.2/5**

Strengths:
- High technical accuracy across all questions (no factual errors found)
- Good misconception targeting aligned with domain-hints.json
- YAML syntax is correct in all yaml_config_style questions
- Explanations are thorough and educational — they explain WHY each wrong answer is wrong, not just that it is wrong
- Good mix of styles (2 yaml_config, 2 terminology_reversal, 2 scenario_based, 2 fill_blank)

Areas for improvement:
- One question (KCNA-008) had an ambiguity issue requiring revision
- Some weaker distractors (KCNA-005 options C/D) that could be more plausible
- Missing coverage for Cloud Native Observability domain entirely
- Heavy concentration on Kubernetes Fundamentals (4/8 questions) — while this matches the 46% domain weight, the set needs more questions overall to cover other domains
- Consider adding advanced difficulty questions — all current questions are foundational or intermediate
