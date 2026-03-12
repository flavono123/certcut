# PCA Seed Examples Review - 2026-03-12

## Reviewer Profile
- Domain expertise: Prometheus/PromQL, TSDB internals, Prometheus configuration and alerting
- Review criteria: technical accuracy, distractor plausibility, style conformance, difficulty calibration, ambiguity

## Summary

| ID | Domain | Verdict | Tech | Dist | Style | Diff | Ambig | Key Issue |
|----|--------|---------|------|------|-------|------|-------|-----------|
| PCA-001 | PromQL | REVISE | 3 | 4 | 5 | 4 | 3 | Subquery syntax incorrectly called "invalid" |
| PCA-002 | PromQL | PASS | 5 | 5 | 5 | 4 | 5 | Clean |
| PCA-003 | PromQL | REVISE | 5 | N/A | 3 | 2 | 4 | Difficulty inflated; style mismatch |
| PCA-004 | PromQL | REVISE | 3 | 4 | 5 | 4 | 4 | Same subquery syntax error as PCA-001 |
| PCA-005 | Prom Fund. | PASS | 5 | 4 | 5 | 3 | 5 | Clean; minor distractor weakness |
| PCA-006 | Prom Fund. | REVISE | 5 | N/A | 4 | 2 | 3 | Trivially easy; difficulty/style mismatch |
| PCA-007 | Obs Concepts | PASS | 5 | 4 | 5 | 3 | 5 | Clean |
| PCA-008 | Obs Concepts | PASS | 5 | N/A | 3 | 3 | 4 | Clean; minor style mismatch |
| PCA-009 | Instr/Export | PASS | 5 | 5 | 5 | 4 | 5 | Excellent question |
| PCA-010 | Instr/Export | REVISE | 5 | N/A | 2 | 1 | 5 | Trivial recall; difficulty/style severely miscalibrated |
| PCA-011 | Alert/Dash | PASS | 5 | 5 | 5 | 5 | 4 | Excellent question |
| PCA-012 | Alert/Dash | PASS | 5 | N/A | 4 | 3 | 5 | Clean |

**Verdicts: 7 PASS, 5 REVISE, 0 FAIL**

## Critical Findings

### 1. Subquery Syntax Error (PCA-001, PCA-004)

Both questions claim that `rate(<aggregated_expr>)[5m]` is "invalid PromQL syntax." This is factually incorrect. Since Prometheus 2.7 (released Jan 2019), subquery syntax `<instant_expr>[range:resolution]` is valid. The expression `rate(sum by (label) (metric))[5m]` is syntactically valid -- it creates a range from the instant vector via subquery evaluation.

The **real problem** with this pattern is semantic: aggregating raw counter values with `sum()` before `rate()` destroys per-series counter reset boundaries. When a counter resets (e.g., process restart), `rate()` handles it correctly per-series. But after `sum()`, the reset appears as a sudden decrease in the aggregate, causing `rate()` to produce wildly incorrect values.

**Required fix**: Both explanations must be rewritten to cite the semantic error (counter reset detection loss), not a syntax error. This is a high-severity accuracy issue that could mislead exam candidates into thinking subquery syntax is invalid.

### 2. Difficulty Miscalibration (PCA-003, PCA-006, PCA-010)

Three questions have inflated difficulty ratings:

- **PCA-003** (labeled advanced): Asks for a single function name (`histogram_quantile`) that is universally known. The question stem even gives away the context with `_bucket` and `le` label. Should be **foundational** or **intermediate** at most.
- **PCA-006** (labeled intermediate): The answer (`scrape_interval`) is literally displayed in the YAML snippet. This is reading comprehension, not Prometheus knowledge. Should be **foundational**.
- **PCA-010** (labeled advanced): "Node Exporter" is the most basic Prometheus knowledge. Should be **foundational**.

Per `difficulty-calibration.json`, advanced questions should focus on "scenario judgment, edge cases." None of these three qualify.

### 3. Style Mismatches (PCA-003, PCA-008, PCA-010)

- **PCA-003**: Labeled `scenario_based_style` but is pure definition recall with no scenario.
- **PCA-008**: Labeled `scenario_based_style` but is a definition/contrast fill-in-the-blank.
- **PCA-010**: Labeled `yaml_config_style` but contains zero YAML or configuration content.

## Domain Coverage Analysis

### PCA Exam Domains (from exam-metadata.json):
| Domain | Weight | Questions | Coverage |
|--------|--------|-----------|----------|
| Observability Concepts | 18% | 2 (PCA-007, PCA-008) | Adequate |
| Prometheus Fundamentals | 20% | 2 (PCA-005, PCA-006) | Under-covered: missing metric types, storage, labels, limitations |
| PromQL | 28% | 4 (PCA-001-004) | Good breadth; missing: selectors, offset, binary ops |
| Instrumentation and Exporters | 16% | 2 (PCA-009, PCA-010) | Adequate; missing: client libraries, custom metrics |
| Alerting & Dashboarding | 18% | 2 (PCA-011, PCA-012) | Under-covered: missing Grafana, notification channels, dashboard design |

The 12 questions hit all 5 domains proportionally. However, within each domain, subtopic coverage is narrow -- only 1-2 subtopics per domain are tested. Key gaps:
- **No questions on metric types** (counter, gauge, histogram, summary) -- a fundamental PCA topic
- **No questions on relabeling** -- critical for Prometheus configuration
- **No questions on service discovery** -- essential for production Prometheus
- **No questions on Grafana integration** -- an explicit subtopic in the exam
- **No questions on recording rule vs alerting rule distinction** beyond the config format

## Recommendations for domain-hints.json

1. **Add misconception**: "Subquery syntax `rate(expr)[5m]` is invalid" -> "Subquery syntax is valid since Prometheus 2.7, but applying rate() after aggregating counters is semantically wrong due to counter reset detection loss" (severity: high)
2. **Add distractor pattern**: "Subquery syntax presented as invalid to mislead candidates into syntax-focused reasoning when the real issue is semantic"
3. **Add to Prometheus Fundamentals misconceptions**: "All four metric types (counter, gauge, histogram, summary) are interchangeable" -> "Each type has specific use cases and PromQL functions"
4. **Strengthen PromQL keyTerms**: Add `subquery`, `@modifier`, `bool modifier` -- these are tested in PCA

## Quality Highlights

- **PCA-009** (Pushgateway scenario): Best question in the set. Realistic scenario, all distractors target genuine misconceptions, difficulty is well-calibrated.
- **PCA-011** (Alert rule configuration): Tests multiple concepts simultaneously (ratio pattern, threshold representation, `for` clause, aggregation). Strong distractors that represent real-world anti-patterns.
- **PCA-002** (Instant vs range vectors): Clean terminology reversal with well-differentiated distractors.

## Next Steps

1. Fix PCA-001 and PCA-004 explanations (subquery syntax issue) -- highest priority
2. Recalibrate difficulty for PCA-003, PCA-006, PCA-010
3. Fix style tags for PCA-003, PCA-008, PCA-010
4. Consider adding questions for uncovered subtopics: metric types, relabeling, service discovery, Grafana
5. Update domain-hints.json with subquery misconception
