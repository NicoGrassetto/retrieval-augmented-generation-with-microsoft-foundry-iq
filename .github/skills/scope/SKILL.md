---
name: scope
description: Restrict edits to an explicit allowlist of files, folders, or glob patterns. Use when the user invokes /scope with paths for the current or next task.
---

# Scope

Treat the paths supplied after `/scope` as the edit allowlist, not as a request
to edit those paths immediately.

## Input

Accept repository-relative files, folders, and glob patterns, separated by
commas or whitespace. Quoted paths may contain spaces. Accept either slash
style and resolve paths relative to the repository root.

Examples:

```text
/scope src/api.py tests/test_api.py
Fix the API validation bug.
```

```text
/scope "src/chat UI", docs, tests/**/*.py
```

The second example sets the scope for the next task prompt. If scope and task
are supplied together, apply the scope to that task immediately.

## Rules

1. Briefly confirm the resolved allowlist before making changes. If no paths
   are supplied, or the boundary between paths and the task is unclear, ask
   for clarification before editing. Never interpret an empty scope as
   permission to edit everything.
2. A file entry allows only that exact file. A folder entry allows its
   descendants recursively. A glob allows only matching files; `*` matches
   within one path segment and `**` may span directories. New files are
   allowed only when their paths match the allowlist. For a nonexistent
   folder, require a trailing slash or backslash to distinguish it from a file.
3. Keep the scope active for the task and its follow-ups until the user
   explicitly replaces or clears it. A later `/scope` replaces, rather than
   extends, the previous allowlist. Do not carry it to unrelated tasks or
   other sessions.
4. Apply the allowlist to all filesystem changes: creation, modification,
   deletion, moves, renames, formatting, generated output, and tool side
   effects. Both the source and destination of a rename must be allowed.
   Do not use path traversal or symlinks to write outside the scope.
5. Reading other files for context is allowed; this is an edit restriction,
   not a read restriction. Preserve all unrelated existing changes.
6. Do not silently expand the scope for tests, documentation, dependencies,
   lockfiles, configuration, or fixes in related files. If the task requires
   an out-of-scope change, explain the required paths and wait for explicit
   user approval before making that change, even in autonomous mode.
7. Pass the same edit allowlist to any delegated agents. Run tools only when
   their writes stay within scope; disable caches or generated output where
   possible. If a necessary check cannot respect the scope, report that
   limitation instead of running it.
8. Before finishing, compare the changes made during this task with the
   allowlist, including untracked files. Do not mistake pre-existing changes
   for your own or revert someone else's work. If you introduced an
   out-of-scope change, undo only your own change and report it.

This skill provides agent instructions, not a filesystem permission boundary.
It does not override higher-priority instructions or tool permissions.
