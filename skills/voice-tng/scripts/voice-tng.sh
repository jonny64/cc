#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${VOICE_TNG_BASE_URL:-http://127.0.0.1:11434/v1}"
MODEL="${VOICE_TNG_MODEL:-hf.co/maternion/Nemotron-3.5-Transcribe-30B-A4B-IQ-GGUF:IQ4_NL}"
SILENCE_SECONDS="${VOICE_TNG_SILENCE_SECONDS:-10.0}"
SILENCE_PERCENT="${VOICE_TNG_SILENCE_PERCENT:-0.1}"
SESSION_ID="${CLAUDE_CODE_SESSION_ID:-${CODEX_SESSION_ID:-unknown}}"
WAV=$(mktemp --suffix=.wav "${TMPDIR:-/tmp}/voice-tng.${SESSION_ID}.XXXXXXXX")
if [[ -v DEBUG ]]; then
  printf 'WAV: %s\n' "$WAV" >&2
else
  trap 'rm -f -- "$WAV"' EXIT
fi

play -q -r 44100 -c 4 -n \
  synth 0.125 sine 1278 sine 1174 sine 1385 sine 1069 \
  remix 1v1,2v0.61,3v0.12,4v0.064 vol 0.09 fade t 0.008 0.125 0.023 pad 0 0.021 : \
  synth 0.356 sine 1279 sine 1174 sine 1384 sine 1069 \
  remix 1v1,2v0.61,3v0.12,4v0.064 vol 0.09 fade t 0.012 0.356 0.026
rec -q -r 16000 -c 1 -b 16 "$WAV" \
  trim 0 600 silence 1 0.1 "$SILENCE_PERCENT%" 1 "$SILENCE_SECONDS" "$SILENCE_PERCENT%"
play -q -r 44100 -c 4 -n \
  synth 0.145 sine 1278 sine 1174 sine 1385 sine 1069 \
  remix 1v1,2v0.61,3v0.12,4v0.064 vol 0.055 fade t 0.015 0.145 0.035 pad 0 0.034 : \
  synth 0.094 sine 1279 sine 1174 sine 1384 sine 1069 \
  remix 1v1,2v0.61,3v0.12,4v0.064 vol 0.09 fade t 0.01 0.094 0.004 : \
  synth 0.337 sine 853 sine 783 sine 923 sine 713 \
  remix 1v1,2v0.61,3v0.12,4v0.064 vol 0.049 fade t 0.004 0.337 0.04

curl --max-time 120 -fsS "${BASE_URL%/}/audio/transcriptions" \
  -F "file=@$WAV" \
  -F "model=$MODEL" \
  -F 'response_format=json' | jq -r '.text // empty'
