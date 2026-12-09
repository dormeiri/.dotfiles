# Review rules

Apply these to changed lines only. A `REVIEW.md` closer to the changed file adds service rules on top
of these. Don't report what the repo's tooling already fails on (linters, formatter, type checker, tests).

## Severity

- **Blocker**: don't merge until it's fixed. Security, and anything likely to happen that would hurt customers.
- **Should fix**: fix it in this PR. Operational excellence, Spec compliance and service rules.
- **Nit**: fix it now or in a follow-up. Coding standards, smells and AI context.

A service `REVIEW.md` can set its own levels in a `## Severity` section, or tag one rule with its level after the
name; the most specific level wins. A rule overrides a smell.

## Coding standards

### Types and validation

- **New explicit `any`.** Use a real type, `unknown`, or a type guard.
- **`as` that hides a real type mismatch.** Flag casts where the value can actually have a different
  shape at runtime, or where fixing the underlying type is cheap. Test files are exempt.
- **Validation without Zod `safeParse()`.** Untrusted input (request bodies, messages, external API
  responses, stored JSON) must be validated with a Zod schema and `safeParse()`, handling the failure
  case, rather than `parse()` inside a `try` or a hand-written check.

### Naming

- **New name uses an _Avoid_ term.** A new type, field, event or UI text uses the canonical term from
  the root `GLOSSARY.md` or the service's `GLOSSARY.md`.

### Comments

- **New code comment.** Only two kinds are allowed: an ADR pointer (`// see docs/decisions/NNNN-...`)
  and a one-line note on a non-obvious _why_ that would otherwise be lost.
- **Deleted comment that is still true.** Keep existing comments unless they're wrong.

### Smells

- **Mysterious Name**: name doesn't reveal intent → rename it.
- **Duplicated Code**: same logic in more than one place → extract and share.
- **Feature Envy**: method uses another object's data more than its own → move it to that object.
- **Data Clumps**: same fields travel together → bundle into one type.
- **Primitive Obsession**: primitive stands in for a domain concept → give it a type.
- **Repeated Switches**: same branching on the same type in several places → polymorphism or one shared map.
- **Shotgun Surgery**: one change needs scattered edits → co-locate what changes together.
- **Divergent Change**: one module changes for unrelated reasons → split it.
- **Speculative Generality**: abstraction for needs the spec doesn't have → inline it.
- **Reinvented Wheel**: hand-rolled code or a new dependency for what the stdlib or an existing dependency does → use it.
- **Message Chains**: caller navigates a chain of objects → hide the walk behind one method.
- **Middle Man**: unit mostly delegates → call the target directly.
- **Refused Bequest**: subtype ignores most of what it inherits → use composition.

## Operational excellence

### Data and performance

- **Unbounded data loaded at once.** Data with no limit on size or count (an organization's records, runs,
  audit logs, a customer-controlled list) must be processed in bounded batches, with a limit on what
  sits in memory at one time. Flag a full load, an unpaginated query, or a `Promise.all` over an
  unbounded list. Data with a limit counts as unbounded when the code wouldn't stay fast and correct at
  that limit.
- **Many single requests instead of a bulk request.** A DB query or service call per item inside a
  loop, when a bulk or `$in`-style request exists or could be added.

### Cross-mode coupling

A mode is one of several paths that share something: two values of one status, the flag-on and
flag-off paths, or a route and a cron that do the same job. When the diff changes the shared thing,
check the modes the diff doesn't touch:

- **Enum or status**: every value, the default, and fall-through branches.
- **Feature flag or its default**: both the flag-on and flag-off paths, until the flag is fully rolled out.
- **Lock, unique index or one-in-flight job**: every starter (route, cron, consumer, retry) that can
  hold it at the same time.
- **Dedup or cache key**: every mode that reads or writes it.
- **Contract** (event shape, API field, a shared constant or client value): every
  package that declares it.
- **Status shown in the UI, a metric or a notification**: every observer that must tell the modes apart.

Report each pair of modes that can overlap or be confused. Two modes that call the same helper are not coupled.

### Operational impact

- **Risky change with no stated impact.** When the diff touches `infra/`, DB migrations or schemas,
  Dockerfiles, secrets or environment variables, network or auth configuration, breaks an API, or
  deletes a resource or service, the PR description must state the operational impact (downtime, data
  migration, blocked deploys, rollback). Flag it when it doesn't.

### Log levels

- **Wrong log level.** Pick the level by what the line tells the reader:
  - `debug`: a low-level step in an expected operation, or an unexpected result that contributes to an
    error or issue.
  - `info`: a common, expected operation that helps follow the user's story.
  - `warn`: an edge case, an error that recovered on its own, or a sign of a potential issue or a bad
    experience for a user.
  - `error`: something went wrong.

### Security

- **Secret exposed.** A token, secret or auth header in a log, error, stored event, DLQ payload or response. Log an id
  or a fingerprint.
