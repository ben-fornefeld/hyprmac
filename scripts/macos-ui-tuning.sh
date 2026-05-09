#!/usr/bin/env bash
set -euo pipefail

AUDIT_ROOT="${XDG_CONFIG_HOME:-$HOME/.config}/macos-tiling/audit"

usage() {
  cat <<'EOF'
usage: macos-ui-tuning.sh <command>

  apply      Snapshot current defaults (per domain), apply fast-UI writes, restart Dock/Finder.
  revert     Restore the latest snapshot (or pass run id: revert 20260502-143022).
  list       Show snapshot runs under the audit directory.
  show       Print what "apply" changes (constants only; no writes).

Snapshots live in:
  ~/.config/macos-tiling/audit/run-<timestamp>/

Revert imports the exported plists from before "apply". If you changed the same domains
manually after apply, those changes are overwritten for keys stored in that plist.

Accessibility keys (reduceMotion) may require logging out to fully match System Settings.
EOF
}

ensure_macos() {
  if [[ "$(uname -s)" != "Darwin" ]]; then
    echo "macOS only"
    exit 1
  fi
}

export_domain_snapshot() {
  local domain=$1
  local out=$2
  if defaults export "$domain" "$out" 2>/dev/null; then
    return 0
  fi
  printf '%s\n' "$(date -u +"%Y-%m-%dT%H:%M:%SZ") defaults export failed for ${domain}" >"${out}.missing"
}

apply_writes() {
  defaults write com.apple.dock mineffect -string scale
  defaults write com.apple.dock expose-animation-duration -float 0
  defaults write com.apple.dock launchanim -bool false
  defaults write com.apple.dock mru-spaces -bool false
  defaults write com.apple.finder DisableAllAnimations -bool true
  defaults write NSGlobalDomain NSAutomaticWindowAnimationsEnabled -bool false
  if ! defaults write com.apple.universalaccess reduceMotion -int 1 2>/dev/null; then
    echo "note: could not set com.apple.universalaccess reduceMotion (toggle Reduce motion in System Settings if needed)."
  fi
}

write_manifest() {
  local dest=$1
  cat >"$dest" <<'MNF'
# applied defaults (audit)
# com.apple.dock
defaults write com.apple.dock mineffect -string scale
defaults write com.apple.dock expose-animation-duration -float 0
defaults write com.apple.dock launchanim -bool false
defaults write com.apple.dock mru-spaces -bool false
# com.apple.finder
defaults write com.apple.finder DisableAllAnimations -bool true
# NSGlobalDomain
defaults write NSGlobalDomain NSAutomaticWindowAnimationsEnabled -bool false
# com.apple.universalaccess (may fail on some OS builds)
defaults write com.apple.universalaccess reduceMotion -int 1
MNF
}

cmd_show() {
  write_manifest "/dev/stdout"
  exit 0
}

cmd_apply() {
  ensure_macos
  local id run_dir
  id="$(date +%Y%m%d-%H%M%S)"
  run_dir="$AUDIT_ROOT/run-$id"
  mkdir -p "$run_dir"

  local d
  for d in com.apple.dock com.apple.finder NSGlobalDomain com.apple.universalaccess; do
    export_domain_snapshot "$d" "$run_dir/${d}.before.plist"
  done

  apply_writes
  write_manifest "$run_dir/MANIFEST.txt"

  killall Dock 2>/dev/null || true
  killall Finder 2>/dev/null || true

  echo "snapshot: $run_dir"
  echo "revert with: $(basename "$0") revert $id"
}

cmd_list() {
  ensure_macos
  [[ -d "$AUDIT_ROOT" ]] || { echo "no audit dir yet"; exit 0; }
  ls -1 "$AUDIT_ROOT" 2>/dev/null | grep '^run-' || echo "no runs"
}

cmd_revert() {
  ensure_macos
  local target=${1:-}
  local run_dir

  if [[ -z "$target" ]]; then
    run_dir="$(ls -1d "$AUDIT_ROOT"/run-* 2>/dev/null | sort | tail -1)"
    if [[ -z "$run_dir" || ! -d "$run_dir" ]]; then
      echo "no snapshot to revert; run apply first"
      exit 1
    fi
  else
    run_dir="$AUDIT_ROOT/run-$target"
    if [[ ! -d "$run_dir" ]]; then
      echo "unknown run: $target (use: $0 list)"
      exit 1
    fi
  fi

  local f domain
  for f in "$run_dir"/*.before.plist; do
    [[ -e "$f" ]] || continue
    domain=$(basename "$f" .before.plist)
    if [[ -f "${f}.missing" ]]; then
      echo "skip $domain (snapshot export failed at apply time)"
      continue
    fi
    echo "import $domain <- $(basename "$f")"
    defaults import "$domain" "$f"
  done

  killall Dock 2>/dev/null || true
  killall Finder 2>/dev/null || true
  echo "reverted from $(basename "$run_dir")"
}

[[ "${1:-}" == "-h" || "${1:-}" == "--help" ]] && { usage; exit 0; }

case "${1:-}" in
  apply) cmd_apply ;;
  list) cmd_list ;;
  revert) cmd_revert "${2:-}" ;;
  show) cmd_show ;;
  "") usage; exit 0 ;;
  *) echo "unknown command: $1" >&2; usage >&2; exit 1 ;;
esac
