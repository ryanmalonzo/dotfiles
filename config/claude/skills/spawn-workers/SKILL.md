---
name: spawn-workers
description: Start worker Claude Code sessions, each in its own Ghostty window and git worktree, and coordinate them by name. Use when the user asks to spawn workers or split a project across parallel sessions.
---

# Spawn workers

This session is the master and may run outside any repository. Each worker is a separate Claude Code session in its own Ghostty window and git worktree of one repository.

1. Take the repositories the user names, read each one, and decide which workers the work needs, usually one per repository, and what each is responsible for.
2. Name each worker `<repository>-<role>`, where `<repository>` is the repository directory name, so names stay unique across projects.
3. Read this session's id from the first line of its own `ListAgents` output ("This session is <name> [<id>]"). A session's name can change after that call (Claude Code renames sessions from their first prompt), while the id stays fixed, so the master is identified by id. Workers see no marker for which session is the master, so the task must name it.
4. Start each worker with `spawn-worker <repository-path> <name> "<task>"`. The task is the worker's first prompt: state its area, what it owns and what it must not touch, and start it with "Reply to the master, the session with id `<master-id>` (find its row in `ListAgents` by that id and send to the listed `name [id]`; a bare id is not a valid address), with your name, session id, working directory and branch", then require the reply to be exactly four short bullets (`- Name:`, `- Session ID:`, `- Directory:`, `- Branch:`) and nothing else, and no narration of the steps taken to send it. That reply is the worker's readiness signal. Wait for it by ending your turn: replies arrive as messages, so don't `sleep`, poll `ListAgents` or run any other command while waiting. Send coordination messages only after it arrives.
5. Take each worker's id from its readiness reply or from `ListAgents`, and message workers to coordinate by the `name [id]` shown in `ListAgents`, since a name can change after it is assigned; a bare id is not a valid address. Messages arrive as prompts, so keep them short and state decisions that affect other workers, such as interfaces and schemas. Tell workers to address every coordination reply to the master and never to another worker.
6. Report to the user which workers were started and what each was given, with each worker's name and id and the master's id, so the user knows how to address every session.
