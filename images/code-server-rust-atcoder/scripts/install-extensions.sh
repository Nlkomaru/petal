#!/usr/bin/env bash
set -euo pipefail

extensions=(
  rust-lang.rust-analyzer
  tamasfe.even-better-toml
  serayuzgur.crates
  usernamehw.errorlens
  eamodio.gitlens
  mkhl.direnv
  jnoortheen.nix-ide
)

for extension in "${extensions[@]}"; do
  code-server --extensions-dir "${HOME}/.local/share/code-server/extensions" --install-extension "${extension}"
done
