---
name: new-spec
description: Creates a new specification in docs/specs/ (requirements.md only) from an idea.
argument-hint: <feature idea>
disable-model-invocation: true
---

# New Specification

Feature idea:

$ARGUMENTS

## Steps

1. If the idea is empty, ask the user what they want to build, for whom, why, and what is out of scope. Stop until they respond.
2. List `docs/specs/`. The next number is the highest existing `NNN` plus 1, using three digits. If `docs/specs/` does not exist or contains no specs, start at `001`. Choose a short name in English and kebab-case: `docs/specs/NNN-name/`. If a spec already covers the idea, notify the user and stop.
3. Check the current Git branch. If it is not `main`, tell the user and stop. Run `git fetch && git pull --ff-only`; if it fails, stop and report why. Then ask the user: "Create branch `spec/NNN-name`?" Stop until they answer. Create the branch only after an explicit yes in reply to that question; invoking this skill does not count as confirmation. If they say no, do not create it and continue on the current branch.
4. Delegate drafting to the `product-spec` agent. Provide the idea verbatim, the destination path, and the `docs/templates/spec/requirements.md` template. The status must be `Draft`.
5. Write **only** `requirements.md`. Do not create `design.md`, `tasks.md`, or code.
6. Summarize the created path, branch, requirements, and "Open questions" for the user. Do not commit or push. Stop until they approve the requirements.

The rest of the workflow is documented in `AGENTS.md`.
