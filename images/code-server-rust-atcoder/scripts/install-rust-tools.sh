#!/usr/bin/env bash
set -euo pipefail

cargo_compete_version="${1:?cargo-compete version is required}"
atcoder_rust_version="${2:?AtCoder rust version is required}"

export CARGO_NET_RETRY=10
export CARGO_HTTP_MULTIPLEXING=false
export CARGO_TARGET_DIR=/home/coder/.cargo-target

retry() {
  local attempt=1
  local max_attempts=5

  until "$@"; do
    if (( attempt >= max_attempts )); then
      return 1
    fi

    sleep "$((attempt * 10))"
    attempt="$((attempt + 1))"
  done
}

rustup set profile minimal
rustup toolchain install stable
rustup toolchain install "${atcoder_rust_version}"
rustup component add --toolchain stable rust-analyzer
rustup component add --toolchain "${atcoder_rust_version}" rustfmt clippy rust-src
rustup default stable

retry cargo install cargo-compete --locked --version "${cargo_compete_version}"
retry cargo install cargo-edit --locked --version 0.13.11
retry cargo install cargo-watch --locked --version 8.5.3
retry cargo install bacon --locked --version 3.23.0

rustup default "${atcoder_rust_version}"

rustup show
rustc --version
cargo compete --version
