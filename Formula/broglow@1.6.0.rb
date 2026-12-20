class BroglowAT160 < Formula
  desc "Desk traffic light and menu bar monitor for local coding-agent sessions"
  homepage "https://github.com/broglow/broglow"
  license "MIT"

  keg_only :versioned_formula

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/broglow/broglow/releases/download/v1.6.0/broglow-v1.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "e0c3fecd607638dc0b9f1c85381f3a46c9abac51e5a9c727ad63a54a0c290fee"
    end
    on_intel do
      url "https://github.com/broglow/broglow/releases/download/v1.6.0/broglow-v1.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "c10af67cab0401f39a78f677930c7f854f9c656661d3333c1bd5b31029b23102"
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
