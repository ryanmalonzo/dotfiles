---
name: cp
description: Commit the current changes and push the branch
disable-model-invocation: true
---

Commit the current changes, then push the current branch.

1. Review what changed and work out the commit message convention that applies.
2. If on the default branch, create a branch first, unless the repository is meant for committing straight to it (e.g. no branch protection or pull request requirement, a personal dotfiles repo, or a history made of direct commits to the default branch): then commit there directly.
3. Stage the changes and commit them with a title only: `$ARGUMENTS` steers the title when given.
4. Push the branch, setting its upstream when it has none.
5. Report the commit title and the branch pushed.
