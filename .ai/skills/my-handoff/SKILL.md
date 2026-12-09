---
name: my-handoff
description: Compact the current conversation into a handoff document for another agent to pick up.
argument-hint: "What will the next session be used for?"
disable-model-invocation: true
---

Write a handoff document summarising the current conversation so a fresh agent can continue the work.

Include a "suggested skills" section in the document, naming which skills the next agent should call the Skill tool for.

Do not duplicate content already captured in other artifacts (glossary, specs, plans, ADRs, tasks, commits, diffs). Reference them by path or URL instead. (see `docs/decisions/` for ADRs, `docs/GLOSSARY.md` for the glossary, etc.)

Redact any sensitive information, such as API keys, passwords, or personally identifiable information.

If the user passed arguments, treat them as a description of what the next session will focus on and tailor the doc accordingly.

Save it in `.scratch/` or a user-specified location in the repo.
