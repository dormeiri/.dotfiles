---
name: my-implement
description: "Implement a piece of work based on a spec or task."
disable-model-invocation: true
---

Implement the work described by the user in the spec or task.

If the user passes a task reference, fetch it with Port MCP and state its title before starting. If the reference is ambiguous, ask.

Follow [TDD.md](./TDD.md)

Run typechecking and single test files regularly.

Once done, commit your work to the current branch.

Review the work by following [../my-code-review/SKILL.md](../my-code-review/SKILL.md). Commit any fixes on top.

