---
name: cpr
description: Commit the current changes, push the branch and open a draft PR
disable-model-invocation: true
---

Commit the current changes, push the current branch, then open a draft PR.

1. Review what changed and work out the commit message convention that applies.
2. If on the default branch, create a branch first.
3. Stage the changes and commit them with a title only: `$ARGUMENTS` steers the title when given.
4. Push the branch, setting its upstream when it has none.
5. Open a draft PR, writing its title and description as the CLAUDE.md instructions say. If the branch already has a PR, update its description to match the new changes.
6. Report the commit title, the branch pushed and the PR URL.
