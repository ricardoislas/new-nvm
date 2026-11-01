#!/bin/sh

rm -rf ~/.local/share/nvim &&
  rm -rf ~/.local/state/nvim &&
  rm -rf ~/.cache/nvim &&
  printf "\n✅ Neovim cache cleaned\n"
