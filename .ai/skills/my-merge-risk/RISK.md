# Risk rules

Score each component from 1 (low risk) to 3 (high risk). A `RISK.md` closer to the changed files adds service rules on top of these; where it is stricter, it wins.

## Alignment (weight 1)

The code does what the provided spec or PR description say, no more and no less.

Every _significant decision_ in the change is recorded (as an ADR per `/my-make-significant-decision` skill, or the PR description). A decision is significant when it is:

1. **Hard to reverse**: changing your mind later costs meaningfully.
2. **Surprising without context**: a future reader will wonder "why did they do it this way?"
3. **A real trade-off**: genuine alternatives existed and one was picked for specific reasons.
4. **A breaking change**: users must act to keep using a product offering.

Unrecorded significant decisions and scope that drifts from the spec raise the score.

## Impact (weight 3)

Impact = severity × probability.

- **Severity**: the blast radius, meaning how likely an impacted user is to notice. Sensitive areas carry outsized severity regardless of diff size: auth, permissions, payments, PII, secrets, data migrations, dependency bumps, infra and config changes. Name each one touched, and call out anything that widens access, weakens validation, or logs sensitive data. Severity is reduced for beta features.
- **Probability**: Σ(impact path traffic × likelihood to impact). Estimate the traffic of each path the change sits on, from the code and callers. Probability is reduced for feature flags, beta features, and opt-in features.
- Code shared across services (libraries, middleware, base classes) is high traffic: count every caller's path.
- A change to a public API or event contract is high severity: consumers outside the diff depend on it.

## Verification (weight 1)

- A change to the user experience has end-to-end proof: screenshots or recordings, before and after where possible.
- A change that could significantly affect performance has profiling, or documented as significant decision.
- Edge cases are tested.
- A bug fix has a test that fails without the fix.
- A change to a concurrent path (locks, queues, retries) has a test that runs it concurrently.

Missing required proof is a failure: score 3.

## Rollback cost (weight 2)

Classify each part of the change as a two-way door (revert and move on) or a one-way door (destructive actions, data migrations, hard-to-reverse decisions, anything users or other systems come to depend on). Cheap to roll back is lower risk; a one-way door is high.

- A database migration without a tested down path is a one-way door.
- A change to persisted data formats (stored JSON, cache keys, file layouts) is a one-way door: old readers meet new data.

## Error detection (weight 2)

If a critical flow breaks in production, someone finds out before users report it: it is monitored, alerts, or fails loudly. Swallowed errors and fallbacks that hide breakage raise the score.

- A new background job or scheduled task has a failure alert: nobody watches it fail.
- A new catch block that logs and continues has its reason in the PR, or it counts as a swallowed error.

## Levels

- **Low**: score < 1.5
- **Medium**: 1.5 ≤ score < 2.25
- **High**: score ≥ 2.25
