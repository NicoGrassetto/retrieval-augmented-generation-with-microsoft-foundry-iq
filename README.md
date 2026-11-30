# retrieval-augmented-generation-with-microsoft-foundry-iq

## Scope skill

Use `/scope` followed by repository-relative files, folders, or glob patterns
to restrict which files the agent may change:

```text
/scope src, tests/**/*.py, "docs/user guide.md"
Your task prompt goes here.
```

You can also send the scope first and the task in the next message. Files
outside the allowlist may be read, but changing them requires your approval.
A new `/scope` replaces the previous allowlist; it otherwise lasts for the
task and its follow-ups. For folders that do not exist yet, include a trailing
slash. This is an instruction-based restriction, not a filesystem sandbox.

The repository skill lives in `.github/skills/scope/SKILL.md`. If it is not
available yet, start a new session to load it.