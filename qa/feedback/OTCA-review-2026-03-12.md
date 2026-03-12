# OTCA Seed Examples Review — 2026-03-12

## Summary

| ID | Domain | Difficulty | Tech | Distractor | Style | Diff | Ambig | Verdict |
|----|--------|-----------|------|-----------|-------|------|-------|---------|
| OTCA-001 | Fundamentals of Observability | foundational | 5 | 4 | 5 | 4 | 5 | **PASS** |
| OTCA-002 | Fundamentals of Observability | foundational | 5 | N/A | 3 | 3 | 5 | **PASS** |
| OTCA-003 | The OpenTelemetry API and SDK | foundational | 5 | 5 | 5 | 4 | 5 | **PASS** |
| OTCA-004 | The OpenTelemetry API and SDK | intermediate | 5 | 5 | 5 | 4 | 5 | **PASS** |
| OTCA-005 | The OpenTelemetry API and SDK | intermediate | 4 | N/A | 3 | 3 | 4 | **PASS** |
| OTCA-006 | The OpenTelemetry API and SDK | advanced | 5 | 4 | 5 | 3 | 5 | **PASS** |
| OTCA-007 | The OpenTelemetry API and SDK | intermediate | 5 | N/A | 5 | 4 | 4 | **PASS** |
| OTCA-008 | The OpenTelemetry API and SDK | advanced | 5 | 5 | 5 | 5 | 5 | **PASS** |
| OTCA-009 | The OpenTelemetry Collector | intermediate | 3 | 2 | 4 | 2 | 2 | **REVISE** |
| OTCA-010 | The OpenTelemetry Collector | advanced | 5 | 4 | 5 | 4 | 5 | **PASS** |
| OTCA-011 | The OpenTelemetry Collector | advanced | 5 | N/A | 5 | 2 | 4 | **REVISE** |
| OTCA-012 | Maintaining and Debugging | foundational | 5 | N/A | 5 | 4 | 4 | **PASS** |

**Verdicts: 10 PASS / 0 FAIL / 2 REVISE**

## Detailed Findings

### OTCA-009 (REVISE) — Collector Pipeline Configuration

**Issues:**

1. **Deprecated exporter**: The `jaeger` exporter was removed from the OTel Collector in v0.86.0 (Oct 2023). Jaeger has supported native OTLP ingestion since v1.35. The config should use a named OTLP exporter (e.g., `otlp/jaeger: endpoint: jaeger:4317`) instead.

2. **YAML ordering is not a valid differentiator**: All four options are functionally identical. The question tests YAML formatting preference rather than OTel Collector knowledge. The explanations even acknowledge this ("YAML field order does not affect functionality") while still marking options wrong for ordering differences, which is contradictory and would confuse knowledgeable candidates.

3. **Weak distractors**: No option contains an actual configuration error (missing component, wrong protocol, undefined reference). All options work.

**Recommended fix:**
- Replace `jaeger` exporter with `otlp/jaeger` (named OTLP exporter targeting Jaeger's OTLP port).
- Redesign distractors with real errors: pipeline referencing an undefined processor, missing `protocols` under receiver, signal type mismatch (e.g., metrics pipeline with trace-only config), or exporter missing `tls` for a TLS-required endpoint.

### OTCA-011 (REVISE) — Processor Ordering Fill-in-the-Blank

**Issues:**

1. **Difficulty mislabeled**: Tagged as "advanced" but the answer is directly readable from the config context above the blank. The processors section defines `memory_limiter` then `batch` in that order, and the question asks for the same ordering. No reasoning required — pure pattern matching.

2. **No genuine challenge**: A candidate can answer correctly without understanding why memory_limiter must precede batch.

**Recommended fixes (pick one):**
- **Option A**: Downgrade difficulty to "intermediate" (minimal change).
- **Option B**: Add a third processor (e.g., `attributes`), scramble the definition order so it differs from the correct pipeline order, and make the question ask for the correct execution order. This forces candidates to reason about ordering semantics.
- **Option C**: Convert to MCQ format with ordering variants (e.g., `[batch, memory_limiter]` vs `[memory_limiter, batch]` vs `[memory_limiter, batch, attributes]`) and ask which is correct and why.

## Domain Coverage Analysis

| Domain | Weight | Questions | Coverage |
|--------|--------|-----------|----------|
| Fundamentals of Observability | 18% | 2 (OTCA-001, 002) | Adequate for seed |
| The OpenTelemetry API and SDK | 46% | 6 (OTCA-003–008) | Good — covers manual instrumentation, context propagation, semantic conventions, sampling, exporters, API/SDK separation |
| The OpenTelemetry Collector | 26% | 3 (OTCA-009–011) | Adequate — pipeline config, architecture, YAML syntax |
| Maintaining and Debugging | 10% | 1 (OTCA-012) | Minimal but proportional to weight |

**Missing subtopics for future expansion:**
- Fundamentals: Log correlation strategies, Metrics types and semantics, Integration with Prometheus/Jaeger/Grafana
- API and SDK: Processors and batching, Language-specific SDKs
- Collector: Scaling and deployment patterns (agent vs gateway), Receiver types beyond OTLP, Processor types beyond batch/memory_limiter
- Debugging: Pipeline performance optimization, Monitoring collector health, Debugging instrumentation issues

## Difficulty Distribution

| Level | Count | Target |
|-------|-------|--------|
| Foundational | 4 | Balanced |
| Intermediate | 4 | Balanced |
| Advanced | 4 | Balanced |

Distribution is even. However, OTCA-006 (advanced) and OTCA-011 (advanced) are under-calibrated — they perform closer to intermediate difficulty in practice. See individual notes.

## Style Distribution

| Style | Count |
|-------|-------|
| scenario_based_style | 5 |
| terminology_reversal_style | 3 |
| yaml_config_style | 4 |

Good mix. Note OTCA-002 is tagged scenario_based but reads as terminology recall. OTCA-005 is tagged yaml_config but contains no YAML.

## domain-hints.json Feedback

Suggested additions for `OTCA` domain hints:

1. **New misconception for "The OpenTelemetry Collector":**
   - `{ "wrong": "jaeger exporter is the standard way to send to Jaeger", "correct": "Jaeger supports OTLP natively since v1.35 — use OTLP exporter targeting Jaeger's OTLP endpoint (port 4317)", "severity": "medium" }`

2. **New distractor pattern for "The OpenTelemetry Collector":**
   - "YAML key ordering differences as the sole differentiator (invalid — YAML is order-independent for mapping keys)"

3. **New misconception for "The OpenTelemetry API and SDK":**
   - `{ "wrong": "http.method is the semantic convention attribute for HTTP method", "correct": "http.request.method is the current stable attribute (http.method deprecated since semconv v1.21.0)", "severity": "low" }`

## Overall Assessment

The seed example set is strong. 10 of 12 questions are clean, technically accurate, and well-structured. The two REVISE items are fixable with targeted edits. The question bank covers the highest-weighted domain (API and SDK, 46%) well with 6 questions including the standout OTCA-008 (API/SDK separation). The Collector domain needs the most revision work. No questions contain factual errors about core OTel concepts (API vs SDK boundary, propagator role, sampling semantics, signal types).
