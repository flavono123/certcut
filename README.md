# certcut

Shortcut to CNCF certification. AI-generated minimum questions to target your weak spots and pass.

## What

Claude Code skills that drill you on CNCF exam topics with the minimum number of questions needed to reach passing readiness. Designed for experienced practitioners who don't need to grind 60 practice questions — just fill the gaps.

**Supported exams (11):** KCA, KCNA, PCA, CCA, ICA, OTCA, KCSA, CBA, CGOA, CAPA, CNPA

## How it works

1. **Select exam & diagnose** — Pick a cert, get a diagnostic assessment
2. **Drill weak areas** — Each session targets your weakest domains with 4-8 questions
3. **Track readiness** — Weighted domain mastery with a clear PASS/NOT YET verdict
4. **Mixed formats** — MCQ + blank fill + simple Q&A for efficient learning
5. **Repeat until PASS** — Schedule daily drills with `claude schedule`

## Install

```bash
git clone https://github.com/flavono123/certcut.git ~/P/certcut
bash ~/P/certcut/install.sh
```

## Usage

### Initialize an exam

```
/certcut-init
```

Select an exam, set your level (beginner/experienced/refresher), and take the diagnostic.

### Drill session

```
/certcut
```

One session = readiness verdict → weak domain drill → updated verdict. This is the main loop.

### Check status

```
/certcut-status          # active cert dashboard
/certcut-status all      # all certs summary
/certcut-status history  # detailed session log
```

### Schedule daily drills

```bash
claude schedule "매일 오전 9시" -- "/certcut"
```

## Readiness model

Weighted domain accuracy — no IRT, just what works:

```
weighted_readiness = Σ(domain_mastery × domain_weight)
```

- **PASS**: readiness ≥ 80% AND all domains ≥ 50%
- **LIKELY PASS**: readiness ≥ 70%
- **NOT YET**: readiness < 70%

## Question formats

| Format | When | Example |
|--------|------|---------|
| **MCQ** (4-choice) | Fair–Good mastery | Scenario judgment, config comparison |
| **Blank Fill** | Weak mastery | `kubectl ___ -n kube-system` |
| **Simple Q&A** | Weak–Fair mastery | "What is the role of Hubble in Cilium?" |

Format mix adjusts automatically based on domain mastery.

## Data

Progress stored at `~/.claude/certcut/{CERT_ID}/state.json`.

```
~/.claude/certcut/
  config.json          # global settings, active cert
  CBA/state.json       # per-cert progress
  KCNA/state.json
```

## Uninstall

```bash
bash ~/P/certcut/uninstall.sh
```

## License

MIT
