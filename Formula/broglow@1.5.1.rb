class BroglowAT151 < Formula
  desc "Desk traffic light and menu bar monitor for local coding-agent sessions"
  homepage "https://github.com/broglow/broglow"
  license "MIT"

  keg_only :versioned_formula

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/broglow/broglow/releases/download/v1.5.1/broglow-v1.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "9cf939dd84faf463f31127c5663bfd049ab1f656dc71920009f81b86532efb69"
    end
    on_intel do
      url "https://github.com/broglow/broglow/releases/download/v1.5.1/broglow-v1.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "47ffbfaf66a33acb71cd0c7885d4a0fb27e0d1a2e7276b6d5cc5007d14cfa1d1"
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
