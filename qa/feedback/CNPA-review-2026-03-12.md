# CNPA Seed Examples Review - 2026-03-12

## Summary

- **Total questions**: 12
- **PASS**: 7 (CNPA-001, CNPA-002, CNPA-004, CNPA-005, CNPA-008, CNPA-009, CNPA-010)
- **REVISE**: 5 (CNPA-003, CNPA-006, CNPA-007, CNPA-011, CNPA-012)
- **FAIL**: 0

Overall quality: **Moderate — structural revisions needed for fill-in-the-blank questions**. MCQ questions are consistently strong with well-designed distractors and accurate platform engineering content. The fill-in-the-blank questions are the weak point: four of five fill_blank questions need revision due to overly obvious answers or difficulty mislabeling. The question set also has notable gaps in CNPA-specific topics like golden paths, Team Topologies, and thinnest viable platform.

---

## Per-Question Review

### CNPA-001 | PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | 5 |
| Style conformance | 5 |
| Difficulty appropriateness | 5 |
| Ambiguity check | 5 |

**Verdict**: PASS

Technically accurate PE vs DevOps distinction. Correctly identifies IDP construction as PE's focus and cultural practices as DevOps. Clean terminology reversal pattern with all four distractors targeting distinct misconceptions (centralized ops, role reversal, synonym conflation). Aligns with domain-hints misconception "Platform Engineering = DevOps".

---

### CNPA-002 | PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | 5 |
| Style conformance | 5 |
| Difficulty appropriateness | 5 |
| Ambiguity check | 5 |

**Verdict**: PASS

Elegant 2x2 matrix design (declarative/imperative x automated/manual reconciliation). Option C is a subtle half-correct trap. Technically precise: continuous reconciliation is the correct differentiator. Good alignment with "Declarative Resource Management" subtopic.

---

### CNPA-003 | REVISE

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | N/A (fill_blank) |
| Style conformance | 3 |
| Difficulty appropriateness | 1 |
| Ambiguity check | 5 |

**Verdict**: REVISE

**Issues**:
1. **Answer is trivially obvious**: The word "Git" is literally embedded in "GitOps" which appears in the question stem. Zero discriminative power at any difficulty level, let alone intermediate.
2. **Redundant acceptable answer**: "git repository" is redundant because the question already says "_____ repository".
3. **Difficulty mislabel**: This is below foundational — it tests whether someone can extract a substring from a compound word.

**Recommended fix**: Replace with a question testing an actual GitOps concept at intermediate level, e.g., "In a GitOps workflow, when a developer manually modifies a running Deployment via kubectl, the reconciliation agent detects and corrects this _____" (answer: "drift" / "state drift").

---

### CNPA-004 | PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | 5 |
| Style conformance | 5 |
| Difficulty appropriateness | 5 |
| Ambiguity check | 5 |

**Verdict**: PASS

Excellent scenario framing with a realistic workplace situation. Tests architectural reasoning (why separate CI from CD) rather than factual recall. Distractor D is especially strong — "equally valid; only for compliance" is a nuanced trap that tests depth of understanding. Pull-based security model correctly emphasized in explanation.

---

### CNPA-005 | PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | 4 |
| Style conformance | 5 |
| Difficulty appropriateness | 5 |
| Ambiguity check | 5 |

**Verdict**: PASS

Clean monitoring vs observability distinction with known-unknowns/unknown-unknowns framing. Distractor A is a good scope reversal. Distractor C (commercial tools) is slightly weak — most candidates will dismiss this quickly — but acceptable at foundational level. Aligns with domain-hints misconception "observability = monitoring".

---

### CNPA-006 | REVISE

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | N/A (fill_blank) |
| Style conformance | 3 |
| Difficulty appropriateness | 2 |
| Ambiguity check | 4 |

**Verdict**: REVISE

**Issues**:
1. **Question stem is too leading**: "Rather than writing custom admission webhooks, they should use a _____" + "define these rules declaratively as code" essentially defines policy engines in the question itself.
2. **Non-standard acceptable answers**: "admission policy engine" and "policy-as-code engine" are not standard industry terms.
3. **Missed testing opportunity**: The misconception targeted ("policy engine = security tool only") is not actually tested — the question just asks for the name, not what distinguishes policy engines from security-only tools.

