class MacosTiling < Formula
  desc "Installer and configs for yabai + skhd tiling on macOS"
  homepage "https://github.com/YOUR_GITHUB/macos-tiling"
  head "https://github.com/YOUR_GITHUB/macos-tiling.git", branch: "main"
  license "MIT"

  depends_on "jq"

  def install
    pkgshare.install %w[config scripts]
    (bin/"macos-tiling").write <<~SH
      #!/usr/bin/env bash
      exec /bin/bash "#{pkgshare}/scripts/macos-tiling-entry.sh" "$@"
    SH
    (bin/"macos-tiling").chmod 0555
  end

  def caveats
    <<~EOS
      Installs configs and a `macos-tiling` helper; run `macos-tiling install` to tap koekeishiya/formulae and install yabai + skhd via Homebrew.
    EOS
  end
end
