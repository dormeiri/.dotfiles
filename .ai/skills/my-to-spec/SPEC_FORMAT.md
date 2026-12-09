# {Title of the spec}

Task: {Link to the task in the task tracker, if a skill can read it; otherwise the task ID from the branch name, or omit}

## Problem Statement

{The problem, from the perspective of whoever feels it: the user, or for Silent impact, the engineers, operators, or system metrics (cost, latency, reliability)}

## Solution Overview

{The solution, from that same perspective}

**Impact level:** {Disruptive / Significant / Minor / Silent}

### User Stories {Disruptive, Significant, Minor}

A LONG, numbered list of user stories. Each user story should be in the format of:

1. As an <actor>, I want a <feature>, so that <benefit>

This list of user stories should be extremely extensive and cover all aspects of the feature.

### Invariants {Silent}

A LONG, numbered list of user-observable behaviors that stay identical through the change. Each invariant should be in the format of:

1. <actor> can still <behavior>, observed through <interface>

Done when every flow through the touched modules has an invariant. Each invariant is proved by before-and-after evidence, ideally an existing test at the seam passing unchanged.

### Success Criteria {Silent}

The measurable internal outcome that justifies the change (latency, cost, error rate, or a capability it unblocks for engineers), each with how it will be measured.

## Out of Scope

A description of the things that are out of scope for this spec.

## Technical Approach

A list of implementation decisions that were made. This can include:

- The modules that will be built/modified
- The interfaces of those modules that will be modified
- Technical clarifications from the developer
- Architectural decisions (reference to ADRs)
- Schema changes
- API contracts
- Specific interactions

Do NOT include specific file paths or code snippets. They may end up being outdated very quickly.

### Testing Decisions

A list of testing decisions that were made. Include:

- A description of what makes a good test (only test external behavior, not implementation details)
- Which modules will be tested
- Prior art for the tests (i.e. similar types of tests in the codebase)

## Further Notes

Any further notes about the change.
