---
name: minutes-list
description: Browse recent Minutes meetings and voice memos. Use when the user asks what was recorded or wants to find a recording without a text search.
---

# List Minutes recordings

```sh
minutes list --limit 20
minutes list -t memo
minutes list -t meeting
minutes status
minutes jobs --all --limit 10
```

List shows processed items, not necessarily active or queued recordings. Check status and jobs when something is missing. In the user's setup, some attempted memos were saved as meetings; retry without a type filter and check job mode and frontmatter.

The CLI prints a JSON array to stdout and a human-readable list to stderr in the tested version. Treat paths as hints: to read a specific result use `minutes get "<exact path>" --json`, require success, and use that output. Restricted meetings are excluded by default; don't include them without explicit authorization. An empty list does not prove that no restricted recordings exist.

Use `minutes paths` to check the authoritative output directory. SilverBullet copies may have different metadata.
