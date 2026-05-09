# macos-tiling

Portable **yabai** + **skhd** setup (BSP tiling, vim-style focus, ⌘1–⌘0 space focus). Configs live under `config/`.

## Requirements

- macOS with [Homebrew](https://brew.sh) (the installer can bootstrap Homebrew).
- **Accessibility** enabled for **yabai** and **skhd** after install.

## Install (Homebrew)

Replace `YOUR_GITHUB` in `Formula/macos-tiling.rb` with your repo slug, then:

```bash
brew tap koekeishiya/formulae
brew install --HEAD ./Formula/macos-tiling.rb
macos-tiling install
```

After you publish the repo, others can use a tap that points at this repository:

```bash
brew tap YOUR_GITHUB/macos-tiling https://github.com/YOUR_GITHUB/macos-tiling
brew install macos-tiling --HEAD
macos-tiling install
```

`macos-tiling install` runs `brew tap koekeishiya/formulae` and installs **jq**, **yabai**, and **skhd** via Homebrew, copies configs, and starts services.

```bash
macos-tiling install --config-only
```

### Without the formula (clone)

```bash
brew tap koekeishiya/formulae
chmod +x scripts/install.sh
./scripts/install.sh
```

Re-run after editing configs:

```bash
./scripts/install.sh --config-only
```

If Homebrew cannot build **yabai** / **skhd**, fix the Xcode / CLT issue brew reports or install those formulae manually, then:

```bash
macos-tiling install --config-only
```

## UI tuning (animations / Dock / Finder)

```bash
macos-tiling ui show
macos-tiling ui apply
macos-tiling ui list
macos-tiling ui revert
macos-tiling ui revert 20260502-120000
```

From a clone, `./scripts/macos-ui-tuning.sh` accepts the same arguments.

State lives under `~/.config/macos-tiling/audit/run-<timestamp>/`.

## Layout

```
Formula/
  macos-tiling.rb   # brew tap / local install
config/
  yabai/yabairc
  skhd/skhdrc
scripts/
  macos-tiling-entry.sh   # invoked by brew binary `macos-tiling`
  lib/homebrew.sh
  install.sh
  macos-ui-tuning.sh
```
