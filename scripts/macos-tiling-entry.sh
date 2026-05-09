#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"

usage() {
  cat <<'EOF'
usage: macos-tiling <command> [args…]

Commands:
  install [--config-only]          Install jq, yabai, skhd via Homebrew; deploy configs; start services
  ui <apply|revert|list|show> …   UI tuning (Dock/Finder/animations)

EOF
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

if [[ -z "${1:-}" ]]; then
  usage >&2
  exit 1
fi

cmd=$1
shift

case "$cmd" in
  install) exec /bin/bash "$ROOT/scripts/install.sh" "$@" ;;
  ui) exec /bin/bash "$ROOT/scripts/macos-ui-tuning.sh" "$@" ;;
  *)
    echo "macos-tiling: unknown command: $cmd" >&2
    usage >&2
    exit 1
    ;;
esac
