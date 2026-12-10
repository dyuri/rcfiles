#!/usr/bin/env bash
set -euo pipefail

# Select region and base64-encode PNG in memory
IMG_B64=$(grim -g "$(slurp)" - | base64 -w 0)

# Send to local Ollama API
TEXT=$(curl -s http://localhost:11434/api/generate \
  -d "$(jq -n --arg img "$IMG_B64" '{
    model: "glm-ocr",
    prompt: "Output ONLY the exact text visible in this image. Do not add quotes, explanations, or markdown.",
    images: [$img],
    stream: false,
    options: { temperature: 0 }
  }')" | jq -r '.response' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')

if [ -n "$TEXT" ]; then
  printf "%s" "$TEXT" | wl-copy -p
  notify-send "OCR Copied" "$TEXT"
else
  notify-send "OCR Failed" "No text detected."
fi

