# ADR Format

- Location: `docs/decisions/`. It holds numbered ADRs only. Images go under `docs/assets/decisions/NNNN-short-description/`, linked relatively.
- Filename: `NNNN-short-description.md` (e.g., `0042-use-kafka-for-events.md`). Plain markdown, no `.mdx`.
- H1: `# ADR-NNNN: Title`, with the same number as the filename. No `Status` line; a merged ADR is accepted.
- Numbering: take the highest number on `origin/main` and add one, skipping numbers that open PRs already claim. Never reuse a number.

```bash
git fetch origin main && git ls-tree --name-only origin/main docs/decisions/ | grep -oE '^docs/decisions/[0-9]{4}' | sort | tail -1
gh pr list --state open --limit 500 --json files --jq '.[].files[].path' | grep -oE '^docs/decisions/[0-9]{4}' | sort -u
```

## Template

```markdown
# ADR-NNNN: Short Descriptive Title

## Context

What forced this decision? Technical constraints, team needs, product goals, uncertainties.

## Decision

One or two sentences. Direct and concise.

## Rationale

Trade-offs that picked this over alternatives. Reference forces from Context. Honest about uncertainty.

## Alternatives Considered

**A - Name**

- What: ...
- Pros: ...
- Cons: ...

**B - Name**

- What: ...
- Pros: ...
- Cons: ...

## Consequences

**Positive:** ...

**Negative:** ...

**Follow-up decisions required:** ...

## References

Links, citations, related ADRs, etc.
```

## Writing rules

- Most important information first.
- One page at most: link to supporting material instead of embedding it.
- Use ASD-STE100 Simplified Technical English.
- It stands alone: a reader needs no other context to follow it.
- No author or date: git history owns that.
