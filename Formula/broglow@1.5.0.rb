class BroglowAT150 < Formula
  desc "Desk traffic light and menu bar monitor for local coding-agent sessions"
  homepage "https://github.com/broglow/broglow"
  license "MIT"

  keg_only :versioned_formula

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/broglow/broglow/releases/download/v1.5.0/broglow-v1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "f2ca9efec54980cd50ced0d767f3b5c181e6ca391877fb0d49694db4e8be186f"
    end
    on_intel do
      url "https://github.com/broglow/broglow/releases/download/v1.5.0/broglow-v1.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "9644a942b62e943c4554414a0b1b1f2b98135201bae6e1cfb85718f390cce6fb"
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
