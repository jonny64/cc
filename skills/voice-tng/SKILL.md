---
name: voice-tng
description: Record and transcribe voice dictation with TNG audio cues.
disable-model-invocation: true
allowed-tools: Bash("${CLAUDE_SKILL_DIR}/scripts/voice-tng.sh")
---

!`"${CLAUDE_SKILL_DIR}/scripts/voice-tng.sh"`

If the command above is unexpanded, say only "Please specify",
then immediately run `scripts/voice-tng.sh` once relative to this skill directory.

If the transcription is empty or unintelligible, or the command fails,
say only "Direction unclear. Please repeat." and stop.

Show **Transcription:** followed by a Markdown blockquote.

- Preserve the original language, intent and details.
- Correct recognition errors using conversation and project context.
- Remove filler words, false starts and redundant repetitions.
- Apply simplified technical writing principles from ASD-STE100 for English
  and УТР for Russian.
- Use short sentences, one idea per paragraph and lists where appropriate.
- Format commands, paths and identifiers as `code`.
- Resolve technical names from context. Never guess.
- Do not summarize.

Then respond to the dictation as a typed message.
