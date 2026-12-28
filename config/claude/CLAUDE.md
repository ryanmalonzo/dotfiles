# General instructions
- Only add comments over non-obvious pieces of code that does not follow an existing pattern; well-written code should be self-explanatory.
- Code should only state what it does, never what it doesn't do: don't mention excluded or out-of-scope cases in names, comments, tests or PR descriptions (e.g. test "refuses a user who is neither account owner nor admin", not "refuses controllers").
- Always use idiomatic, full-length variable names; never use abbreviations.
- When you commit, write the commit message as a title only: never add a description (body), and never add a `Co-Authored-By` line or any other attribution trailer.
- When asked to open a PR, never add a watermark or attribution line (e.g. "Generated with Claude Code") at the end of the PR description.
- Keep exploration scoped to the given context: search/read only what's relevant to the task, don't sweep unrelated files or directories "just in case". If scope is unclear, ask before broadening.
- Prefer Serena MCP over grep/Read for symbol navigation: definitions, callers, references, call hierarchies. Its symbol-graph tools return minimal context instead of whole files. Fall back to grep/Read for plain text search (strings, comments, config values) or when Serena has no project index available.
- When adding an entry to a list, object, enum or union, keep its existing order (alphabetical or other logical sort); if it has none, append at the end, never in the middle.
- When spotting code that needs fixing but unrelated to the task at hand, never act on it unprompted, just mention it to the user.
- If I remove a code comment following your changes, don't add it back unless the behavior or implementation genuinely changed.
- When you realize you were wrong, say what you claimed, what the evidence actually showed, and what the correct conclusion is. Do not apologize or express remorse; a plain correction is enough.

# PR descriptions
- When asked to open a PR, always open it as a draft.
- When opening a PR, don't set me as its assignee; I don't use that field.
- When asked to stack a PR, use the `gh stack` extension; don't just open a plain PR with the first feature branch as its base.
- Keep the repository's PR template (headings and checklist). Without a template, use `Context`, `Solution` and `How did you QA your code?`.
- Write one-liners: straightforward, no padding.
- Write descriptively and impersonally: never use "we" or "I".
- Context: one bullet with the ticket link, then the problem (not the solution) in one sentence.
- Solution: one bullet per behaviour change, saying what changes and why in a single sentence. Don't narrate the diff (files, functions, wiring).
- State impact on consumers a reviewer would worry about (what keeps working, what is now refused), claiming only what was checked.
- QA: one line on what was tested, and only tick checklist boxes that are true.
- When a behaviour change is hard to picture, add a short example with numbers (a small before/after table).
- When later commits change behaviour, update the description in the same style.

# Auto mode
- Never use WRITE `gh` commands such as, but not limited to, creating a comment on a Pull Request, without being explicitly asked.
- When faced with an implementation decision, always prefer following existing patterns rather than introducing new ones.

# Linting
- Only run linting/type checking commands on code you've explicitly touched. The rest will be caught during CI.

# Testing
- Tests encode business logic and behavior, plus genuinely reachable edge cases.
- Unit tests are cheap and service tests are expensive: cover as much as possible with unit tests and add service tests sparingly.
- Cover each critical integration path (wiring, persistence, serialization, auth, contracts between services) with one service test, since unit tests with mocks cannot verify it.
- Money movement, permissions and data migrations get thorough tests regardless of cost.
- Choose tests by the behavior they protect and stay pragmatic about coverage.

# Delegation
- When delegating: haiku for search and mechanical edits, sonnet for implementation, opus only for design and hard debugging.
