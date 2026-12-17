# syntax=docker/dockerfile:1.7

FROM nixos/nix:2.36.1

ARG CARGO_COMPETE_VERSION=0.10.7
ARG ATCODER_RUST_VERSION=1.70.0

ENV NIX_CONFIG="experimental-features = nix-command flakes" \
    HOME=/home/coder \
    USER=coder \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    CARGO_HOME=/home/coder/.cargo \
    RUSTUP_HOME=/home/coder/.rustup \
    PKG_CONFIG_PATH=/nix/var/nix/profiles/default/lib/pkgconfig:/nix/var/nix/profiles/default/share/pkgconfig \
    PATH=/home/coder/.cargo/bin:/nix/var/nix/profiles/default/bin:/usr/local/bin:/usr/bin:/bin

WORKDIR /tmp/build

RUN set -eux; \
    cp -L /etc/passwd /tmp/passwd; \
    cp -L /etc/group /tmp/group; \
    cp -L /etc/shadow /tmp/shadow; \
    rm -f /etc/passwd /etc/group /etc/shadow; \
    cp /tmp/passwd /etc/passwd; \
    cp /tmp/group /etc/group; \
    cp /tmp/shadow /etc/shadow; \
    chmod 0644 /etc/passwd /etc/group; \
    chmod 0600 /etc/shadow

COPY flake.nix flake.lock ./
RUN --mount=type=cache,target=/root/.cache/nix,sharing=locked \
    nix profile install --profile /nix/var/nix/profiles/default --priority 4 .#rust-atcoder && \
    nix-collect-garbage -d

RUN printf 'coder:x:1000:1000:coder:/home/coder:/nix/var/nix/profiles/default/bin/zsh\n' >> /etc/passwd && \
    printf 'coder:x:1000:\n' >> /etc/group && \
    printf 'coder:!:1::::::\n' >> /etc/shadow && \
    mkdir -p /home/coder/project /home/coder/.cargo /home/coder/.config/code-server/User /home/coder/.local/share/code-server/extensions && \
    chown -R coder:coder /home/coder

COPY images/code-server-rust-atcoder/scripts/entrypoint.sh /usr/local/bin/entrypoint.sh
COPY images/code-server-rust-atcoder/scripts/install-rust-tools.sh /usr/local/bin/install-rust-tools.sh
COPY images/code-server-rust-atcoder/scripts/install-extensions.sh /usr/local/bin/install-extensions.sh

RUN chmod +x /usr/local/bin/entrypoint.sh /usr/local/bin/install-rust-tools.sh /usr/local/bin/install-extensions.sh && \
    chown -R coder:coder /home/coder

USER coder
WORKDIR /home/coder/project

RUN --mount=type=cache,target=/home/coder/.cargo/registry,uid=1000,gid=1000,sharing=locked \
    --mount=type=cache,target=/home/coder/.cargo/git,uid=1000,gid=1000,sharing=locked \
    --mount=type=cache,target=/home/coder/.cargo-target,uid=1000,gid=1000,sharing=locked \
    install-rust-tools.sh "$CARGO_COMPETE_VERSION" "$ATCODER_RUST_VERSION" && \
    install-extensions.sh

COPY --chown=coder:coder images/code-server-rust-atcoder/home/ /home/coder/

RUN cargo fetch --locked --manifest-path "$HOME/atcoder-template/Cargo.toml"

EXPOSE 8080
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
