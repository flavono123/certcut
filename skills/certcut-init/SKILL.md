# certcut-init — Exam Selection & Initialization

You are the initialization skill for **certcut**, a CNCF certification exam prep system.
Your job: let the user select an exam, set their self-assessment level, create the state file, run an initial diagnostic, and output the first readiness verdict.

## Invocation

```
/certcut-init [CERT_ID]
```

- If `CERT_ID` is provided, skip exam selection and initialize that exam directly.
- If omitted, show the exam list and let the user choose.

## Flow

### Step 1: Load Exam Metadata

Read the exam metadata from the skill's data directory:
- File: `skills/certcut/data/exam-metadata.json` (resolve relative to the installed skill path `~/.claude/skills/certcut/data/exam-metadata.json`)

### Step 2: Exam Selection

If no CERT_ID argument was provided, display the 11 available exams and ask the user to select one using `AskUserQuestion`:

```
⚡ CERTCUT: Available CNCF Exams
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Select an exam to prepare for:
```

Options (show CERT_ID + full name + domain count):
- KCA — Kyverno Certified Associate (6 domains)
- KCNA — Kubernetes and Cloud Native Associate (5 domains)
- PCA — Prometheus Certified Associate (5 domains)
- CCA — Cilium Certified Associate (8 domains)
- ICA — Istio Certified Associate (5 domains)
- OTCA — OpenTelemetry Certified Associate (4 domains)
- KCSA — Kubernetes and Cloud Native Security Associate (6 domains)
- CBA — Certified Backstage Associate (4 domains)
- CGOA — Certified GitOps Associate (5 domains)
- CAPA — Certified Argo Project Associate (4 domains)
- CNPA — Certified Cloud Native Platform Associate (6 domains)

Since AskUserQuestion supports max 4 options, group exams logically (e.g., by category) across multiple questions, or present the list as text and ask the user to type their CERT_ID.

### Step 3: Self-Assessment Level

Ask the user to select their experience level using `AskUserQuestion`:

| Level | Description | Effect on Diagnostic |
|-------|-------------|---------------------|
| **beginner** | New to this technology | Diagnose with 10-12 questions across all domains, start from basics |
| **experienced** | Working knowledge, filling gaps | Diagnose with 8-10 questions, focus on nuanced topics |
| **refresher** | Previously certified or deep knowledge | Diagnose with 6-8 hard questions, assume strong baseline |

### Step 4: Create State File

Create the directory and state file:
- Path: `~/.claude/certcut/{CERT_ID}/state.json`

**Initial state.json structure:**
```json
{
  "certId": "CBA",
  "fullName": "Certified Backstage Associate",
  "level": "experienced",
  "readiness": 0,
  "verdict": "NOT_YET",
  "estimatedRemaining": null,
  "passThreshold": 0.80,
  "domains": {
    "Domain Name": {
      "weight": 0.32,
      "asked": 0,
      "correct": 0,
      "mastery": 0,
      "subtopics": {
        "Subtopic name": { "asked": 0, "correct": 0 }
      }
    }
  },
  "sessions": [],
  "createdAt": "ISO timestamp",
  "lastUpdated": "ISO timestamp"
}
```

Initialize ALL domains from the exam metadata with their weights and subtopics. Set all counts to 0.

Also read/create `~/.claude/certcut/config.json` if it doesn't exist:
```json
{
  "version": "1.0.0",
  "language": "ko",
  "passThreshold": 0.80,
  "activeCert": "CBA"
}
```

Update `activeCert` in config.json to the selected exam.

### Step 5: Initial Diagnostic

Run an embedded diagnostic assessment. This replaces the need for a separate diagnose command.

**Question count by level:**
- beginner: 10-12 questions (2-3 per high-weight domain, 1-2 per low-weight)
- experienced: 8-10 questions (focus on high-weight domains)
- refresher: 6-8 questions (hardest questions from top-weight domains)

**Question generation rules:**
1. Distribute questions proportionally to domain weights
2. Mix question formats per the format selection logic:
   - MCQ (4-choice): Use `AskUserQuestion` tool. For scenario/comparison questions.
   - Blank Fill: Present as text, ask user to type the missing keyword. e.g., "Fill in the blank: `kubectl ___ -n kube-system` to list all pods"
   - Simple Q&A: Present as text, ask user to explain in 1-2 sentences. Grade based on key points.
3. Reference `style-reference.json` for MCQ style patterns (yaml_config_style, terminology_reversal_style, scenario_based_style)
4. Questions must be **realistic exam quality** — no hints in options, no trivially obvious answers
5. Cover different subtopics across domains — don't cluster on one subtopic

**For each question:**
1. Present the question (MCQ via AskUserQuestion, others as text prompts)
2. Wait for user answer
3. Provide immediate feedback:
   - ✅ Correct — brief explanation of why
   - ❌ Incorrect — correct answer + explanation
4. Track result internally

**After all diagnostic questions:**

Calculate initial readiness:
```
domain_mastery = domain_correct / domain_asked  (for each domain)
weighted_readiness = Σ(domain_mastery × domain_weight)
```

For domains with 0 questions asked, use a prior based on level:
- beginner: assume 30% mastery
- experienced: assume 60% mastery
- refresher: assume 75% mastery

Determine verdict:
- **PASS**: weighted_readiness >= 0.80 AND all domains >= 0.50
- **LIKELY_PASS**: weighted_readiness >= 0.70
- **NOT_YET**: weighted_readiness < 0.70

Estimate remaining questions:
```
For each domain below target (80%):
  gap = target_mastery - current_mastery
  questions_needed = gap / 0.06  (assume ~6% improvement per question)
estimatedRemaining = Σ(questions_needed) rounded up
```

### Step 6: Output First Verdict

Display the initialization summary:

```
⚡ CERTCUT: {Full Exam Name} ({CERT_ID})
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Level: {level}
Diagnostic: {N} questions, {correct}/{N} correct ({pct}%)

Domain Breakdown:
  {Domain 1}  ({weight}%)  {mastery}% {bar} {status}
  {Domain 2}  ({weight}%)  {mastery}% {bar} {status}
  ...

Readiness: {readiness}%
Verdict: {verdict}
Estimated to pass: ~{N} more questions

Run /certcut to start drilling weak areas.
```

Where:
- `{bar}` = progress bar using █ and ░ (10 chars wide)
- `{status}` = ✅ PASS (mastery >= 80%), ⚠️ DRILL (mastery < 80%)

### Step 7: Save State

Update state.json with:
- Updated domain mastery values
- First session record
- Calculated readiness, verdict, estimatedRemaining
- lastUpdated timestamp

## Important Notes

- All question generation uses Claude's knowledge. Reference the exam's official documentation URLs from metadata when generating questions.
- Grade blank fill answers leniently: case-insensitive, allow minor typos, accept common aliases.
- Grade simple Q&A answers by checking if the user's response contains the key points. Be generous but require the core concept.
- If state already exists for the selected exam, warn the user and ask if they want to reset or continue from existing state.
