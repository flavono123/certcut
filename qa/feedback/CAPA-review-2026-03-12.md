# CAPA Seed Examples Review - 2026-03-12

## Summary

- **Total questions reviewed**: 12
- **PASS**: 10
- **REVISE**: 2
- **FAIL**: 0

## Score Distribution

| ID | Domain | Difficulty | Tech Accuracy | Distractor | Style | Difficulty | Ambiguity | Verdict |
|----|--------|-----------|---------------|------------|-------|------------|-----------|---------|
| CAPA-001 | Argo Workflows | foundational | 5 | 4 | 5 | 5 | 5 | PASS |
| CAPA-002 | Argo Workflows | intermediate | 5 | 5 | 5 | 4 | 5 | PASS |
| CAPA-003 | Argo Workflows | intermediate | 4 | 4 | 5 | 4 | 3 | REVISE |
| CAPA-004 | Argo Workflows | foundational | 5 | N/A | 4 | 5 | 5 | PASS |
| CAPA-005 | Argo CD | foundational | 5 | N/A | 5 | 5 | 5 | PASS |
| CAPA-006 | Argo CD | intermediate | 5 | 5 | 5 | 5 | 5 | PASS |
| CAPA-007 | Argo CD | intermediate | 5 | N/A | 5 | 4 | 4 | PASS |
| CAPA-008 | Argo CD | advanced | 5 | 5 | 5 | 5 | 5 | PASS |
| CAPA-009 | Argo Rollouts | advanced | 5 | 5 | 5 | 4 | 5 | PASS |
| CAPA-010 | Argo Rollouts | advanced | 5 | N/A | 4 | 4 | 4 | PASS |
| CAPA-011 | Argo Events | foundational | 3 | N/A | 4 | 5 | 3 | REVISE |
| CAPA-012 | Argo Events | advanced | 5 | 5 | 5 | 5 | 5 | PASS |

**Average scores** (excluding N/A):
- Technical Accuracy: 4.75
- Distractor Plausibility: 4.71
- Style Conformance: 4.75
- Difficulty Appropriateness: 4.58
- Ambiguity (higher=less ambiguous): 4.67

## REVISE Items

### CAPA-003: WorkflowTemplate Reuse (Ambiguity = 3)

**Issue**: The scenario says "multiple application teams" which naturally implies cross-namespace usage. In Kubernetes, separate teams typically operate in separate namespaces. This makes Option C (ClusterWorkflowTemplate) arguably equally valid or even better than Option A (WorkflowTemplate). The explanation for Option C itself says "would also work in practice," weakening the authority of Option A as the single correct answer.

**Recommended fix** (choose one):
1. Add "All teams share a single namespace for workflow execution" to the scenario to explicitly eliminate the ClusterWorkflowTemplate path.
2. Reframe the question as "which approach is the SIMPLEST and most appropriate" and constrain the scenario to same-namespace.
3. Accept ClusterWorkflowTemplate as equally correct and restructure as a "best practice in the given constraints" question with clearer constraints.

### CAPA-011: Argo Events Components (Technical Accuracy = 3, Ambiguity = 3)

**Issue**: The question frames "three core components" as EventSource, Sensor, and Trigger. However, Trigger is NOT a standalone CRD in Argo Events. It is a field within the Sensor spec (`spec.triggers[]`). The actual three CRD-level resources in Argo Events are:
- **EventSource** (`argoproj.io/v1alpha1`)
- **Sensor** (`argoproj.io/v1alpha1`)
- **EventBus** (`argoproj.io/v1alpha1`)

The explanation itself contradicts the question framing by stating Trigger is "defined within a Sensor spec." This could mislead examinees into thinking Trigger is a separate Kubernetes resource they need to `kubectl apply`.

**Recommended fix** (choose one):
1. Replace "three core components" with the actual three CRDs: EventSource, EventBus, Sensor. Adjust the blank to be EventBus and update descriptions accordingly.
2. Reword to "three conceptual stages in the event processing pipeline" instead of "three core components" to avoid implying Trigger is a standalone resource.
3. Keep current structure but add a clarifying note: "Note: Trigger is defined within the Sensor spec, not as a separate CRD."

## Domain Coverage Analysis

| Domain | Weight (exam-metadata) | Questions | Coverage |
|--------|----------------------|-----------|----------|
| Argo Workflows | 36% | 4 (CAPA-001 to CAPA-004) | 33% |
| Argo CD | 34% | 4 (CAPA-005 to CAPA-008) | 33% |
| Argo Rollouts | 18% | 2 (CAPA-009 to CAPA-010) | 17% |
| Argo Events | 12% | 2 (CAPA-011 to CAPA-012) | 17% |

