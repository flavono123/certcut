# KCA Seed Examples Review — 2026-03-12

**Reviewer perspective**: Kyverno domain expert + exam design specialist
**File reviewed**: `qa/seed-examples/KCA.json` (12 questions)

## Summary

| Verdict | Count | IDs |
|---------|-------|-----|
| PASS    | 8     | KCA-001, KCA-002, KCA-004, KCA-005, KCA-006, KCA-008, KCA-010, KCA-012* |
| REVISE  | 4     | KCA-003, KCA-007, KCA-009, KCA-011 |
| FAIL    | 0     | — |

*KCA-012 passes on accuracy but difficulty label needs downgrade (see below).

## Scoring Matrix (1-5 scale)

| ID | Accuracy | Distractor | Style | Difficulty | Ambiguity | Verdict |
|----|----------|------------|-------|------------|-----------|---------|
| KCA-001 | 5 | 5 | 5 | 5 | 5 | PASS |
| KCA-002 | 5 | 5 | 5 | 5 | 5 | PASS |
| KCA-003 | 3 | 4 | 5 | 4 | 2 | REVISE |
| KCA-004 | 5 | N/A | 4 | 5 | 5 | PASS |
| KCA-005 | 5 | N/A | 4 | 4 | 5 | PASS |
| KCA-006 | 5 | 5 | 5 | 5 | 5 | PASS |
| KCA-007 | 3 | 4 | 5 | 4 | 3 | REVISE |
| KCA-008 | 5 | 5 | 4 | 5 | 5 | PASS |
| KCA-009 | 4 | N/A | 3 | 2 | 4 | REVISE |
| KCA-010 | 5 | N/A | 5 | 5 | 5 | PASS |
| KCA-011 | 4 | 4 | 5 | 4 | 3 | REVISE |
| KCA-012 | 5 | N/A | 5 | 2 | 5 | REVISE |

**Average accuracy**: 4.5 | **Average ambiguity**: 4.5

## Detailed Findings

### KCA-003: Helm Value Paths Unverified (REVISE)

**Issue**: The Kyverno Helm chart value paths have changed significantly across chart versions (v2 vs v3). The "correct" answer uses `replicaCount` and `admissionController.webhookServer.failurePolicy`, but in the Kyverno chart v3.x:
- Replica count is set via `admissionController.replicas` (not top-level `replicaCount`)
- The webhook failurePolicy path may differ from `admissionController.webhookServer.failurePolicy`

**Impact**: If the "correct" answer uses outdated paths, the question tests the wrong knowledge. Option C (`admissionController.replicas`) may actually be closer to correct for current chart versions.

**Action**: Verify all four options against the current `kyverno/kyverno` Helm chart `values.yaml` (v3.x). Update the correct answer and explanations accordingly. Consider pinning the chart version in the question stem.

### KCA-007: patchStrategicMerge Behavior Inaccurate (REVISE)

**Issues**:
1. Option B references `spec.template.spec.containers[*].resources.limits.memory` — but `patchStrategicMerge` does NOT support `[*]` wildcard array notation. It merges arrays by merge key (container `name`). For all-container mutation, `foreach` with mutation is needed.
2. The phrase "when the field is absent" implies conditional application. However, `patchStrategicMerge` always applies the merge — it does NOT skip when the field exists. To get "add if not present" semantics, Kyverno requires the `+(field)` conditional anchor syntax.

**Action**: Rewrite option B to either:
- Use a `patchStrategicMerge` with conditional anchor `+(resources)` and a specific container name, OR
- Use `foreach` with `patchStrategicMerge` to iterate all containers

Update the explanation to clarify `patchStrategicMerge` vs `patchesJson6902` vs `foreach` for array operations.

### KCA-009: Difficulty Mislabel + Bad Practice (REVISE)

**Issues**:
1. **Difficulty**: The answer is simply `containers` — the standard Kubernetes Pod spec field name. This is foundational Kubernetes knowledge, not advanced Kyverno knowledge. Mislabeled as `advanced`.
2. **Bad practice**: The question teaches targeting only the first container (`containers.0`). Real policies must check ALL containers (including `initContainers` and `ephemeralContainers`).

**Action**: Either:
- Downgrade difficulty to `foundational` and simplify the misconception target, OR
- Rewrite to test an actually advanced JMESPath concept (e.g., `containers[?image != 'registry.company.com/*'] | length(@)` or `foreach` over all container types)

