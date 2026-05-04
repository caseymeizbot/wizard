---
name: repos
description: Use when an agent needs to create, clone, or download GitHub repositories into a local workspace, optionally using gh with GH_PAT from .env.
---

# Repositories

Use this skill to create, clone, or download repositories.

## Environment

For private GitHub repositories, load `.env` first:

```bash
source .env
export GH_TOKEN="${GH_PAT}"
```

## Clone A Repository

Use the bundled script:

```bash
skills/repos/scripts/download.sh owner/repo
```

Clone into a specific directory:

```bash
skills/repos/scripts/download.sh owner/repo path/to/destination
```

The script uses `gh repo clone` when `gh` is available and falls back to `git clone`.

## Create A Repository

Create remotely and clone locally:

```bash
gh repo create owner/repo --private --clone
```

Create from the current directory:

```bash
gh repo create owner/repo --private --source . --remote origin --push
```

