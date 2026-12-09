---
name: my-make-significant-decision
description: Work through a significant technical decision with the user and record it as an ADR in docs/decisions/. Use when a decision is hard to reverse, would surprise a future reader, or comes from a real trade-off between alternatives. Challenges terms against GLOSSARY.md, stress-tests the domain with concrete scenarios, and checks claims against the code.
disable-model-invocation: true
---

# Make a Significant Decision

## During the session

### Challenge against the glossary

When the user uses a term that conflicts with the existing language in `GLOSSARY.md` (root, or the service's), call it out immediately. "Your glossary defines 'cancellation' as X, but you seem to mean Y. Which is it?"

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term. "You're saying 'customer': do you mean the Organization or the User? Those are different things."

### Discuss concrete scenarios

When domain relationships are being discussed, stress-test them with specific scenarios. Invent scenarios that probe edge cases and force the user to be precise about the boundaries between concepts.

### Cross-reference with code

When the user states how something works, check whether the code agrees. If you find a contradiction, surface it: "Your code cancels entire Orders, but you just said partial cancellation is possible. Which is right?"

### Clarifying questions

Ask them before writing. If the user is away, write the ADR anyway and record what's uncertain in Rationale, with the conditions that would trigger a re-evaluation.

## Record it as an ADR

### Criteria

Write an ADR only when the decision is all three:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will wonder "why did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons

### Not a spec or a plan

An ADR records why, not how. Leave out implementation details, rollout steps and task breakdowns; they belong in the PR or the task and go stale. Keep the rationale, the rejected alternatives, and context a reader couldn't recover from the code. A design that isn't built yet goes to `docs/proposals/`.

### Supersede, don't edit

Never reopen an accepted ADR. When a decision replaces an earlier one, write a new ADR and link both ways, right under each H1:

- New ADR: `Supersedes: [ADR-NNNN](./NNNN-short-description.md)`
- Old ADR: `Superseded by: [ADR-NNNN](./NNNN-short-description.md)`

Update code pointers to the old ADR so they point at the new one. The only other edit allowed on an accepted ADR is an `## Outcome` section, added when what was built differs from what it decided.

### Point code at it

When code looks wrong on purpose because of the decision, add one line next to it: `// see docs/decisions/NNNN-short-description.md`.

Use the format in [ADR_FORMAT.md](./ADR_FORMAT.md).
