---
name: my-merge-risk
description: Score how risky a change is to merge (Low/Medium/High) from its diff, description, and source issue.
disable-model-invocation: true
---

# Merge Risk

Score the risk of merging a change. Higher score = riskier.

## Steps

1. **Gather**: the diff, the PR description, and the source issue when present. Look for `RISK.md` in each touched service; its rules override the general definitions below.
2. **Score** each component below from 1 to 3 (1 = Low, 2 = Medium, 3 = High). Every score cites evidence: `file:line`, a description quote, or "missing" for absent proof. Done when all five components have a score with evidence.
3. **Evaluate**: compute the weighted score.
4. **Summarize** in the format at the end.

## Components

### Alignment (weight 1)

- Code matches the description and source issue, when present.
- Every significant decision is recorded. A decision is significant when it is any of:
  1. **Hard to reverse**: the cost of changing your mind later is meaningful
  2. **Surprising without context**: a future reader will wonder "why did they do it this way?"
  3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons
  4. **Breaking change**: users must act to continue using the product offering

### Impact (weight 2)

Score from severity and probability together.

- **Severity**
  - Blast radius: if this breaks, how likely an impacted user notices.
  - Sensitive areas carry outsized risk regardless of diff size: auth, permissions, payments, PII, secrets, data migrations, dependency bumps, infra and config changes. Flag each one touched, and call out anything that widens access, weakens validation, or logs sensitive data.
- **Probability**: Σ(impact path traffic × likelihood to impact)

### Verification (weight 2)

- Changes to the user experience have end-to-end proof: screenshots or recordings.
- Changes that could significantly affect performance have profiling.
- Before-and-after evidence beats standalone proof.
- Edge cases are tested, or documented as a significant decision.

Missing coverage is a failure: score 3.

### Rollback cost (weight 1.5)

Is the change reversible once merged? Two-way doors can be walked back; one-way doors cannot. Destructive actions and hard-to-reverse decisions are one-way doors. A cheap rollback lowers risk.

### Error detection (weight 1)

Critical flows are monitored: if this breaks in production, someone finds out before users report it. Hunt for swallowed errors and fallbacks that hide breakage.

## Evaluation

Score = Σ(score × weight) / Σ(weights)

- Low: < 1.5
- Medium: 1.5 to < 2.25
- High: ≥ 2.25

## Summary

```text
Score: Low | Medium | High
{Medium or High only: the main points that drove the score, in simple words}
Blast radius: {one line}
```