### KCA-011: Distractor C Has Misleading Specificity (REVISE)

**Issue**: Option C claims "Kyverno violations always start with 'kyverno.io/'" — this is false, and the explanation correctly notes it. However, the distractor is problematic because it introduces a specific false convention that test-takers might remember as fact. Kyverno rejection messages include the policy and rule names but do NOT follow a standardized URL-prefix format.

**Action**: Rephrase option C to a less specifically-false claim, such as "The rejection is coming from a Kubernetes ValidatingAdmissionPolicy, not Kyverno. Check the API server logs to distinguish between admission controllers."

### KCA-012: Difficulty Mislabel (REVISE — label only)

**Issue**: Labeled as `advanced` but tests basic recall of `Audit` vs `Enforce`. This is covered in the foundational domain.

**Action**: Downgrade difficulty to `foundational`, OR rework to test `validationFailureActionOverrides` (per-namespace overrides) which IS an advanced topic.

## Domain Coverage Analysis

| Domain | Weight | Questions | Coverage |
|--------|--------|-----------|----------|
| Fundamentals of Kyverno | 18% | KCA-001, KCA-002 | Good |
| Installation, Configuration, and Upgrades | 18% | KCA-003, KCA-004 | Good (pending KCA-003 fix) |
| Kyverno CLI | 12% | KCA-005 | Minimal — only 1 question |
| Writing Policies | 32% | KCA-006, KCA-007, KCA-008, KCA-009 | Good count, needs revision |
| Applying Policies | 10% | KCA-010, KCA-011 | Adequate |
| Policy Management | 10% | KCA-012 | Minimal — only 1 question |

**Gaps**:
- **Kyverno CLI**: Missing `kyverno test` structured test suite question and `kyverno jp` JMESPath testing
- **Policy Management**: Missing policy versioning, validationFailureActionOverrides, and compliance audit topics
- **Writing Policies**: No `foreach` or context/API call questions — these are high-weight advanced topics

## Difficulty Distribution

| Difficulty | Count | Expected for seed set |
|------------|-------|-----------------------|
| Foundational | 4 (KCA-001, 002, 004, 010) | OK |
| Intermediate | 4 (KCA-003, 005, 006, 011) | OK |
| Advanced | 4 (KCA-007, 008, 009, 012) | 2 mislabeled (009, 012 should be foundational) |

**Effective distribution**: 6 foundational, 4 intermediate, 2 advanced — skews too easy for a 12-question seed set.

## domain-hints.json Feedback

Recommended additions for KCA hints:

1. **New misconception** for "Installation, Configuration, and Upgrades":
   - wrong: "Kyverno Helm chart v2와 v3의 value path가 동일"
   - correct: "v3에서 admissionController 하위 구조 변경 — replicaCount → admissionController.replicas 등"
   - severity: medium

2. **New misconception** for "Writing Policies":
   - wrong: "patchStrategicMerge가 배열 와일드카드 [*]를 지원"
   - correct: "patchStrategicMerge는 merge key(name) 기반 병합 — 전체 배열은 foreach 필요"
   - severity: high

3. **New misconception** for "Writing Policies":
   - wrong: "patchStrategicMerge가 필드 부재 시에만 적용"
   - correct: "항상 병합 적용 — 조건부 적용은 +(anchor) 문법 필요"
   - severity: high

4. **New distractor pattern** for "Writing Policies":
   - "containers.0만 체크하는 JMESPath — initContainers/ephemeralContainers 누락 유도"

5. **Missing keyTerms** for "Writing Policies": add `foreach`, `patchStrategicMerge`, `patchesJson6902`, `+(anchor)`, `context`, `apiCall`

## Next Steps

1. Fix KCA-003: Validate Helm chart paths against kyverno/kyverno chart v3.x `values.yaml`
2. Fix KCA-007: Correct patchStrategicMerge usage with proper anchor syntax
3. Fix KCA-009: Downgrade difficulty or rewrite for advanced JMESPath
4. Fix KCA-011: Rephrase distractor C
5. Fix KCA-012: Downgrade difficulty label
6. Add questions for under-covered topics: Kyverno CLI (test, jp), Policy Management (overrides, versioning), Writing Policies (foreach, context)
7. Update `domain-hints.json` with new misconceptions identified above
