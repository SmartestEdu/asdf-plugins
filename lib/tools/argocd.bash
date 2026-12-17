#!/usr/bin/env bash

# argocd - Argo CD command-line tool
# Repository: https://github.com/argoproj/argo-cd

set -euo pipefail

readonly REPO="argoproj/argo-cd"

list_all_versions() {
  list_git_versions "https://github.com/${REPO}.git" '^v[0-9]+\.[0-9]+\.[0-9]+$' |
    sort_versions |
    tr '\n' ' '
}

get_download_url() {
  local version="$1"
  local os arch
  os="$(get_os)"
  arch="$(get_arch)"

  case "$arch" in
    amd64 | arm64) ;;
    *) error_exit "argocd does not support architecture: $arch" ;;
  esac

  echo "https://github.com/${REPO}/releases/download/v${version}/argocd-${os}-${arch}"
}

download_tool() {
  local install_type="$1"
  local version="$2"
  local download_path="$3"

  if [ "$install_type" != "version" ]; then
    error_exit "argocd only supports version installs"
  fi

  local url
  url="$(get_download_url "$version")"
  mkdir -p "$download_path/bin"
  download_file "$url" "$download_path/bin/argocd"
}

install_tool() {
  local download_path="$3"
  local install_path="$4"

  install_binary "$download_path/bin/argocd" "$install_path/bin/argocd" "argocd"
}