**Recommended fix**: Convert to MCQ format. Test the breadth of policy engine governance scope (security + cost + compliance + operational standards) vs. the misconception that they are security-only tools.

---

### CNPA-007 | REVISE

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | 5 |
| Style conformance | 2 |
| Difficulty appropriateness | 5 |
| Ambiguity check | 5 |

**Verdict**: REVISE

**Issues**:
1. **Style tag mismatch**: Tagged as `yaml_config_style` but contains zero YAML, config snippets, or CLI flags. All options are prose descriptions of approaches. Must be retagged to `scenario_based_style`.

**Recommended fix**: Either (a) retag to `scenario_based_style`, or (b) redesign with YAML-based options showing policy engine configurations (e.g., Kyverno verifyImages policy snippet vs. incorrect alternatives). Option (b) would be more valuable for CNPA preparation and would justify the yaml_config_style tag.

The question content itself is excellent — supply chain security via cosign + admission controller is the correct pattern, and all distractors are well-differentiated.

---

### CNPA-008 | PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | N/A (fill_blank) |
| Style conformance | 5 |
| Difficulty appropriateness | 5 |
| Ambiguity check | 5 |

**Verdict**: PASS

Unlike CNPA-003, this fill_blank question works because the answer ("pull") requires understanding the GitOps deployment model, not just extracting a word from the question. The contrast with "CI system push" provides helpful context without giving away the answer. Acceptable answers are appropriately scoped. Foundational difficulty is correct.

---

### CNPA-009 | PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | 5 |
| Style conformance | 5 |
| Difficulty appropriateness | 5 |
| Ambiguity check | 5 |

**Verdict**: PASS

Outstanding scenario question targeting a realistic incident response situation. The key insight — kubectl changes will be overwritten by the GitOps agent — separates GitOps-aware engineers from those with traditional ops instincts. Distractor A (kubectl rollout undo) is the most common real-world anti-pattern. Distractor C (disable agent) targets panic behavior. All four options represent distinct and realistic response strategies.

---

### CNPA-010 | PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | 5 |
| Style conformance | 5 |
| Difficulty appropriateness | 5 |
| Ambiguity check | 5 |

**Verdict**: PASS

Excellent multi-requirement scenario. Three explicit constraints (K8s-native, RBAC, declarative) systematically eliminate incorrect options through logical reasoning rather than rote memorization. Option A (Helm charts) is the strongest distractor — it is K8s-native but fails on abstraction and reconciliation. The CRD+operator pattern is the canonical platform API approach. Advanced difficulty is justified by the multi-constraint evaluation required.

---

### CNPA-011 | REVISE

| Criterion | Score |
|---|---|
| Technical accuracy | 4 |
| Distractor plausibility | N/A (fill_blank) |
| Style conformance | 3 |
| Difficulty appropriateness | 2 |
| Ambiguity check | 3 |

**Verdict**: REVISE

**Issues**:
1. **Overly descriptive stem**: The question describes all functions of a developer portal (discover, provision, documentation, ownership) then asks for the name. This is definition-to-term recall, not intermediate reasoning.
2. **Inaccurate acceptable answer**: "service catalog portal" conflates two distinct IDP concepts. A service catalog (e.g., Backstage Software Catalog) is a component within a developer portal, not a synonym.
3. **Missed CNPA-specific topics**: The IDPs and Developer Experience domain (8% weight) should test concepts like golden paths, thinnest viable platform, or Team Topologies interaction — not vocabulary.

**Recommended fix**: Convert to MCQ testing the distinction between IDP components (developer portal vs. service catalog vs. golden path templates vs. self-service APIs) or test the "thinnest viable platform" concept which is a signature CNPA topic.

---

### CNPA-012 | REVISE

| Criterion | Score |
|---|---|
| Technical accuracy | 4 |
| Distractor plausibility | N/A (fill_blank) |
| Style conformance | 4 |
| Difficulty appropriateness | 2 |
| Ambiguity check | 5 |

