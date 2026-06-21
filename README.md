# petal

code-server images for Kubernetes workspaces.

## Images

### `rust_atcoder`

Rust competitive programming workspace for AtCoder.

Included runtime:

- code-server
- Rust 1.70.0 via rustup, matching AtCoder's current Rust judge
- rust-analyzer, rustfmt, clippy, rust-src
- cargo-compete, cargo-edit, cargo-watch, bacon
- zsh with oh-my-zsh
- common CLI tools: git, curl, jq, ripgrep, fd, sed, grep, awk, find, less, tree, gcc, make, pkg-config, OpenSSL
- `/home/coder/atcoder-template` with the AtCoder 202301 Rust crate set and `Cargo.lock`, including `proconio =0.4.5`, `ac-library-rs =0.1.1`, `itertools =0.11.0`, `superslice =1.0.0`, `num =0.4.1`, `rand =0.8.5`, `regex =1.9.1`, `rustc-hash =1.1.0`

Included code-server extensions:

- `rust-lang.rust-analyzer`
- `tamasfe.even-better-toml`
- `serayuzgur.crates`
- `usernamehw.errorlens`
- `eamodio.gitlens`
- `mkhl.direnv`
- `jnoortheen.nix-ide`

## AtCoder workflow

Use `/home/coder/project` for contest work. The container seeds this directory with a Rust 1.70.0 / AtCoder 202301 `cargo compete` config when `compete.toml` does not exist.

```bash
cd /home/coder/project
cargo compete login atcoder
cargo compete new abc400
cd abc400
```

Edit `src/bin/a.rs`, `src/bin/b.rs`, and so on. Test and submit from the contest package directory:

```bash
cargo compete test a
cargo compete submit a
```

For another contest, go back to `/home/coder/project` and create it:

```bash
cd /home/coder/project
cargo compete new arc200
```

## Authentication

Set one of these environment variables from Kubernetes Secret:

- `CODE_SERVER_HASHED_PASSWORD`: preferred. Use an argon2 hash for code-server's `hashed-password`.
- `CODE_SERVER_PASSWORD`: acceptable for a small private cluster, but less ideal.
- `PASSWORD`: supported for compatibility.

Generate a hash:

```bash
echo -n "your-password" | npx argon2-cli -e
```

## Registry

The workflow publishes to GHCR by default:

```text
ghcr.io/<owner>/petal:rust_atcoder-<tag>
```

GHCR is the better default for this repository because GitHub Actions can push with `GITHUB_TOKEN` and no extra registry credential. Docker Hub is still fine when public discoverability or Docker Hub mirroring matters.
