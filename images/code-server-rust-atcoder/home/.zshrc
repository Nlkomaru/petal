# Path is also set by the image, but keep interactive shells predictable.
export PATH="$HOME/.cargo/bin:/nix/var/nix/profiles/default/bin:/usr/local/bin:/usr/bin:/bin:$PATH"
export LANG="${LANG:-C.UTF-8}"
export LC_ALL="${LC_ALL:-C.UTF-8}"
export CARGO_HOME="$HOME/.cargo"
export RUSTUP_HOME="$HOME/.rustup"

export ZSH="/nix/var/nix/profiles/default/share/oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git rust)

if [ -r "$ZSH/oh-my-zsh.sh" ]; then
  source "$ZSH/oh-my-zsh.sh"
fi

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

autoload -Uz compinit
compinit -d "$HOME/.zcompdump"
