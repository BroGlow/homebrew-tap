class BroglowAT142 < Formula
  desc "Desk traffic light and menu bar monitor for local coding-agent sessions"
  homepage "https://github.com/broglow/broglow"
  license "MIT"

  keg_only :versioned_formula

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/broglow/broglow/releases/download/v1.4.2/broglow-v1.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "25b460a6963f39e0be9e304372777908d17c5ec8522acb670a0c5d06433c34c0"
    end
    on_intel do
      url "https://github.com/broglow/broglow/releases/download/v1.4.2/broglow-v1.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "a0eb5106fe1c485a5a207dc106accc034f5c289ec0f2602a45083cff3e7c2717"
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
