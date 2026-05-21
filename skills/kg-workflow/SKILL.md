---
name: kg-workflow
description: Use Graphify and GitNexus together for architecture discovery, impact analysis, safe refactors, and pre-commit change detection.
version: 0.1.0
---

# KG Workflow

Use this workflow when the user asks to understand a project, modify code, assess blast radius, rename symbols, or prepare a commit.

## Core Rules

1. Use Graphify first for project-level context when `graphify-out/graph.json` or `GRAPH_REPORT.md` exists.
2. Run GitNexus impact analysis before editing a function, class, method, or exported symbol.
3. Warn the user before editing when impact risk is high or critical.
4. Use GitNexus rename for cross-file symbol renames.
5. Run GitNexus detect-changes before commit or final handoff when code was changed.

## Standard Flow

### 1. Project Context

- Read `graphify-out/GRAPH_REPORT.md` for communities, god nodes, surprising connections, and knowledge gaps.
- Use `graphify query`, `graphify explain`, or `graphify path` when a concept or symbol needs graph context.
- If the graph is missing, run `kgx init` or ask the user before doing expensive extraction.

### 2. Impact Analysis

- Run `kgx impact <symbol>` for symbols likely to be edited.
- Report direct callers, affected files/processes, and risk level.
- If multiple repositories are indexed, `kgx` should pass the current repo label to GitNexus.

### 3. Safe Editing

- Keep edits inside the analyzed scope.
- For renames, prefer GitNexus rename over search-and-replace.
- If the target is not represented in GitNexus, say so and fall back to focused local inspection.

### 4. Verification

- Run project tests or checks appropriate to the change.
- Run `kgx detect-changes` before finalizing.
- Mention any skipped verification and why.

## Useful Commands

```bash
kgx doctor
kgx status
kgx init
kgx update
kgx impact <symbol>
kgx detect-changes
kgx verify-hooks
```
