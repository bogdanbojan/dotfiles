#!/usr/bin/env bash
# Reinstall my global agent skills on a new machine.
# Settings (scope, agent, copy mode, telemetry) come from ~/.config/skills/config.yaml.
set -euo pipefail

add() { npx -y skills@latest add "$@" -g -a claude-code -y; }

add mattpocock/skills -s domain-modeling -s grill-with-docs -s grilling -s handoff
add petergyang/no-ai-slop -s no-ai-slop
add ayghri/i-have-adhd -s i-have-adhd
add JetBrains/go-modern-guidelines -s use-modern-go
add raine/workmux -s workmux # this might be installed directly with workmux

add https://github.com/cursor/plugins/tree/main/harness/pstack/claude-code \
  -s bro -s sharpen -s reframe -s unslop -s interrogate -s how -s why -s in-your-own-words
