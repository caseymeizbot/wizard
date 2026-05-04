---
name: pixi
description: Use when an agent needs to create, configure, or manage Pixi environments, dependencies, tasks, features, or lockfiles.
---

# Pixi

Use this skill for Pixi project and environment management.

## Create A Project

Initialize Pixi in the current directory:

```bash
pixi init
```

Initialize a named project:

```bash
pixi init <project-name>
```

## Dependencies

Add conda dependencies:

```bash
pixi add python numpy
```

Add PyPI dependencies:

```bash
pixi add --pypi requests
```

Remove dependencies:

```bash
pixi remove <package>
```

## Environments

Install or update the environment:

```bash
pixi install
```

Run a command inside the environment:

```bash
pixi run <command>
```

Open a shell:

```bash
pixi shell
```

## Tasks

Add a task:

```bash
pixi task add test "pytest"
```

Run a task:

```bash
pixi run test
```

List tasks:

```bash
pixi task list
```

## Features

Add a dependency to a feature:

```bash
pixi add --feature dev pytest
```

Run an environment with features:

```bash
pixi run --environment dev test
```

## Lockfile

Update the lockfile:

```bash
pixi lock
```

Check lockfile consistency:

```bash
pixi install --locked
```

