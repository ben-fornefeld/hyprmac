<div align="center">

# Hyprmac

**Hyprland-style tiling for macOS.** One command. Sensible defaults. No yak-shaving.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-macOS-000000?logo=apple&logoColor=white)](https://www.apple.com/macos)
[![Install: Homebrew](https://img.shields.io/badge/install-Homebrew-FBB040?logo=homebrew&logoColor=white)](https://brew.sh)
[![Powered by yabai](https://img.shields.io/badge/yabai-tiling-success)](https://github.com/koekeishiya/yabai)
[![Powered by skhd](https://img.shields.io/badge/skhd-hotkeys-success)](https://github.com/koekeishiya/skhd)
[![Shell](https://img.shields.io/badge/shell-bash-4EAA25?logo=gnubash&logoColor=white)](#)

</div>

---

## Demo

<!-- Replace with a hosted demo (e.g. drag-and-drop an .mp4 into a GitHub issue/PR and paste the asset URL here). -->

https://github.com/ben-fornefeld/hyprmac/assets/REPLACE_ME/demo.mp4

---

## Install

```bash
brew tap ben-fornefeld/hyprmac https://github.com/ben-fornefeld/hyprmac
brew install --HEAD hyprmac
hyprmac install
```

Then grant **Accessibility** to `yabai` and `skhd` in **System Settings → Privacy & Security**.

That's it — BSP tiling, vim-style focus, and ⌘1–⌘0 space switching are live.

## Usage

```bash
hyprmac install                 # full install (brew + configs + services)
hyprmac install --config-only   # redeploy configs after edits
hyprmac ui apply                # tune Dock / Finder / animations
hyprmac ui revert               # roll back UI tweaks
```

UI tuning state is kept under `~/.config/hyprmac/audit/`.

## Without Homebrew

```bash
git clone https://github.com/ben-fornefeld/hyprmac && cd hyprmac
./scripts/install.sh
```

## License

[MIT](LICENSE)
