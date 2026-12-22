# Labels

Labels are **not inherited** by GitHub: run the sync script on every repository of the organization.

```bash
scripts/sync-labels.sh vigie-project/<repository>
```

The script is idempotent (creates or updates, never deletes). The list lives in [`labels.json`](../labels.json).

| Label | Color | Meaning |
| --- | --- | --- |
| `module:core` | #1d76db | Module core |
| `module:services` | #1d76db | Module services |
| `module:scheduler` | #1d76db | Module scheduler |
| `module:database` | #1d76db | Module database |
| `module:storage` | #1d76db | Module storage |
| `module:logs` | #1d76db | Module logs |
| `module:proxy` | #1d76db | Module proxy |
| `module:ops` | #1d76db | Module ops |
| `module:alerts` | #1d76db | Module alerts |
| `module:mcp` | #1d76db | Module mcp |
| `module:cli` | #1d76db | Module cli |
| `module:marketplace` | #1d76db | Module marketplace |
| `module:fleet` | #1d76db | Module fleet |
| `module:organizations` | #1d76db | Module organizations |
| `module:demo` | #1d76db | Module demo |
| `module:licensing` | #1d76db | Module licensing |
| `bug` | #d73a4a | Something does not behave as specified |
| `spec` | #5319e7 | Changes a spec or a requirement |
| `tests` | #0e8a16 | Tests only |
| `security` | #b60205 | Touches a non-negotiable security rule |
| `docs` | #0075ca | Documentation or decision journal |
| `good first issue` | #7057ff | Good for newcomers |
