#!/usr/bin/env bash
set -euo pipefail

mkdir -p "${HOME}/.config/code-server" "${HOME}/.local/share/code-server" "${HOME}/project"

if [[ ! -e "${HOME}/project/compete.toml" ]]; then
  cp "${HOME}/atcoder-template/compete.toml" "${HOME}/project/compete.toml"
  cp "${HOME}/atcoder-template/template-cargo-lock.toml" "${HOME}/project/template-cargo-lock.toml"
  mkdir -p "${HOME}/project/.cargo"
  cp "${HOME}/atcoder-template/.cargo/config.toml" "${HOME}/project/.cargo/config.toml"
fi

quote_yaml() {
  local value="${1}"
  printf "'%s'" "${value//\'/\'\'}"
}

config="${HOME}/.config/code-server/config.yaml"
auth="${CODE_SERVER_AUTH:-password}"

{
  echo "bind-addr: 0.0.0.0:8080"
  echo "auth: ${auth}"
  if [[ "${auth}" == "password" ]]; then
    if [[ -n "${CODE_SERVER_HASHED_PASSWORD:-}" ]]; then
      printf "hashed-password: "
      quote_yaml "${CODE_SERVER_HASHED_PASSWORD}"
      printf "\n"
    elif [[ -n "${CODE_SERVER_PASSWORD:-}" ]]; then
      printf "password: "
      quote_yaml "${CODE_SERVER_PASSWORD}"
      printf "\n"
    elif [[ -n "${PASSWORD:-}" ]]; then
      printf "password: "
      quote_yaml "${PASSWORD}"
      printf "\n"
    else
      echo "CODE_SERVER_PASSWORD, CODE_SERVER_HASHED_PASSWORD, or PASSWORD must be set when CODE_SERVER_AUTH=password" >&2
      exit 1
    fi
  fi
  echo "cert: false"
} > "${config}"

chmod 600 "${config}"

exec code-server \
  --config "${config}" \
  --disable-telemetry \
  --extensions-dir "${HOME}/.local/share/code-server/extensions" \
  --user-data-dir "${HOME}/.local/share/code-server" \
  "${CODE_SERVER_WORKSPACE:-${HOME}/project}"