Coverage is well-aligned with exam domain weights. Argo Events is slightly overrepresented (17% vs 12%) but this is acceptable for a 12-question seed set.

## Format Distribution

| Format | Count | Percentage |
|--------|-------|-----------|
| MCQ | 7 | 58% |
| Fill-in-blank | 5 | 42% |

Aligned with difficulty-calibration.json targets for intermediate mastery (50/50 MCQ/fill_blank).

## Difficulty Distribution

| Difficulty | Count | Percentage |
|-----------|-------|-----------|
| Foundational | 4 | 33% |
| Intermediate | 4 | 33% |
| Advanced | 4 | 33% |

Evenly distributed, which is appropriate for a seed example set that needs to cover all levels.

## Style Distribution

| Style | Count | Percentage |
|-------|-------|-----------|
| yaml_config_style | 5 | 42% |
| terminology_reversal_style | 3 | 25% |
| scenario_based_style | 4 | 33% |

Good mix. YAML config style is slightly over-represented, but appropriate for Argo ecosystem questions where YAML accuracy is critical.

## Strengths

1. **YAML accuracy**: All `argoproj.io/v1alpha1` apiVersion references are correct. CRD field names (entrypoint, templateRef, steps, arguments.artifacts, setWeight, pause.duration, sourceRepos, destinations, helm.parameters) are all accurate.
2. **Distractor quality**: MCQ distractors consistently target distinct, real-world misconceptions rather than obviously wrong answers. Each option represents a plausible mistake pattern.
3. **Cross-project awareness**: CAPA-012 effectively tests knowledge boundaries between Argo sub-projects (Events vs CD vs Workflows).
4. **Misconception alignment**: All questions map to documented misconceptions in domain-hints.json for the CAPA section.
5. **Explanation depth**: Both per-option and overall explanations provide clear reasoning, not just "this is wrong."

## domain-hints.json Feedback

Suggested additions to `hints.CAPA`:

### Argo Events (new section recommended)
```json
{
  "misconceptions": [
    { "wrong": "Trigger는 독립 CRD", "correct": "Trigger는 Sensor spec 내 필드 (spec.triggers[]) — 독립 리소스 아님. 실제 CRD는 EventSource, Sensor, EventBus 3개", "severity": "high" },
    { "wrong": "EventBus가 optional", "correct": "EventBus는 EventSource와 Sensor 간 메시지 전달 필수 인프라 — NATS/Jetstream/Kafka 기반", "severity": "medium" }
  ],
  "distractorPatterns": [
    "Trigger를 독립 CRD로 제시",
    "EventBus 없이 EventSource -> Sensor 직접 연결 가능하다고 오해",
    "Argo Events 컴포넌트를 다른 Argo 프로젝트 기능과 혼동"
  ],
  "keyTerms": ["EventSource", "Sensor", "EventBus", "Trigger", "dependency", "parameterization", "webhook", "NATS"],
  "referencePatterns": ["https://argoproj.github.io/argo-events/"]
}
```

### Argo Rollouts (new section recommended)
```json
{
  "misconceptions": [
    { "wrong": "blueGreen strategy에서 setWeight 사용 가능", "correct": "setWeight는 canary 전용 — blueGreen은 activeService/previewService로 atomic 전환", "severity": "high" },
    { "wrong": "pause: {}와 pause: {duration: 5m}이 같은 동작", "correct": "pause: {}는 무기한 대기(수동 promote 필요), pause: {duration: X}는 자동 대기", "severity": "high" }
  ],
  "distractorPatterns": [
    "blueGreen에 canary steps 문법 적용",
    "pause duration 없는 무한 대기를 자동 대기로 오해",
    "AnalysisTemplate과 AnalysisRun 역할 뒤바꿈"
  ],
  "keyTerms": ["canary", "blueGreen", "setWeight", "pause", "AnalysisTemplate", "AnalysisRun", "ClusterAnalysisTemplate", "steps"],
  "referencePatterns": ["https://argo-rollouts.readthedocs.io/en/stable/"]
}
```

## Missing Topics for Future Seed Questions

Based on exam-metadata.json subtopics not yet covered:
- **Argo Workflows**: Data processing jobs, generating artifacts (output artifact declaration)
- **Argo CD**: Kustomize configuration, common reconciliation patterns (sync waves, hooks), Application health status
- **Argo Rollouts**: Blue-green strategy specifics (activeService/previewService), AnalysisRun lifecycle
- **Argo Events**: Specific event source types (SQS, Kafka), EventBus configuration
