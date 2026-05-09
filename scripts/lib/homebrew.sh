brew_shellenv_if_present() {
  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
}

brew_refresh_shellenv() {
  brew_shellenv_if_present
  if command -v brew >/dev/null 2>&1; then
    eval "$(brew shellenv)"
  fi
}