- **Customer data not scoped to its organization.** Take the organization from the authenticated context, not the body.
- **New route without its siblings' access check.** Authentication, permission or admin gate.
- **Customer-controlled URL fetched unchecked.** Validate scheme and host, block internal addresses, re-check redirects.
- **Untrusted value in a query or command.** Parameterize it, or validate it against a fixed set.

### Smells

- **Race Condition**: concurrent read-then-write on shared state → atomic conditional write, or serialize on one key.
- **Performance Bottleneck**: hot path does unbounded or slow work → move off the hot path, batch, or bound it.
- **CPU and Memory Usage**: holds or computes more than needed → stream or page, release early.
- **Redundant Queries**: same data fetched more than once → fetch once and reuse it.
- **Error Handling**: failure swallowed, leaks internals, or leaves partial state → typed error, compensate, log with context.
- **Indexing and Query Optimization**: query not covered by an index, or index with no query → align indexes with queries.
- **Logging and Observability**: no logs, or logs without context → add structured logs with context.

## Spec compliance

Quote the spec line, or the PR description's claim, for each finding.

- **Symptom Fix**: the diff raises a limit, timeout or retry count without evidence of what fails, or misses the cause.
- **Unreachable Claim**: the PR description claims an outcome the changed code can't produce.
- **Unverifiable Claim**: the PR description makes no checkable claim, or the tests don't assert it.

With a spec only (a task, or a spec under `.scratch/`):

- **Missing Requirements**: spec asks for something that isn't in the diff.
- **Partial Requirements**: spec asks for something only partially implemented.
- **Scope Creep**: diff implements something the spec didn't ask for.
- **Incorrect Implementation**: spec asks for something implemented incorrectly.

## AI context

Only when the diff changes a context file: an `AGENTS.md`, a `REVIEW.md`, a skill, a
`GLOSSARY.md`, an ADR, a `RUNBOOK.md` or a README. Drafts in `docs/proposals/` aren't reviewed.

Every fact gets **one home**, chosen by **when a reader needs it**. Everywhere else links to that home.

### Homes

A fact the code already tells gets no home: people who want it explained read the code. A
rule a tool can check goes in lint, typecheck, tests, CI, CODEOWNERS or a hook. Otherwise:

| The reader is…                             | Home                                         | What goes there                                                       |
| ------------------------------------------ | -------------------------------------------- | --------------------------------------------------------------------- |
| Starting any task in this folder           | `AGENTS.md`                                  | Commands nobody could guess, and constraints that are costly to break |
| Doing one kind of task                     | A skill                                      | The procedure                                                         |
| Reviewing a diff                           | `REVIEW.md`                                  | Rules a reviewer checks on changed lines                              |
| Meeting a domain word                      | `GLOSSARY.md`, written with `my-sync-glossary` | What the term means, and which terms to avoid                         |
| Wondering why something was built this way | An ADR in `docs/decisions/`                  | Why the code is that way, written with `my-make-significant-decision` |
| Handling an incident                       | The service `RUNBOOK.md`                     | Symptoms, then checks, then actions                                   |
| A person meeting or setting up the service | The service `README.md`                      | A brief overview and setup guides, written for people                 |
| Picking up an idea to work on later        | `docs/proposals/`                            | A draft idea                                                          |

Tie-breakers:

- **`AGENTS.md` or `REVIEW.md`?** `AGENTS.md` if the agent would waste work learning the rule only at
  review (a command, a generated file you must not edit, a migration rule). Otherwise `REVIEW.md` (no
  new `any`, which the agent can still fix at review).
- **Which folder?** The nearest folder that covers every place the fact applies. A service or folder
  file adds to the root file and never repeats it.
- **Skill or `REVIEW.md`?** Rules go in `REVIEW.md`. A review skill holds only the method: how to read
  the diff, and where to post the result.

When sources disagree, trust enforced tooling, then the current code, then written instructions, then
ADRs and proposals.

### Rules

- **Fact copied.** The change writes a fact that already has a home: a copied rule, a term defined in
  two glossaries, a skill restating `REVIEW.md`, a service file repeating the root → link to the
  existing home.
- **Fact in the wrong home.** The table or a tie-breaker points elsewhere: a judgement call in
  `AGENTS.md`, a procedure in `REVIEW.md`, a rule a tool could enforce → move it there.
- **Fact the code already tells.** → delete it.
- **Contradiction.** (Should fix) The change disagrees with another written source or with the code: a command that
  doesn't exist, a path that moved, a claim the code disproves → fix the wrong source.
- **`AGENTS.md` line that earns no place.** Neither a command nobody could guess nor a constraint that
  is costly to break → move it to its home or delete it.
- **Skill with side effects that isn't invoke-only.** A skill that writes to an external service (GitHub, Slack, a task tracker), or
  deploys, unless it writes only when the user explicitly asks → add `disable-model-invocation: true` to
  its front matter.
- **Skill that won't route.** Bad `name`, a description without what and when, or `SKILL.md` over 500 lines → fix it.
- **Skill that can't run.** A missing script, a personal path, or an ungated push or deploy → fix the skill.
- **New home with no owner.** A new context file with no `.github/CODEOWNERS` line → add one.
