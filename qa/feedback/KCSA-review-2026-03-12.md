# KCSA Seed Examples Review — 2026-03-12

**Reviewer role**: Kubernetes security domain expert + exam design specialist
**Questions reviewed**: 12 (KCSA-001 through KCSA-012)
**Scoring scale**: 1 (poor) — 5 (excellent)

## Summary

| ID | Domain | Format | Verdict | Accuracy | Distractors | Style | Difficulty | Ambiguity |
|---|---|---|---|---|---|---|---|---|
| KCSA-001 | Cluster Component Security | mcq | **PASS** | 5 | 5 | 5 | 4 | 5 |
| KCSA-002 | Cluster Component Security | mcq | **PASS** | 5 | 4 | 5 | 4 | 5 |
| KCSA-003 | Cluster Component Security | fill_blank | **REVISE** | 4 | N/A | 3 | 2 | 4 |
| KCSA-004 | Security Fundamentals | mcq | **PASS** | 5 | 5 | 5 | 5 | 5 |
| KCSA-005 | Security Fundamentals | fill_blank | **PASS** | 5 | N/A | 4 | 5 | 5 |
| KCSA-006 | Security Fundamentals | mcq | **REVISE** | 3 | 4 | 5 | 4 | 3 |
| KCSA-007 | Threat Model | mcq | **PASS** | 5 | 5 | 5 | 5 | 4 |
| KCSA-008 | Threat Model | fill_blank | **REVISE** | 4 | N/A | 3 | 3 | 2 |
| KCSA-009 | Platform Security | mcq | **REVISE** | 4 | 4 | 5 | 3 | 4 |
| KCSA-010 | Platform Security | fill_blank | **REVISE** | 4 | N/A | 2 | 3 | 3 |
| KCSA-011 | Cloud Native Security | mcq | **PASS** | 5 | 4 | 5 | 5 | 5 |
| KCSA-012 | Compliance & Frameworks | fill_blank | **REVISE** | 5 | N/A | 2 | 2 | 5 |

**Verdicts**: 6 PASS, 6 REVISE, 0 FAIL

## Aggregate Scores (averages)

- Technical Accuracy: 4.50/5
- Distractor Plausibility (MCQ only, n=6): 4.50/5
- Style Conformance: 4.08/5
- Difficulty Calibration: 3.75/5
- Ambiguity Avoidance: 4.17/5

## Critical Findings

### 1. Style Tag Mismatches (KCSA-003, KCSA-010, KCSA-012)
Three questions are tagged `yaml_config_style` but contain zero YAML content. These are pure terminology recall or CLI flag questions. This mismatch would cause incorrect style distribution metrics and misalign with `difficulty-calibration.json` style mix ratios.

**Recommendation**: Retag KCSA-003, KCSA-010, KCSA-012 to `terminology_reversal_style`, or restructure them to include actual YAML/config content.

### 2. Difficulty Inflation (KCSA-003, KCSA-012)
Two fill_blank questions are tagged `advanced` but have trivially guessable answers:
- KCSA-003: "false" for `--anonymous-auth` — binary choice, context gives it away
- KCSA-012: "CIS" — the question mentions "kube-bench" which is synonymous with CIS

**Recommendation**: Downgrade to `foundational` or rewrite to genuinely test advanced knowledge (e.g., KubeletConfiguration YAML fields for KCSA-003, CIS Level 1 vs Level 2 distinctions for KCSA-012).

### 3. Ambiguous Correct Answer (KCSA-006)
The RBAC question marks option B (Role + RoleBinding) as correct over option C (ClusterRole + RoleBinding). However, the ClusterRole + RoleBinding pattern is a documented, recommended Kubernetes pattern. The justification that "ClusterRole could be reused" is not a security concern — the ClusterRole itself grants zero access without a binding. This creates a defensible argument for either B or C.

**Recommendation**: Rewrite option C to use ClusterRoleBinding (unambiguously wrong), or change the question to explicitly require the role definition to be invisible outside the namespace.

### 4. Fill-Blank Questions Too Leading (KCSA-008)
KCSA-008 describes DaemonSet behavior verbatim ("runs Pods on every node and survive individual Pod termination") making the answer obvious from the description alone. Fill_blank should test recall, not provide the definition.

**Recommendation**: Convert to MCQ with DaemonSet, CronJob, static Pod, and Deployment as options, testing which persistence mechanism provides the widest cluster coverage.

## Domain Coverage Analysis

