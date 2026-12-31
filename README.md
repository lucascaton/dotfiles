# Lucas Caton's dotfiles

A selection of my dot-files that work on both **macOS** and **Linux**.

You may find some of them useful, but mostly they are here for me.

## Overview

This is designed to provide a reproducible, portable development environment that can be set up on
any new machine with a single command. It manages shell configuration, git settings, editor configs,
Homebrew packages, and custom CLI utilities.

## Editor settings

Settings and snippets for my editors of choice:

- [VS Code](https://github.com/lucascaton/dotfiles/tree/main/other_files/vscode)
- [Vim](https://github.com/lucascaton/vimfiles)

## Agent skills & instructions

`files/agents/` is symlinked to `~/.agents` and holds my global agent instructions
([`AGENTS.md`](files/agents/AGENTS.md), symlinked to `~/.gemini/AGENTS.md` and
`~/.codex/AGENTS.md` by `install.sh`; manually imported in `~/.claude/CLAUDE.md` via
`@~/.agents/AGENTS.md`) and agent skills:

- [`local-kanban`](files/agents/skills/local-kanban/SKILL.md): plans work as a local kanban board of
  numbered, standalone `_tasks/NNN.md` tasks, each a thin end-to-end slice implemented in a fresh
  agent session.
- [`promo-video-script`](files/agents/skills/promo-video-script/SKILL.md): analyzes an application's
  codebase, git history, and tests to produce a grounded promotional video voiceover script, visual
  sequence, and app screenshots.

Third-party skills are installed with the [`skills` CLI](https://www.skills.sh), which records them
in `files/agents/.skill-lock.json`. Their files are gitignored.

## Antigravity CLI

To enable the custom status line ([`bin/agy-statusline`](bin/agy-statusline)), run inside `agy`:

```text
/statusline ~/.dotfiles/bin/agy-statusline
```

## Repo structure

| Directory      | Description                                                                                                                                                                                          |
| :------------- | :--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `bin/`         | Custom CLI scripts added to `$PATH`                                                                                                                                                                  |
| `files/`       | Dotfiles symlinked to `~/.<name>`. Key files: `zshrc` (shell config with aliases), `gitconfig`, `p10k.zsh`, `tool-versions` ([asdf](https://asdf-vm.com/) version manager), `agents/` (global `AGENTS.md` and agent skills) |
| `other_files/` | macOS defaults script, Brewfile, iTerm2 themes, VS Code snippets, highlight theme                                                                                                                    |

## How to install

1. Install [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh)
1. Clone this repo: `git clone https://github.com/lucascaton/dotfiles.git ~/.dotfiles`
1. Run `~/.dotfiles/install.sh`

The installer will:

- Symlink each file in `files/` to `~/.<filename>` (backs up existing files as `~/.<filename>.bkp`)
- Link `files/agents/AGENTS.md` to `~/.gemini/AGENTS.md` and `~/.codex/AGENTS.md`
- Link each skill in `files/agents/skills/` into `~/.claude/skills/` so Claude Code loads it
- Install ZSH plugins
- Run macOS defaults configuration (interactive, with confirmation prompt)
- Install Homebrew packages from `other_files/Brewfile`

## Considerations

- The macOS defaults script (`other_files/macOS`) is idempotent: it checks current values, shows a
  summary, and asks for confirmation before applying changes
- Additional personal (private) configs are sourced from `~/projects/.personal_configs/` if the
  directory exists

## License

[MIT](https://opensource.org/licenses/MIT) - Copyright (c) Lucas Caton
