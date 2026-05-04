---
name: github
description: Use when an agent needs to manage GitHub repositories, issues, pull requests, checks, releases, or workflow runs with the gh CLI and GH_PAT from .env.
---

# GitHub

Use this skill for GitHub work through the `gh` CLI.

## Environment

Load credentials from `.env` in the workspace:

```bash
source .env
export GH_TOKEN="${GH_PAT}"
```

Required variable:

- `GH_PAT`

## Common Commands

Inspect auth:

```bash
gh auth status
```

List repositories:

```bash
gh repo list --limit 50
```

Inspect pull requests:

```bash
gh pr list
gh pr view <number> --comments
gh pr checks <number>
```

Inspect issues:

```bash
gh issue list
gh issue view <number> --comments
```

Open or update pull requests:

```bash
gh pr create --draft --fill
gh pr edit <number>
```

Workflows:

```bash
gh run list --limit 20
gh run view <run-id> --log
```