| KCSA Domain | Weight | Questions | Coverage |
|---|---|---|---|
| Overview of Cloud Native Security | 14% | 1 (KCSA-011) | Low — needs more questions |
| Kubernetes Cluster Component Security | 22% | 3 (KCSA-001, 002, 003) | Good |
| Kubernetes Security Fundamentals | 22% | 3 (KCSA-004, 005, 006) | Good |
| Kubernetes Threat Model | 16% | 2 (KCSA-007, 008) | Adequate |
| Platform Security | 16% | 2 (KCSA-009, 010) | Adequate |
| Compliance and Security Frameworks | 10% | 1 (KCSA-012) | Adequate for weight |

Missing subtopics with high exam relevance:
- **Network Policy** (Security Fundamentals) — zero coverage, critical for KCSA
- **Audit logging** (Security Fundamentals) — zero coverage
- **Container Runtime security** (Cluster Component Security) — not covered
- **Service mesh security / PKI** (Platform Security) — not covered
- **Authentication mechanisms** (Security Fundamentals) — not covered (ServiceAccount tokens, OIDC, x509)

## domain-hints.json Feedback

1. **Add misconception** to `Kubernetes Security Fundamentals`:
   - `{ "wrong": "ClusterRole + RoleBinding is a security risk because ClusterRole is visible cluster-wide", "correct": "ClusterRole + RoleBinding is a valid pattern — the RoleBinding scopes access to a single namespace; ClusterRole visibility is not a permission grant", "severity": "medium" }`

2. **Add misconception** to `Kubernetes Cluster Component Security`:
   - `{ "wrong": "kubelet KubeletConfiguration file and CLI flags are equivalent", "correct": "KubeletConfiguration is the modern declarative approach; CLI flags are deprecated for most settings since K8s 1.10", "severity": "low" }`

3. **Update** `Compliance and Security Frameworks` hints (currently absent from domain-hints.json):
   - Add distractor patterns: "CIS vs NIST scope confusion", "CIS Level 1 (default) vs Level 2 (defense-in-depth) scoring"
   - Add misconception: `{ "wrong": "PSP is still referenced in CIS Benchmarks", "correct": "CIS Benchmark 1.8+ covers PSA, PSP references are in legacy versions only", "severity": "medium" }`

4. **Add** to `Platform Security` hints (currently absent from domain-hints.json):
   - Misconception: `{ "wrong": "Image signing = image encryption", "correct": "Signing provides integrity/provenance; encryption provides confidentiality — different goals", "severity": "high" }`
   - Misconception: `{ "wrong": "SBOM = vulnerability scan report", "correct": "SBOM is a component inventory; vulnerability scanning uses SBOM as input but they are distinct artifacts", "severity": "medium" }`

## Format Distribution

| Format | Count | Percentage | Target (intermediate mastery) |
|---|---|---|---|
| MCQ | 7 | 58% | 50% |
| fill_blank | 5 | 42% | 50% |

Distribution is close to the intermediate mastery target from `difficulty-calibration.json`. Slightly MCQ-heavy but within acceptable range.

## Style Distribution

| Style | Tagged | Actual (after review) |
|---|---|---|
| yaml_config_style | 5 (001,003,010,012, + 001 legitimate) | 2 (001, and possibly 003 if restructured) |
| terminology_reversal_style | 3 (004, 005, 009) | 6 (004, 005, 009 + 003, 010, 012 reclassified) |
| scenario_based_style | 4 (002, 006, 007, 008, 011) | 4 (002, 006, 007, 011) |

The actual style distribution is heavily skewed toward terminology_reversal, which does not match any level's intended mix from `difficulty-calibration.json`. Need more genuine yaml_config questions.

## Recommended Priority Actions

1. **High**: Fix KCSA-006 ambiguity — the ClusterRole+RoleBinding issue will confuse knowledgeable test-takers
2. **High**: Fix style tag mismatches on KCSA-003, KCSA-010, KCSA-012 (or restructure with real YAML)
3. **Medium**: Downgrade difficulty on KCSA-003 and KCSA-012 (or rewrite to be genuinely advanced)
4. **Medium**: Convert KCSA-008 from fill_blank to MCQ to reduce answer giveaway
5. **Medium**: Add NetworkPolicy and audit logging questions to close subtopic gaps
6. **Low**: Strengthen KCSA-009 option D and reclassify difficulty to intermediate
7. **Low**: Remove PSP reference from KCSA-012 explanation (deprecated since K8s 1.25)
