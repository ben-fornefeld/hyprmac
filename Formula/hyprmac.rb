class Hyprmac < Formula
  desc "Hyprland-style tiling for macOS: yabai + skhd installer and configs"
  homepage "https://github.com/ben-fornefeld/hyprmac"
  head "https://github.com/ben-fornefeld/hyprmac.git", branch: "main"
  license "MIT"

  depends_on "jq"
  depends_on "koekeishiya/formulae/skhd"
  depends_on "koekeishiya/formulae/yabai"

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
      yabai and skhd were installed as Homebrew dependencies. Finish the
      setup with:

        hyprmac install

      to deploy configs and start the services. Then grant Accessibility to
      yabai and skhd in System Settings → Privacy & Security.
    EOS
  end
end
