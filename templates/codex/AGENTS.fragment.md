<!-- kg-workflow:start -->
# KG Workflow

This project can use the shared KG workflow plugin:

```bash
{{KGX}} doctor
{{KGX}} init
{{KGX}} impact <symbol>
{{KGX}} detect-changes
```

Rules:

- Use Graphify for architecture context when `graphify-out/graph.json` exists.
- Run GitNexus impact before editing functions, classes, methods, or exported symbols.
- Warn before high or critical risk edits.
- Use GitNexus rename for cross-file symbol renames.
- Run detect-changes before commit or handoff after code edits.
<!-- kg-workflow:end -->
