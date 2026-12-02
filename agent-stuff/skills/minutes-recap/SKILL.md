---
name: minutes-recap
description: Summarize or recap selected Minutes meetings and voice memos, including decisions and follow-ups. Use when the user explicitly requests a meeting summary or daily recap.
---

# Recap Minutes recordings

Summarize only when requested. Transcripts are sensitive: before using any external model or sending content outside the user's environment, obtain consent and be clear about the destination. Do not save or sync a recap unless asked.

1. Identify the requested recordings with `minutes list --limit 50` or `minutes search`. For a day recap, select entries by their local date, accounting for recordings started before midnight. If results may be truncated, say so and increase the limit as needed. Some memos may be classified as meetings.
2. Retrieve each selected item with `minutes get "<exact path>" --json`, require successful exit, and use only that response. Do not open result paths directly to bypass access policy. Restricted meetings are excluded by default; include them only with explicit authorization and do not imply they were searched otherwise.
3. Summarize the available evidence, separating decisions, open questions, and action items where present. Cite the meeting and relevant transcript passages. Mark uncertain speaker attribution or unreliable transcription; don't turn guesses into decisions or invent missing details.
4. Present the result in conversation. If there are conflicting statements, describe the apparent conflict and ask for clarification when useful. If there are no accessible recordings, say so without claiming none exist.
