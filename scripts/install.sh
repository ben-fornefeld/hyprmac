#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# shellcheck source=lib/homebrew.sh
source "$ROOT/scripts/lib/homebrew.sh"

usage() {
  echo "usage: $(basename "$0") [--config-only]"
  echo "  default: install jq, yabai, skhd via Homebrew, deploy configs, start services"
  echo "  --config-only: copy configs only; restart yabai/skhd if installed"
  exit 0
}

CONFIG_ONLY=0
[[ "${1:-}" == "--help" || "${1:-}" == "-h" ]] && usage
[[ "${1:-}" == "--config-only" ]] && CONFIG_ONLY=1

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "macOS only"
  exit 1
fi

deploy_configs() {
  mkdir -p "$HOME/.config/yabai"
  cp "$ROOT/config/yabai/yabairc" "$HOME/.config/yabai/yabairc"
  cp "$ROOT/config/skhd/skhdrc" "$HOME/.skhdrc"
}

restart_services() {
  command -v yabai >/dev/null 2>&1 && { yabai --start-service 2>/dev/null || true; yabai --restart-service 2>/dev/null || true; }
  command -v skhd >/dev/null 2>&1 && { skhd --start-service 2>/dev/null || true; }
}

if [[ "$CONFIG_ONLY" -eq 1 ]]; then
  deploy_configs
  restart_services
  echo "Configs deployed to ~/.config/yabai/yabairc and ~/.skhdrc"
  exit 0
fi

brew_shellenv_if_present

if ! command -v brew >/dev/null 2>&1; then
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  brew_shellenv_if_present
fi

command -v brew >/dev/null 2>&1 || { echo "Homebrew required or use --config-only"; exit 1; }

brew update
brew tap koekeishiya/formulae

if ! brew install jq koekeishiya/formulae/yabai koekeishiya/formulae/skhd; then
  echo "Homebrew could not install jq, yabai, or skhd (see brew errors above)." >&2
  echo "Ensure Command Line Tools / Xcode allow builds, or install those formulae manually then re-run with --config-only." >&2
  exit 1
fi

deploy_configs

brew_refresh_shellenv
yabai --start-service 2>/dev/null || true
skhd --start-service 2>/dev/null || true
yabai --restart-service 2>/dev/null || true

echo ""
echo "Grant Accessibility to yabai and skhd (System Settings -> Privacy & Security)."
echo "Desktop & Dock: disable automatic Space rearranging."
echo ""
