---
name: my-to-spec
description: "Turn the current conversation into a spec: no interview, just synthesis of what you've already discussed."
disable-model-invocation: true
---

This skill takes the current conversation context and codebase understanding and produces a spec. Do NOT interview the user; just synthesize what you already know.

## Process

1. Explore the repo to understand the current state of the codebase, if you haven't already. Use the project's domain glossary vocabulary throughout the spec, and respect any ADRs in the area you're touching.

2. Sketch out the seams at which you're going to test the feature. Existing seams should be preferred to new ones. Use the highest seam possible. If new seams are needed, propose them at the highest point you can. The fewer seams across the codebase, the better - the ideal number is one.

   Check with the user that these seams match their expectations.

3. Decide the impact of the change on the user:
   - **Disruptive**: breaks existing flows; users must change their behavior.
   - **Significant**: users can still reach existing capabilities, but need to adapt their behavior to new concepts or flows.
   - **Minor**: users keep their behavior, and their experience improves.
   - **Silent**: users keep their behavior, and their experience stays the same.

4. Write the spec using [./SPEC_FORMAT.md](./SPEC_FORMAT.md). Write in `.scratch/` directory if not specified otherwise.
