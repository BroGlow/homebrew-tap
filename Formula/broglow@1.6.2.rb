class BroglowAT162 < Formula
  desc "Desk traffic light and menu bar monitor for local coding-agent sessions"
  homepage "https://github.com/broglow/broglow"
  license "MIT"

  keg_only :versioned_formula

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/broglow/broglow/releases/download/v1.6.2/broglow-v1.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "cc6ed2569d62f274773a33d73d2b4aa92fd7bd2957336037d5513537bd3d4d06"
    end
    on_intel do
      url "https://github.com/broglow/broglow/releases/download/v1.6.2/broglow-v1.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "35b69aeb8129366d777f5ee6b05985dfcadfde5baa59572d95e394b1abe6f8f2"
    end
  end

  def install
    bin.install "bin/broglow"
    pkgshare.install "firmware"
    doc.install Dir["*.md"], "RUST-STANDARD-LIBRARY-COPYRIGHT.html"
  end

  def caveats
    <<~EOS
      Run this after installing or upgrading to configure detected agents,
      install ~/Applications/BroGlow.app and start it at login.
        "#{opt_bin}/broglow" install
      To update a lamp over USB, use Lamp details or this command.
        "#{opt_bin}/broglow" flash
      Firmware images: #{pkgshare}/firmware
      Manual: https://broglow.mahenzon.ru/docs/installation/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/broglow --version")
  end
end
