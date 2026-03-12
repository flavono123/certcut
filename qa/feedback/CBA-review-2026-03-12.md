# CBA Seed Examples Review - 2026-03-12

**Reviewer perspective:** Backstage domain expert + exam design specialist
**Total questions reviewed:** 12
**Verdicts:** 7 PASS / 0 FAIL / 5 REVISE

## Summary Statistics

| Criterion | Avg Score (1-5) | Min | Max |
|-----------|----------------|-----|-----|
| Technical Accuracy | 4.5 | 3 | 5 |
| Distractor Plausibility | 4.6 | 4 | 5 |
| Style Conformance | 4.1 | 3 | 5 |
| Difficulty Calibration | 3.4 | 1 | 5 |
| Ambiguity (5=none) | 4.1 | 2 | 5 |

## Per-Question Verdicts

| ID | Domain | Format | Labeled Diff. | Verdict | Key Issue |
|----|--------|--------|---------------|---------|-----------|
| CBA-001 | Customizing Backstage | mcq | foundational | **PASS** | Solid terminology reversal |
| CBA-002 | Customizing Backstage | mcq | intermediate | **PASS** | Excellent scenario with well-targeted distractors |
| CBA-003 | Customizing Backstage | fill_blank | foundational | **REVISE** | Ambiguous answer (createTheme vs createUnifiedTheme); wrong style tag |
| CBA-004 | Customizing Backstage | fill_blank | advanced | **REVISE** | Answer trivially extractable from question stem |
| CBA-005 | Backstage Catalog | mcq | foundational | **PASS** | Best question in the set; perfect yaml_config_style |
| CBA-006 | Backstage Catalog | mcq | intermediate | **PASS** | Good discovery provider scenario |
| CBA-007 | Backstage Catalog | fill_blank | foundational | **PASS** | Correct but style tag mismatch (yaml_config_style but no YAML shown) |
| CBA-008 | Backstage Infrastructure | mcq | advanced | **REVISE** | Difficulty mislabeled; this is foundational knowledge |
| CBA-009 | Backstage Infrastructure | mcq | intermediate | **PASS** | Textbook-quality database config question |
| CBA-010 | Backstage Infrastructure | fill_blank | advanced | **REVISE** | "Dockerfile" is trivially guessable; tests Docker vocab, not Backstage |
| CBA-011 | Backstage Development Workflow | mcq | intermediate | **PASS** | Good Yarn workspace question |
| CBA-012 | Backstage Development Workflow | fill_blank | advanced | **REVISE** | Port 7007 is pure trivia recall, not advanced |

## Critical Issues

### 1. Difficulty Calibration (systemic)
Five questions have mislabeled difficulty. The three "advanced" fill-in-the-blank questions (CBA-004, CBA-010, CBA-012) are trivial recall, and CBA-008 (labeled advanced MCQ) is foundational architecture knowledge. Per difficulty-calibration.json, "advanced" should focus on "scenario judgment, edge cases" -- none of these five reach that bar.

### 2. Fill-in-the-blank Quality
Four of the five fill_blank questions need revision. The common pattern: the blank answer is either directly stated in the question stem (CBA-004), trivially guessable from context (CBA-010), or pure factoid recall with no analytical component (CBA-012). Only CBA-007 (spec.owner) is acceptable because it tests a genuine configuration knowledge point.

### 3. Style Tag Mismatches
- **CBA-003**: Tagged `yaml_config_style` but contains no YAML; it's an API name recall question.
- **CBA-007**: Tagged `yaml_config_style` but has no YAML snippet.
- **CBA-012**: Tagged `scenario_based_style` but the scenario adds no decision-making complexity.

## Revision Recommendations

