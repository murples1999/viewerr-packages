#!/usr/bin/env bash
# Install Viewerr Desktop through the system package manager, including its update feed.
set -euo pipefail

install_viewerr() {
  if [[ $(uname -s) != Linux || $(uname -m) != x86_64 ]]; then
    echo "Viewerr Desktop requires x86-64 Linux." >&2
    return 1
  fi
  local manager
  if command -v pacman >/dev/null; then manager=pacman
  elif command -v apt-get >/dev/null; then manager=apt
  elif command -v dnf >/dev/null; then manager=dnf
  elif command -v zypper >/dev/null; then manager=zypper
  else echo "Supported package managers: pacman, APT, DNF and Zypper." >&2; return 1
  fi

  local -a elevate=()
  if (( EUID != 0 )); then elevate=(sudo); fi
  local key_source=https://raw.githubusercontent.com/murples1999/viewerr-packages/6018b01a4d1643f3c710cd18238ed7976bdd8c8f
  local releases=https://github.com/murples1999/viewerr-packages/releases/latest/download
  local fingerprint=91A5F4629F6DD80EA8651AC4677895FC5453CBEB
  local digest=b6f430278f2d59781167ce9e4a5aa97f4bea9d1daecc5dfce3683b4ba4f6d36a
  work_dir=$(mktemp -d)
  trap 'rm -rf -- "$work_dir"' EXIT
  cd "$work_dir"
  curl --proto '=https' --proto-redir '=https' -fsSL "$key_source/viewerr.asc" -o viewerr.asc
  printf '%s  viewerr.asc\n' "$digest" | sha256sum --check --status || { echo "The Viewerr signing key did not pass verification." >&2; return 1; }
  printf 'Installing Viewerr Desktop and enabling its signed %s update repository.\n' "$manager"
  case "$manager" in
    pacman)
      "${elevate[@]}" pacman-key --init
      "${elevate[@]}" pacman-key --add viewerr.asc
      "${elevate[@]}" pacman-key --lsign-key "$fingerprint"
      # Preserve existing entries, including repositories loaded by an Include directive.
      "${elevate[@]}" flock /etc/pacman.conf bash -ec '
        repos=$(pacman-conf --repo-list)
        if ! grep -Fxq viewerr <<< "$repos"; then
          printf "\n[viewerr]\nSigLevel = Required DatabaseRequired\nServer = %s\n" "$1" >> /etc/pacman.conf
        fi
      ' bash "$releases"
      "${elevate[@]}" pacman -Syu --needed viewerr-desktop
      ;;
    apt)
      "${elevate[@]}" install -Dm644 viewerr.asc /etc/apt/keyrings/viewerr.asc
      printf 'Types: deb\nURIs: %s/\nSuites: ./\nArchitectures: amd64\nSigned-By: /etc/apt/keyrings/viewerr.asc\n' "$releases" > viewerr.sources
      "${elevate[@]}" install -Dm644 viewerr.sources /etc/apt/sources.list.d/viewerr.sources
      "${elevate[@]}" apt-get update
      "${elevate[@]}" apt-get install viewerr-desktop
      ;;
    dnf|zypper)
      local key=/etc/pki/rpm-gpg/RPM-GPG-KEY-viewerr repo_dir=/etc/yum.repos.d
      [[ $manager != zypper ]] || repo_dir=/etc/zypp/repos.d
      "${elevate[@]}" install -Dm644 viewerr.asc "$key"
      "${elevate[@]}" rpm --import "$key"
      printf '[viewerr]\nname=Viewerr Desktop\nbaseurl=https://murples1999.github.io/viewerr-packages/rpm\nenabled=1\nautorefresh=1\ngpgcheck=1\nrepo_gpgcheck=1\ngpgkey=file://%s\n' "$key" > viewerr.repo
      "${elevate[@]}" install -Dm644 viewerr.repo "$repo_dir/viewerr.repo"
      if [[ $manager == zypper ]]; then
        "${elevate[@]}" zypper refresh viewerr
        "${elevate[@]}" zypper install viewerr-desktop
      else
        "${elevate[@]}" dnf install viewerr-desktop
      fi
      ;;
  esac
  echo "Viewerr is installed. Open Viewerr from your applications menu."
}
install_viewerr
