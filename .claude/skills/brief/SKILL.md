---
name: brief
description: Write the brief for a project milestone (for example "/brief 1"), which the owner then implements themselves.
---

Write the brief for milestone `$ARGUMENTS` of Long Trails and save it to `docs/briefs/milestone-<n>-<slug>.md`.

Before writing, read `CLAUDE.md`, any earlier briefs in `docs/briefs/`, and the current code in `backend/src` and `frontend/src`, so the brief builds on what exists.

The brief has these sections:

1. **Goal**: what a hiker can do when this is finished, in two or three sentences.
2. **You will build**: the backend pieces and the frontend pieces, as a short checklist each. Name endpoints, entities and components, but do not write their code.
3. **What is new since you last used it**: the Java and Vue features this milestone exercises, each with one paragraph on what it is, what it replaced, and a tiny example unrelated to this codebase. Link the official docs.
4. **Suggested order**: small steps that each end in something runnable.
5. **Acceptance tests**: observable behaviour that must hold, written so they can become JUnit, Vitest or Playwright tests. If the milestone table says Claude provides test skeletons, create them as failing or disabled tests.
6. **Interview questions**: five questions a reviewer could ask about this work.

Keep it under two pages. After saving, create the branch `milestone-<n>-<slug>` if it does not exist and tell the owner where to start.
