#!/usr/bin/env bash
modules=(zsh starship tmux vim cw bat claude atuin yazi)
for m in "${modules[@]}"; do stow --no-folding --target="$HOME" "$m"; done
