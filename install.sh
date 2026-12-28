#!/bin/bash

set -euo pipefail

ORIGINAL_COLOR="\033[1;0m"
GREEN="\033[0;32m"
GRAY="\033[2m"
RED="\033[31m"

title() {
  echo -e "\n${GREEN}${1}...${ORIGINAL_COLOR}\n"
}

# ------------------------------------------------------------------------------

title "Creating backup & creating symlinks to new dotfiles"

cd ~/.dotfiles/files
for file in *; do
  [ "$file" = "~" ] && continue
  echo -ne "~/.$file ${GRAY}"

  if [ -s ~/.$file ]; then
    if ! diff -q ~/.$file ~/.dotfiles/files/$file &>/dev/null; then
      mv ~/.$file ~/.$file.bkp
      ln -s ~/.dotfiles/files/$file ~/.$file
      echo -ne "has been moved to ~/.$file.bkp and a new symlink has been created ${GREEN}✓${ORIGINAL_COLOR}\n"
    else
      echo -ne "is identical ${RED}✕${ORIGINAL_COLOR}"
    fi
  else # File doesn't exist, let's create it:
    ln -s ~/.dotfiles/files/$file ~/.$file
    echo -ne "symlink has been created ${GREEN}✓${ORIGINAL_COLOR}"
  fi

  echo -e "${ORIGINAL_COLOR}"
done

# ------------------------------------------------------------------------------

title "Linking global AGENTS.md"

for dir in .gemini .codex; do
  mkdir -p ~/"$dir"
  target=~/"$dir/AGENTS.md"
  echo -ne "~/$dir/AGENTS.md ${GRAY}"

  if [ "$(readlink "$target" 2>/dev/null)" = "../.agents/AGENTS.md" ]; then
    echo -ne "is already linked ${GREEN}✓${ORIGINAL_COLOR}"
  else
    if [ -e "$target" ] || [ -L "$target" ]; then
      mv "$target" "$target.bkp"
      echo -ne "has been moved to ~/$dir/AGENTS.md.bkp and "
    fi
    ln -s "../.agents/AGENTS.md" "$target"
    echo -ne "symlink has been created ${GREEN}✓${ORIGINAL_COLOR}"
  fi

  echo -e "${ORIGINAL_COLOR}"
done

# ------------------------------------------------------------------------------

title "Linking agent skills into Claude Code"

# Claude Code loads skills from ~/.claude/skills, not from ~/.agents/skills
mkdir -p ~/.claude/skills
for skill in ~/.dotfiles/files/agents/skills/*/; do
  [ -d "$skill" ] || continue
  name=$(basename "$skill")
  echo -ne "~/.claude/skills/$name ${GRAY}"

  if [ -e ~/.claude/skills/"$name" ] || [ -L ~/.claude/skills/"$name" ]; then
    echo -ne "already exists ${RED}✕${ORIGINAL_COLOR}"
  else
    # Relative target, matching the links the skills CLI creates
    ln -s "../../.agents/skills/$name" ~/.claude/skills/"$name"
    echo -ne "symlink has been created ${GREEN}✓${ORIGINAL_COLOR}"
  fi

  echo -e "${ORIGINAL_COLOR}"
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
