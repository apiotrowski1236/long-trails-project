---
name: check-my-work
description: Run the test suites and both reviewer subagents on the owner's current changes and merge the findings into one list.
---

Review the owner's work on the current branch. Do not fix anything yourself.

1. Find what changed: `git diff --stat main...HEAD` plus `git status --short`.
2. Run the checks for each side that changed, and capture failures:
   - backend: `./mvnw -q verify` in `backend/`
   - frontend: `npm run type-check`, `npm run lint` and `npm run test:unit -- --run` in `frontend/`
3. In a single message, launch the `java-reviewer` subagent if `backend/` changed and the `vue-reviewer` subagent if `frontend/` changed, so they run in parallel. Tell each which branch and paths to review.
4. Check the changes against the acceptance tests in the current milestone's brief under `docs/briefs/`.
5. Report one merged list: failing checks first, then **must fix**, **should fix**, **worth knowing**, each with file and line. Drop duplicates and anything you checked and found to be wrong. Finish with which acceptance tests are met and the reviewers' interview questions.
