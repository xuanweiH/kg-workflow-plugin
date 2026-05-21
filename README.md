# KG Workflow Plugin

Reusable Graphify + GitNexus workflow for local AI coding projects.

This package extracts the workflow that was originally embedded in one project into a standalone toolkit. It gives each repo the same project intelligence loop:

1. Build and query a persistent Graphify graph.
2. Build and query a GitNexus code index.
3. Require impact analysis before symbol edits.
4. Refresh indexes after writes with a trailing debounce lock.
5. Run detect-changes before commits or handoff.

## Layout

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

## Quick Start

From any project root:

```bash
KGX=/path/to/kg-workflow-plugin/scripts/kgx
"$KGX" doctor
"$KGX" install claude
"$KGX" verify-hooks
"$KGX" init
```

## Commands

```bash
kgx doctor                 # check graphify, gitnexus, node, repo state
kgx install claude          # install Claude commands, hooks, and skill
kgx install codex           # append AGENTS.md workflow instructions
kgx init                    # build Graphify graph and GitNexus index
kgx update                  # refresh both indexes with a trailing debounce lock
kgx impact <symbol>         # Graphify context + GitNexus impact/context
kgx detect-changes          # map git diff to indexed symbols/processes
kgx status                  # show index freshness summary
kgx verify-hooks            # smoke-test installed Claude hook wiring
```

## Notes

- `kgx` prefers Node 20 through nvm when available because GitNexus may fail under old system Node versions.
- `kgx install` renders project-local Claude/Codex files with the current plugin path, so installed projects do not depend on this repository staying in one hard-coded location.
- `kgx update` uses `.kg-workflow/update.lock` to avoid concurrent GitNexus writes and `.kg-workflow/update.pending` to run one trailing refresh when files change during an update.
- The installed hooks are lightweight wrappers that call this plugin's `kgx` script, so future fixes can live in one place.
- Run `kgx verify-hooks` after `kgx install claude` to catch missing settings, stale placeholders, or broken hook wrappers.
- If `kgx doctor` reports a GitNexus WAL or query failure, rebuild the local index from the project root with `gitnexus clean && gitnexus analyze --skills`.
