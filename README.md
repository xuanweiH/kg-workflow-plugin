# KG Workflow Plugin

Reusable Graphify + GitNexus workflow for local AI coding projects.

KG Workflow helps coding agents work with more project context. It combines:

- **Graphify** for project-level architecture and concept graphs.
- **GitNexus** for symbol-level code indexing, impact analysis, and change detection.
- **Claude/Codex project instructions** so the workflow follows each project.

The goal is simple: before an AI assistant edits code, it can understand the project shape, inspect the blast radius, and check what changed before handoff.

## What You Get

- `kgx doctor` checks whether the required tools and indexes are available.
- `kgx init` builds a Graphify graph and GitNexus index for a project.
- `kgx impact <symbol>` shows architecture context, callers, affected files, and related processes before a risky edit.
- `kgx detect-changes` maps the current git diff back to indexed symbols and execution flows.
- `kgx install claude` installs Claude commands, hooks, and the KG workflow skill into a project.
- `kgx install codex` adds Codex-facing workflow instructions to `AGENTS.md`.
- Claude hooks can refresh indexes after writes with a trailing debounce lock.

## Prerequisites

Install the external tools first:

```bash
pip install graphifyy
npm install -g gitnexus
```

You also need Node.js 18 or newer. `kgx` will try to use Node 20 through `nvm` when available.

## Install KG Workflow

Clone this repository somewhere stable:

```bash
git clone https://github.com/xuanweiH/kg-workflow-plugin.git ~/tools/kg-workflow-plugin
```

Install the `kgx` command once:

```bash
~/tools/kg-workflow-plugin/scripts/kgx install-bin
```

By default this creates:

```text
~/.local/bin/kgx -> ~/tools/kg-workflow-plugin/scripts/kgx
```

If `install-bin` says `~/.local/bin` is not on your `PATH`, add this to your shell profile, then restart your shell:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Verify:

```bash
kgx doctor
```

## Add It To A Project

Go to the project you want AI agents to work on:

```bash
cd /path/to/your-project
```

Install the project workflow:

```bash
kgx doctor
kgx install claude
kgx install codex
kgx verify-hooks
kgx init
```

What this adds to your project:

```text
.claude/
  commands/
  hooks/
  skills/kg-workflow/
AGENTS.md
graphify-out/
.gitnexus/
.kg-workflow/
```

If you only use Claude, you can skip `kgx install codex`.

If you only use Codex, you can skip `kgx install claude` and `kgx verify-hooks`.

## Daily Workflow

Before changing a function, class, method, or exported symbol:

```bash
kgx impact SomeFunction
```

After making code changes and before handoff or commit:

```bash
kgx detect-changes
```

When indexes feel stale:

```bash
kgx update
```

To inspect current index status:

```bash
kgx status
```

## Commands

```bash
kgx install-bin [dir]       # symlink kgx into a bin directory, default ~/.local/bin
kgx doctor                  # check graphify, gitnexus, node, and repo state
kgx install claude          # install Claude commands, hooks, and skill
kgx install codex           # append/update Codex AGENTS.md workflow instructions
kgx init                    # build Graphify graph and GitNexus index
kgx update                  # refresh both indexes with a trailing debounce lock
kgx impact <symbol>         # Graphify context + GitNexus impact/context
kgx detect-changes          # map git diff to indexed symbols/processes
kgx status                  # show index freshness summary
kgx verify-hooks            # smoke-test installed Claude hook wiring
```

## How It Works

`kgx init` builds two local indexes inside the target project:

- `graphify-out/` stores the Graphify knowledge graph and report.
- `.gitnexus/` stores the GitNexus code index.

`kgx install claude` installs lightweight hook wrappers into `.claude/hooks/`. After file writes, the post-write hook queues `kgx update`. The update command uses:

- `.kg-workflow/update.lock` to avoid concurrent index writes.
- `.kg-workflow/update.pending` to run one trailing refresh if more files changed while an update was already running.

`kgx install codex` writes a managed KG Workflow section into `AGENTS.md`, so Codex knows to use Graphify and GitNexus during project work.

## Troubleshooting

Plain `kgx` does not work:

```bash
~/tools/kg-workflow-plugin/scripts/kgx install-bin
export PATH="$HOME/.local/bin:$PATH"
kgx doctor
```

Claude hooks were installed but do not seem active:

```bash
kgx verify-hooks
```

GitNexus query or WAL errors:

```bash
gitnexus clean
gitnexus analyze --skills
```

Graphify or GitNexus is missing:

```bash
pip install graphifyy
npm install -g gitnexus
```

## Repository Layout

```text
kg-workflow-plugin/
  .codex-plugin/plugin.json
  skills/kg-workflow/SKILL.md
  scripts/kgx
  hooks/kg-session-start.sh
  hooks/kg-post-write.sh
  templates/claude/commands/
  templates/claude/hooks/
  templates/claude/settings.fragment.json
  templates/codex/AGENTS.fragment.md
```
