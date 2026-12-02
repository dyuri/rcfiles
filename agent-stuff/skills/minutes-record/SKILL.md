---
name: minutes-record
description: Help record and transcribe meetings, online calls, and voice memos with the Linux Minutes CLI. Use for starting or stopping capture, checking recording status, audio sources, or troubleshooting transcription.
---

# Minutes recording

Use the installed `minutes` CLI; check `minutes record --help` if behavior or flags differ. Record only with the user's explicit intent and appropriate participant consent. Audio and transcripts are sensitive.

## Record

`minutes record` is a foreground process. Do not start it as a blocking shell tool call or assume a background shell will survive the agent session. Give the user a terminal command, or use a persistent interactive session if available and explicitly requested.

```sh
minutes record --title "Meeting title"         # room/microphone
minutes record --call --title "Call title"     # microphone + system audio
minutes record --mode quick-thought --title "Memo title"
```

Stop from another terminal with `minutes stop`, then check `minutes jobs --all --limit 5` for final processing and the output path. `minutes status` checks active recording, not necessarily completion of queued processing. Do not assume a queued job succeeded.

`--intent memo` controls capture intent and does not by itself select memo output. `--mode quick-thought` is intended to produce a memo, but the user has reported it appearing as a meeting. Check the startup message, job mode and resulting `type`; if wrong, ask for the exact command and output rather than promising a fix.

For online calls, inspect `minutes sources` and test that both the microphone and the other side are audible. A detected system source does not prove a usable route. Do not use `--allow-degraded` or skip audio checks without telling the user that remote audio may be missing. Linux uses PipeWire/PulseAudio routing, not macOS BlackHole instructions.

## Language and processing

Whisper is local, but summaries may use an external agent or service; check configuration and obtain consent before sending transcript content elsewhere. Do not assume summaries are local.

The user reported that `record -l en` and `-l hu` worked in later tests, while an earlier English recording with `--language en` produced Hungarian text. The short and long flags are aliases, so a successful test does not establish a difference between them. The 0.35.0 queue appears not to persist the per-recording language override for the separate worker; auto-detection may also succeed or fail. Verify the final transcript and do not promise the flag guarantees the final language. If necessary, with permission, set `[transcription] language = "en"` or `"hu"` in `~/.config/minutes/config.toml` before recording and test again.

For non-destructive diagnosis of a retained WAV:

```sh
minutes transcribe --language en /path/to/recording.wav
```

This prints a transcript without writing meeting files; verify results against the audio. The live sidecar can fail while final transcription succeeds, or vice versa. Check the job and logs. A completed job can still have warnings or inaccurate text.

## Storage

Use `minutes paths` to check effective paths. The user's Minutes output is local `~/meetings`; a separate sync sends Markdown to SilverBullet. Direct output to the NFS-backed SilverBullet space failed during publishing. Preserve original WAVs until the user has checked the transcript; deletion prevents reprocessing. Do not move or delete files without permission.
