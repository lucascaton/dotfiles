#!/bin/bash

set -euo pipefail

ORIGINAL_COLOR="\033[1;0m"
GREEN="\033[0;32m"
GRAY="\033[2m"

title() {
  echo -e "\n${GREEN}${1}...${ORIGINAL_COLOR}\n"
}

create_symlink() {
  local source="$1"
  local target="$2"
  local label="${target/#"$HOME"/~}"

  echo -ne "${label} ${GRAY}"

  if [ "$(readlink "$target" 2>/dev/null)" = "$source" ]; then
    echo -ne "is already linked ${GREEN}✓${ORIGINAL_COLOR}"
  else
    local message="symlink has been created"
    if [ -e "$target" ] || [ -L "$target" ]; then
      mv "$target" "$target.bkp"
      message="has been moved to ${label}.bkp and a new symlink has been created"
    fi
    ln -s "$source" "$target"
    echo -ne "${message} ${GREEN}✓${ORIGINAL_COLOR}"
  fi

  echo -e "${ORIGINAL_COLOR}"
}

# ------------------------------------------------------------------------------

title "Creating backup & creating symlinks to new dotfiles"

for file in ~/.dotfiles/files/*; do
  name=$(basename "$file")
  [ "$name" = "~" ] && continue
  create_symlink "$file" ~/."$name"
done

# ------------------------------------------------------------------------------

title "Linking global AGENTS.md"

for dir in .gemini .codex; do
  mkdir -p ~/"$dir"
  create_symlink "../.agents/AGENTS.md" ~/"$dir/AGENTS.md"
done

# ------------------------------------------------------------------------------

title "Linking agent skills into Claude Code"

# Claude Code loads skills from ~/.claude/skills, not from ~/.agents/skills
mkdir -p ~/.claude/skills
for skill in ~/.dotfiles/files/agents/skills/*/; do
  [ -d "$skill" ] || continue
  name=$(basename "$skill")
  # Relative target, matching the links the skills CLI creates
  create_symlink "../../.agents/skills/$name" ~/.claude/skills/"$name"
done

# ------------------------------------------------------------------------------

title "Installing ZSH plugins"

ZSH_PLUGINS=(
  "https://github.com/zsh-users/zsh-syntax-highlighting.git plugins/zsh-syntax-highlighting"
  "https://github.com/zsh-users/zsh-autosuggestions.git plugins/zsh-autosuggestions"
  "https://github.com/romkatv/powerlevel10k.git themes/powerlevel10k"
)

for plugin in "${ZSH_PLUGINS[@]}"; do
  repo="${plugin% *}"
  dest="${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/${plugin#* }"
  [ -d "$dest" ] || git clone "$repo" "$dest"
done

# ------------------------------------------------------------------------------

title "Setting up macOS configs"

if [[ "$OSTYPE" == "darwin"* ]]; then ~/.dotfiles/other_files/macOS; fi

# ------------------------------------------------------------------------------

title "Installing Homebrew packages and applications"

if [[ "$OSTYPE" == "darwin"* ]]; then
  brewfile=~/.dotfiles/other_files/Brewfile
  # Homebrew refuses to load formulae from third-party taps until they're trusted
  third_party_taps=$(brew bundle list --taps --file="$brewfile" | grep -v '^homebrew/' || true)
  [ -n "$third_party_taps" ] && brew trust --taps $third_party_taps
  brew bundle --file="$brewfile"
fi

# ------------------------------------------------------------------------------

echo -e "\n${GREEN}Done!${ORIGINAL_COLOR}\n"
