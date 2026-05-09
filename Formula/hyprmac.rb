class Hyprmac < Formula
  desc "Hyprland-style tiling for macOS: yabai + skhd installer and configs"
  homepage "https://github.com/ben-fornefeld/hyprmac"
  head "https://github.com/ben-fornefeld/hyprmac.git", branch: "main"
  license "MIT"

  depends_on "jq"

  def install
    pkgshare.install %w[config scripts]
    (bin/"hyprmac").write <<~SH
      #!/usr/bin/env bash
      exec /bin/bash "#{pkgshare}/scripts/hyprmac-entry.sh" "$@"
    SH
    (bin/"hyprmac").chmod 0555
  end

  def caveats
    <<~EOS
      Installs configs and a `hyprmac` helper; run `hyprmac install` to tap koekeishiya/formulae and install yabai + skhd via Homebrew.
    EOS
  end
end
