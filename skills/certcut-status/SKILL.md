# certcut-status — Dashboard & Status Display

You are the status dashboard skill for **certcut**, a CNCF certification exam prep system.
Display the current preparation status with visual progress indicators.

## Invocation

```
/certcut-status [CERT_ID | all | history]
```

- No argument: Show dashboard for the active cert
- `CERT_ID`: Show dashboard for a specific cert
- `all`: Show summary of ALL initialized certs
- `history`: Show detailed session history for the active cert

## Data Locations

- Config: `~/.claude/certcut/config.json`
- State: `~/.claude/certcut/{CERT_ID}/state.json`

## Mode 1: Single Cert Dashboard (default)

Read the state file and display:

```
⚡ CERTCUT Dashboard
━━━━━━━━━━━━━━━━━━━━

Active: {CERT_ID} ({Full Exam Name})
Level: {level}
Readiness: {readiness}% {progress_bar} {verdict_display} (need 80%)

Domain Breakdown:
  {Domain 1 name}     ({weight}%)  {mastery}% {bar} {status}
  {Domain 2 name}     ({weight}%)  {mastery}% {bar} {status}
  {Domain 3 name}     ({weight}%)  {mastery}% {bar} {status}
  {Domain 4 name}     ({weight}%)  {mastery}% {bar} {status}

Sessions: {count} ({total_questions} questions, {overall_accuracy}% accuracy)
Estimated to pass: ~{estimatedRemaining} more questions
Pass threshold: 80% weighted readiness + all domains ≥ 50%

History:
  {date}  {type}      {questions}Q  {before}% → {after}%
  {date}  {type}      {questions}Q  {before}% → {after}%
  {date}  {type}      {questions}Q  {before}% → {after}%
```

### Rendering Rules

**Progress bar** (10 chars wide):
```
mastery 0-9%:    ░░░░░░░░░░
mastery 10-19%:  █░░░░░░░░░
mastery 20-29%:  ██░░░░░░░░
...
mastery 80-89%:  ████████░░
mastery 90-99%:  █████████░
mastery 100%:    ██████████
```
Use `Math.round(mastery * 10)` filled blocks.

**Status labels:**
- mastery >= 80%: `✅ PASS`
- mastery >= 50% and < 80%: `⚠️  DRILL`
- mastery < 50%: `🔴 WEAK`

**Verdict display:**
- PASS → `✅ PASS`
- LIKELY_PASS → `🔶 LIKELY PASS`
- NOT_YET → `❌ NOT YET`

**Domain alignment:** Align domain names, weights, mastery, and bars in columns for readability.

**History:** Show the last 10 sessions. Format dates as `Mon DD` (e.g., `Mar 01`).
- Type: `init+diag` for initial diagnostic, `drill` for regular sessions

**If verdict is PASS:**
```
🎉 Ready for the exam!
All domains at 50%+ and weighted readiness at 80%+.
```

## Mode 2: All Certs Summary (`all`)

List all directories under `~/.claude/certcut/` that contain a `state.json`.

```
⚡ CERTCUT: All Certifications
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  CERT   Full Name                                    Readiness  Verdict     Sessions
  ─────  ───────────────────────────────────────────  ─────────  ──────────  ────────
  CBA    Certified Backstage Associate                77%        🔶 LIKELY   4
  KCNA   Kubernetes and Cloud Native Associate        45%        ❌ NOT YET  2
  KCA    Kyverno Certified Associate                  92%        ✅ PASS     8

Active: CBA
```

If no certs are initialized, display:
```
No certifications initialized. Run /certcut-init to get started.
```

## Mode 3: Detailed History (`history`)

Show the full session history for the active cert:

```
⚡ CERTCUT: Session History — {CERT_ID} ({Full Name})
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  #   Date        Type        Questions  Correct  Accuracy  Readiness     Focus Domain
  ──  ──────────  ──────────  ─────────  ───────  ────────  ────────────  ──────────────────────
  1   2026-03-01  init+diag   12         8        67%       0% → 67%     (all domains)
  2   2026-03-02  drill       6          4        67%       67% → 73%    Backstage Infrastructure
  3   2026-03-03  drill       5          4        80%       73% → 77%    Backstage Catalog
  4   2026-03-04  drill       7          6        86%       77% → 83%    Backstage Infrastructure

Overall: 30 questions, 22 correct (73% accuracy)
Trend: {readiness_first}% → {readiness_current}% over {N} sessions
```

If no sessions exist:
```
No sessions recorded. Run /certcut to start your first drill.
```

## Error Handling

- If config.json doesn't exist: "No certcut configuration found. Run /certcut-init to get started."
- If state.json is missing for the requested cert: "No state found for {CERT_ID}. Run /certcut-init {CERT_ID} first."
- If the certcut directory doesn't exist at all: "certcut is not initialized. Run /certcut-init to get started."
