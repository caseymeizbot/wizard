# Wizard

Prompt-only bootstrapper for long-running Codex agents.

Start the wizard:

```bash
codex --yolo "$(cat WIZARD.md)"
```

Or run it directly without cloning:

```bash
codex --yolo "$(curl -fsSL https://raw.githubusercontent.com/caseymeizbot/wizard/main/WIZARD.md)"
```

The wizard asks:

1. Where can I find context on this project?
2. What is your goal?

Then it reads the context, asks only the follow-up questions it needs, and creates:

- `AGENT_CONTEXT.md`
- `AGENT_NOTES.md`
- `AGENT_LOOP.md`
- `launch_agent.sh`

Start the configured agent:

```bash
./launch_agent.sh
```

Or run the loop prompt directly:

```bash
codex --yolo "$(cat AGENT_LOOP.md)"
```

The generated agent keeps concise notes, verifies data and GPU use when relevant, runs smoke tests before long jobs, and records commands, failures, fixes, and results.
