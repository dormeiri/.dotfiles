---
name: my-merge-risk
description: Score how risky a change is to merge (Low/Medium/High) with the main reasons and its blast radius.
disable-model-invocation: true
---

# Merge Risk

Score the change on each component, combine them into one weighted score, and report it. The rules are in the `RISK.md` files; this skill is only the procedure.

## Steps

1. **Gather the change.** Read the diff (the current branch against `main`, or the PR given) and the PR description. Find the spec, first hit wins:
   1. A path passed as an argument.
   2. The Port task in the branch name (`task_<id>/…`) or the PR body (`taskEntity?identifier=`): read its title and description with the Port MCP `list_entities` (blueprint `task`) or `port api entities get task <id>`.
   3. A spec under `.scratch/` matching the branch name.

   With no spec, Alignment is judged against the PR description alone and the report says "no spec available". Done when you can state in one sentence what the change does and why.
2. **Collect the rules.** Read the root `RISK.md`, and the `RISK.md` nearest to the changed files of every service the diff touches. When the repo root has no `RISK.md`, use [RISK.md](./RISK.md) as the root `RISK.md`. Where a service `RISK.md` is stricter than the root, it wins.
3. **Score each component**, one per `##` section of the root `RISK.md` other than `## Levels`, from 1 (low risk) to 3 (high risk). Every score carries evidence from the diff, the PR, or the code; a score without evidence is not done. Read the code the diff touches, not only the diff, to judge traffic and error handling.
4. **Evaluate**: `Score = Σ(score × weight) / Σ(weights)`, with each component's weight from its heading, and map the score to a level per `## Levels`.
5. **Report** in the format below, and say which `RISK.md` files were applied.

## Report

```
Score: Low | Medium | High
```

For Medium or High, add the main points that drove the score, in simple words, one line each, naming the component. For Low, stop at the blast radius.

```
Blast radius: <one line>
```
