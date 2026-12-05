class BroglowAT152 < Formula
  desc "Desk traffic light and menu bar monitor for local coding-agent sessions"
  homepage "https://github.com/broglow/broglow"
  license "MIT"

  keg_only :versioned_formula

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/broglow/broglow/releases/download/v1.5.2/broglow-v1.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "df9dddcfa7be93029daee75ed7dfa4cb2f299d04bdf3744d170271996dce4bae"
    end
    on_intel do
      url "https://github.com/broglow/broglow/releases/download/v1.5.2/broglow-v1.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "f7a96425d1eb4f3011a046607d89013f25251220f9b1cd3101bb1da227b21fee"
    end
  end

  def install
    bin.install "bin/broglow"
    pkgshare.install "firmware"
    doc.install Dir["*.md"], "RUST-STANDARD-LIBRARY-COPYRIGHT.html"
  end

  def caveats
    <<~EOS
      Finish setup once (registers the coding-agent hooks, installs
      ~/Applications/BroGlow.app and starts it at login); repeat after upgrades:
        broglow install
      Update a lamp over USB with `broglow flash` or the app's Lamp details.
      Firmware images: #{pkgshare}/firmware
      Manual: https://broglow.github.io/broglow/docs/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/broglow --version")
  end
end
