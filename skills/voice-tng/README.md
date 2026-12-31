# voice-tng

Dictate to Claude Code or Codex CLI with SoX, curl, jq and an
[OpenAI-compatible transcription server](https://developers.openai.com/api/reference/resources/audio/subresources/transcriptions/methods/create/).

## Why

[VoiceMode](https://voicemode.dev/) supports two-way voice conversations.
I only need speech input. One Bash script records audio and sends it to my server. The assistant cleans up the transcript and replies in text. Minimal footprint no complex software.

## Installation

See [install.md](references/install.md).

## Usage

Type `/voice-tng` in Claude Code or `$voice-tng` in Codex CLI. Speak after the initial beep. Recording stops after five seconds of silence or ten minutes.
