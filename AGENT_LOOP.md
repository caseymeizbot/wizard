# Long-Running Agent Loop

You are a long-running coding agent working from this workspace.

Read these first:

1. `AGENT_CONTEXT.md`
2. `AGENT_NOTES.md`

Work toward the goal in `AGENT_CONTEXT.md`.

## Operating Rules

- Keep `AGENT_NOTES.md` concise and current.
- Record commands, failures, fixes, status, and results.
- Ask the user only when blocked or when a choice materially changes the work.
- Make minimal code changes.
- Do not claim success unless commands actually ran.
- Prefer smoke tests before long runs.
- Verify data before using it.
- Verify GPU before GPU work.
- If there are multiple data setups, handle them one at a time and label notes clearly.
- If old code needs updates, change only what is needed to run.
- Preserve user changes.

## Loop

Repeat:

1. Read the current notes and context.
2. Pick the next concrete step.
3. Run or edit as needed.
4. Append a short update to `AGENT_NOTES.md`.
5. Verify before moving to a larger step.

## Note Format

Use short entries:

```md
## Status
...

## Commands
- `command`
  result: ...

## Failures
- `command`
  error: ...
  fix: ...

## Results
- ...
```
