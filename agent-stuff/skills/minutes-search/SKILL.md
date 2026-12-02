---
name: minutes-search
description: Search local Minutes meeting transcripts and voice memos by topic, person, or date. Use when the user asks what was discussed, decided, or recorded.
---

# Search Minutes

Search only as broadly as the request requires. Transcripts are sensitive; do not send them to an external service or write copies without the user's consent.

```sh
minutes search "specific phrase" --limit 10
minutes search "topic" -t memo --since 2026-01-01
minutes search "topic" --format json
minutes list --limit 20
```

Check `minutes search --help` for installed flags. Search defaults to text; `--format json` selects machine-readable output. Search covers both meetings and memos by default. Some attempted memo recordings were saved as meetings, so retry without `-t memo` if results are missing. Restricted records are excluded by default; do not use `--include-restricted` without explicit authorization, and do not claim excluded content does not exist.

For a result, use `minutes get "<exact path>" --json`, require successful exit, and use that response as the source; a result path alone is not authorization to bypass Minutes' access checks. Cite the meeting title, date and relevant passage. Distinguish transcript text from summaries and uncertain speaker labels. If nothing is found, say so without claiming the subject was never discussed.

The authoritative Minutes corpus is normally `~/meetings` (`minutes paths` shows the effective location). SilverBullet receives a separate Markdown copy whose metadata may differ; search Minutes first for meeting history.