**Verdict**: REVISE

**Issues**:
1. **Difficulty mislabel**: Recalling the 4th DORA metric name is foundational factual knowledge, not advanced. Advanced should test applying DORA metrics to platform decisions (e.g., "Which DORA metric most directly measures the impact of introducing automated rollback capabilities in an IDP?").
2. **Fabricated acceptable answer**: "Failed Deployment Recovery Time" is not a standard DORA metric name. The official names are "Time to Restore Service" (DORA reports) / "Mean Time to Recovery" (common shorthand). Including fabricated terms in acceptable answers undermines assessment validity.
3. **Missed platform engineering angle**: The "Measuring your Platform" domain should test how DORA metrics connect to platform initiatives, not just whether candidates can list the four metrics.

**Recommended fix**: Either downgrade to foundational, or redesign as an advanced MCQ: "A platform team introduced golden path templates and automated environment provisioning. Which DORA metric would most directly reflect the improvement?" (answer: Lead Time for Changes; distractors test understanding of each metric's scope).

---

## Domain Coverage Analysis

| Domain | Weight | Questions | Coverage |
|---|---|---|---|
| Platform Engineering Core Fundamentals | 36% | 4 (001-004) | Good — PE vs DevOps, declarative, GitOps, CI/CD boundary |
| Platform Observability, Security, and Conformance | 20% | 3 (005-007) | Good — observability, policy engines, supply chain security |
| Continuous Delivery & Platform Engineering | 16% | 2 (008-009) | Adequate — pull model, incident response. Missing: CI pipeline overview, GitOps for app environments |
| Platform APIs and Provisioning Infrastructure | 12% | 1 (010) | Light — CRDs covered. Missing: K8s reconciliation loop, operator pattern details |
| IDPs and Developer Experience | 8% | 1 (011) | Weak — only tests vocabulary. Missing: golden paths, AI/ML in platforms |
| Measuring your Platform | 8% | 1 (012) | Weak — only tests metric name recall. Missing: platform efficiency, team productivity |

## Cross-Cutting Issues

1. **Fill-in-the-blank quality**: 4 of 5 fill_blank questions need revision. Pattern: question stems describe the answer's definition, making them trivially answerable. MCQ format with well-crafted distractors is consistently stronger in this set.

2. **Missing CNPA signature topics**: No questions on golden paths, thinnest viable platform, Team Topologies (stream-aligned vs platform teams), or cognitive load as a platform design principle. These are distinctive CNPA concepts that differentiate it from CGOA/KCNA.

3. **GitOps overlap with CGOA**: Questions 003, 004, 008, 009 heavily overlap with CGOA exam content. While GitOps is part of CNPA, these questions should anchor more firmly in the platform engineering context (e.g., how a platform team provides GitOps as a service vs. how GitOps works in general).

4. **Style distribution**: 0 effective yaml_config_style questions (CNPA-007 is mistagged). CNPA could benefit from config-style questions around platform API definitions (CRD YAML), policy engine configurations, or IDP portal configuration.

## domain-hints.json Feedback

Suggested additions to `CNPA` hints:

1. **New misconception for "IDPs and Developer Experience"**:
   - wrong: "Developer portal = service catalog"
   - correct: "Service catalog is one component of a developer portal; the portal also includes templates, documentation, and ownership tracking"
   - severity: medium

2. **New misconception for "Measuring your Platform"**:
   - wrong: "DORA metrics measure DevOps maturity"
   - correct: "DORA metrics measure software delivery performance; platform teams use them to measure platform impact on developer productivity"
   - severity: medium

3. **New misconception for "Platform Engineering Core Fundamentals"**:
   - wrong: "Golden paths restrict developer freedom"
   - correct: "Golden paths are opinionated but optional paved roads that reduce cognitive load while allowing deviation when needed"
   - severity: high

4. **Add keyTerms**: "golden path", "thinnest viable platform", "Team Topologies", "stream-aligned team", "cognitive load", "platform as a product"

5. **Add scenarioTemplate**: "Golden path adoption measurement: which DORA metric reflects impact"
