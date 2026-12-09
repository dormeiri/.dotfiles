---
name: my-code-review
description: Use when asked to review a branch, a commit range or a PR, and to post the review to the PR when asked.
---

# Code Review

Run each sub-agent below separately against the git diff and the spec, then aggregate their findings into a single report. The rules are in the `REVIEW.md` files; this skill is only the process.

## 1. Interface

- **Input**: a git diff (PR, branch, commit range). For a PR, use `gh` and local git; don't check out the PR in the user's working tree. Read code from the PR's head (`git show <ref>:<path>`), not from whatever is checked out.
- **Finding**: `file:line`, rule or smell name, reason, fix, the `REVIEW.md` it comes from, its severity from that file's `## Severity` (else the root one), and its resolvability: **Clear** (the fix breaks no other rule) or **Trade-off** (the fix would break another rule; name it). When a finding is raised to Blocker, say why.

## 2. Collect the rules and the spec

1. List the changed paths. Read the root `REVIEW.md` and every `REVIEW.md` in a directory that contains a changed file, plus any `REVIEW.md` those files point to. With no root `REVIEW.md`, use the lenses Coding standards, Operational excellence and Spec compliance with general judgment, and say so in the report.
2. Read whichever exist of the `GLOSSARY.md` files for the changed paths, the root `GLOSSARY.md`, and the `AGENTS.md` files on the changed paths. Read the files a `REVIEW.md` says to check before flagging something.
3. Find the spec, first hit wins:
   1. A path passed as an argument.
   2. The Port task in the branch name (`task_<id>/…`) or the PR body (`taskEntity?identifier=`): read its title and description with the Port MCP `list_entities` (blueprint `task`) or `port api entities get task <id>`.
   3. A spec under `.scratch/` matching the branch name.

   If nothing is found, the Spec sub-agent checks only the PR description's claims, and the report says "no spec available".

4. List the changed context files, as the root `REVIEW.md` `## AI context` section defines them. If the section is missing or none changed, the AI Context sub-agent skips and the report says why.

## 3. Run the sub-agents

Run one sub-agent per `##` section of the root `REVIEW.md` other than `## Severity`; the table adds inputs for the sections it names. Each sub-agent gets the diff command and commit list, plus its lens's rules pasted in full inside `<rules>` tags (it has no other access to them): the root and service `## Severity` sections, the Finding definition above, its section of the root `REVIEW.md`, and the service `REVIEW.md` rules that fit its lens. Brief each one: "Report per file/hunk. Cite the `REVIEW.md` file and rule or smell for each finding, quote the hunk, and give both labels. Name what triggers each finding (for security: where the input comes from, where it does harm, and the missing check); drop what you can't show. Skip anything the repo's tooling enforces (its linters, formatter, type checker and tests). Under 400 words."

| Sub-agent                 | Root `REVIEW.md` section    | Extra input                                                                                                  |
| ------------------------- | --------------------------- | ------------------------------------------------------------------------------------------------------------ |
| #1 Coding Standards       | `## Coding standards`       | The `GLOSSARY.md` and `AGENTS.md` files                                                                      |
| #2 Operational Excellence | `## Operational excellence` |                                                                                                              |
| #3 Spec Compliance        | `## Spec compliance`        | The spec path or contents in `<spec>` tags, and the PR body                                                  |
| #4 AI Context             | `## AI context`             | The changed context files. Brief it to search the repo for an existing home before flagging a fact as copied |

## 4. Report

One report in the terminal, sorted Blocker, Should fix, Nit; tag each finding with its sub-agent and resolvability. Drop duplicates across sub-agents, and findings you can't confirm on the cited lines. Report a sub-agent that skipped as skipped, not as clean. Say which `REVIEW.md` files were applied and which spec was used.

## 5. Post to the PR

Only when the user asks to post the review: follow [references/post-to-pr.md](references/post-to-pr.md).