### CBA-003 (createTheme ambiguity)
- Change the sole correct answer to `createUnifiedTheme` (current Backstage API)
- Remove `createTheme` from acceptableAnswers (confusable with MUI's createTheme)
- Update explanation to note the deprecation of the old createTheme
- Change style to `terminology_reversal_style`

### CBA-004 (trivial answer)
- Restructure as MCQ with plausible wrong import paths:
  - `@backstage/plugin-my-feature-backend` (wrong scope)
  - `./plugins/my-feature-backend` (relative path mistake)
  - `@internal/my-feature-backend` (missing -backend suffix)
  - `@internal/plugin-my-feature-backend` (correct)
- Alternatively, remove the package name from the question stem

### CBA-008 (difficulty mislabel)
- Downgrade to `foundational` difficulty, OR
- Rework to test nuanced architecture: e.g., "In production, how does Backstage handle the relationship between frontend static assets and the backend process?" with options covering single-process serving, separate containers, CDN patterns, etc.

### CBA-010 (trivial "Dockerfile" answer)
- Restructure as MCQ about production deployment decisions:
  - Compare: multi-stage Dockerfile (correct) vs yarn start in production (wrong) vs `backstage-cli package start` (wrong) vs serverless function (wrong)
- OR ask about the Dockerfile location (packages/backend/Dockerfile) and what the multi-stage build excludes

### CBA-012 (port trivia)
- Downgrade to `foundational` and restructure as MCQ with port options (3000, 7007, 8080, 4000), OR
- Rework as advanced question about proxy misconfiguration debugging between frontend and backend dev servers

## Domain Coverage Analysis

| Domain | Weight | Questions | Coverage |
|--------|--------|-----------|----------|
| Customizing Backstage | 0.32 | 4 (CBA-001 to CBA-004) | Good: frontend/backend plugins, sidebar navigation, theming, new backend system |
| Backstage Catalog | 0.22 | 3 (CBA-005 to CBA-007) | Good: annotations, discovery providers, spec.owner |
| Backstage Infrastructure | 0.22 | 3 (CBA-008 to CBA-010) | Adequate: architecture, database config, deployment |
| Backstage Development Workflow | 0.24 | 2 (CBA-011 to CBA-012) | **Underrepresented**: missing TypeScript compilation, Docker image building, local dev troubleshooting |

**Gap:** Backstage Development Workflow has weight 0.24 but only 2/12 questions (16.7%). Missing subtopics: "Compile a Backstage project with TypeScript", "Use Docker to build a container image", "Understand local development workflows" (beyond port numbers).

## domain-hints.json Feedback

Suggested additions to `CBA.Customizing Backstage.misconceptions`:
- `{ "wrong": "createTheme from @backstage/theme is the current API", "correct": "createUnifiedTheme is the current API; createTheme is deprecated", "severity": "medium" }`
- `{ "wrong": "Backstage uses webpack in production", "correct": "Backstage builds static assets at build time; no webpack in production runtime", "severity": "low" }`

Suggested additions to `CBA.Customizing Backstage.distractorPatterns`:
- "new frontend system (declarative) vs old frontend system (imperative App.tsx) confusion"

Suggested additions to `CBA.Backstage Catalog.misconceptions`:
- `{ "wrong": "labels and annotations serve the same purpose in catalog-info.yaml", "correct": "labels are for filtering/categorization, annotations are for plugin integrations with external systems", "severity": "medium" }`

## MCQ vs Fill-Blank Distribution

Current: 7 MCQ (58%) + 5 fill_blank (42%)
Per difficulty-calibration.json for intermediate mastery: 50/50 target.
The ratio is acceptable, but the fill_blank quality needs significant improvement before the distribution is meaningful.

## Conclusion

The MCQ questions (CBA-001, 002, 005, 006, 009, 011) are strong -- technically accurate with well-crafted distractors that target real Backstage misconceptions. The fill_blank questions are the weak point: four of five need restructuring because they test trivial recall or have ambiguous answers rather than testing Backstage-specific expertise. The difficulty calibration is systematically inflated for fill_blank questions. After revision, this seed set will provide solid coverage of the CBA exam domains.
