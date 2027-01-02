# Installation

On Debian, Ubuntu or WSL2 with audio support, run

```bash
sudo apt-get update
sudo apt-get install -y sox libsox-fmt-pulse curl jq
```

## Bash configuration

Add these lines to `~/.bash_aliases`. This example uses a server on the
same machine and matches the [script defaults](../scripts/voice-tng.sh).
Replace the URL and model ID with the values for your server.

```bash
export VOICE_TNG_BASE_URL='http://127.0.0.1:11434/v1'
export VOICE_TNG_MODEL='hf.co/maternion/Nemotron-3.5-Transcribe-30B-A4B-IQ-GGUF:IQ4_NL'
export VOICE_TNG_SILENCE_SECONDS='10.0'
export VOICE_TNG_SILENCE_PERCENT='0.1'
```

Recording starts after 0.1 seconds above the same threshold used to stop recording.
Recording stops after `VOICE_TNG_SILENCE_SECONDS` consecutive seconds below
the silence threshold. Set `VOICE_TNG_SILENCE_PERCENT` as a percentage of
full scale without the percent sign. Lower it if quiet speech gets cut off.
Raise it if background noise keeps the recording running.

Open a new Bash terminal, or run `source ~/.bash_aliases` in the current
shell. Start Claude Code or Codex CLI from that shell. For new terminals,
make sure `~/.bashrc` loads `~/.bash_aliases`.

Use a server that accepts unauthenticated WAV uploads at
`POST /v1/audio/transcriptions` and returns a JSON `text` field.
Include `/v1` in the base URL. Set the model to an ID served by that endpoint.

## Claude Code shortcut

For **Ctrl+Space** in Claude Code, merge this entry into the `bindings`
array in [`~/.claude/keybindings.json`](https://code.claude.com/docs/en/keybindings).

```json
{
  "context": "Chat",
  "bindings": { "ctrl+`": "command:voice-tng" }
}
```

Use `` ctrl+` `` for Ctrl+Space in legacy terminals.
