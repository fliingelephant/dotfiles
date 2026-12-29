#!/bin/sh
# Wire this dotfiles repo into Claude Code, Codex, Gemini/Antigravity, pi, and dsh. Idempotent.
set -e
root=$(cd "$(dirname "$0")" && pwd)

mkdir -p ~/.claude/skills ~/.agents/skills ~/.codex/skills ~/.pi/agent ~/.gemini/config/skills

# 1. One instruction file, one symlink per runtime's user-global discovery path.
#    Claude Code  ~/.claude/CLAUDE.md      user memory
#    Codex        ~/.codex/AGENTS.md       global instructions
#    Gemini/AGY   ~/.gemini/GEMINI.md      global instructions
#    pi           ~/.pi/agent/AGENTS.md    agent-dir context file, loads for every cwd
#    dsh          ~/.agents/AGENTS.md      agentsHome half of its user-global chain
#                 (dsh also probes ~/.dsh/AGENTS.md; identical content is deduped,
#                 so one link is enough)
ln -sfn "$root/AGENTS.md" ~/.claude/CLAUDE.md
ln -sfn "$root/AGENTS.md" ~/.codex/AGENTS.md
ln -sfn "$root/AGENTS.md" ~/.gemini/GEMINI.md
ln -sfn "$root/AGENTS.md" ~/.pi/agent/AGENTS.md
ln -sfn "$root/AGENTS.md" ~/.agents/AGENTS.md

# 2. Shared skills: Claude & .agents.
for s in "$root"/skills/*/; do
  ln -sfn "${s%/}" ~/.claude/skills/"$(basename "$s")"
  ln -sfn "${s%/}" ~/.agents/skills/"$(basename "$s")"
done

# 3. Antigravity skills (selective).
for name in colab-operator autoresearch-monitor autoresearch-pi; do
  ln -sfn "$root/skills/$name" "$HOME/.gemini/config/skills/$name"
done

# Retire only links this checkout supplied.
for dir in "$HOME/.claude/skills" "$HOME/.gemini/config/skills"; do
  for name in monitor-autoresearch prompt-gpt-astra; do
    link="$dir/$name"
    if [ -L "$link" ] && [ "$(readlink "$link")" = "$root/claude/skills/$name" ]; then
      unlink "$link"
    fi
  done
done

# 4. Claude-only skills.
for s in "$root"/claude/skills/*/; do
  ln -sfn "${s%/}" ~/.claude/skills/"$(basename "$s")"
done

# 5. Codex-only skills.
for s in "$root"/codex/skills/*/; do
  ln -sfn "${s%/}" ~/.codex/skills/"$(basename "$s")"
done

# Antigravity rules. Leave differing local rules and unrelated files in place.
mkdir -p "$HOME/.gemini/config/rules"
for rule in "$root"/gemini/rules/*.md; do
  link="$HOME/.gemini/config/rules/$(basename "$rule")"
  if { [ -e "$link" ] || [ -L "$link" ]; } && ! cmp -s "$rule" "$link"; then
    printf 'Keeping local rule %s\n' "$link" >&2
    continue
  fi
  ln -sfn "$rule" "$link"
done
