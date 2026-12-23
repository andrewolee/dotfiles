# Dotfiles

## Setup

1. Run `cd dotfiles`.

1. Run `chmod +x init`.

1. Run `./init`. This will configure the following:

    - [Neovim](https://github.com/neovim/neovim/wiki/Installing-Neovim)

    - [Tmux](https://github.com/tmux/tmux/wiki/Installing)

    - Git

    - Claude Code (global `CLAUDE.md`)

    - Zsh and Bash (machine-specific settings go in `~/.zshrc.local` or `~/.bashrc.local`)

    Tools that aren't installed are skipped.

## Docs

- [Remote access (Tailscale + SSH)](docs/remote-access.md)
