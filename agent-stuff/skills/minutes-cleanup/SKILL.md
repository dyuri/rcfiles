---
name: minutes-cleanup
description: Inspect Minutes audio storage and safely clean up old meeting and memo recordings. Use when asked about WAV files, retention, disk usage, or deleting recording audio.
---

# Minutes audio cleanup

Transcripts are durable; raw audio allows replay, verification and re-transcription. Never delete Markdown, recordings, sidecars, or change retention settings without explicit user approval. Audio deletion is irreversible and ordinary deletion is not secure erasure.

```sh
minutes storage
minutes cleanup           # preview only
minutes cleanup --json    # machine-readable preview
```

Show candidates and ask for confirmation before `minutes cleanup --apply`. The user's config has used `[retention] successful_audio_days = 0`: in Minutes 0.35.0 this makes successful recordings eligible after a full day, not immediately. Failed, restricted and pinned recordings have separate rules; preview rather than guessing. Check `minutes paths`, config and CLI help for the current version.

A separate sync script may already run `minutes cleanup --apply` unattended; inspect scheduling and the script before claiming cleanup is manual only. Do not run that script just to inspect it. Advise the user if automation could delete audio before they verify transcripts. Do not blindly remove files in `~/.minutes/jobs` or failed captures: they may be the only recoverable source.

The SilverBullet sync copies Markdown rather than WAVs, but NFS snapshots, backups and other copies may retain deleted data. Cleanup of local audio does not remove those copies.
