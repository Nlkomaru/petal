#!/usr/bin/env bash
set -euo pipefail

cargo_compete_version="${1:?cargo-compete version is required}"
atcoder_rust_version="${2:?AtCoder rust version is required}"

rustup set profile minimal
rustup toolchain install stable
rustup toolchain install "${atcoder_rust_version}"
rustup component add --toolchain stable rust-analyzer
rustup component add --toolchain "${atcoder_rust_version}" rustfmt clippy rust-src
rustup default stable

cargo install cargo-compete --locked --version "${cargo_compete_version}"
cargo install cargo-edit --locked --version 0.13.11
cargo install cargo-watch --locked --version 8.5.3
cargo install bacon --locked --version 3.23.0

rustup default "${atcoder_rust_version}"

rustup show
rustc --version
cargo compete --version
