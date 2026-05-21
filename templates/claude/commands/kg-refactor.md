## Command: /kg-refactor <old-name> <new-name>

Safely rename a symbol across files.

Steps:

1. Parse `$ARGUMENTS` into old and new names.
2. Run impact analysis first:

```bash
{{KGX}} impact "<old-name>"
```

3. Use GitNexus rename when available.
4. Review changed files.
5. Run:

```bash
{{KGX}} detect-changes
```
