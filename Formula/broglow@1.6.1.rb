class BroglowAT161 < Formula
  desc "Desk traffic light and menu bar monitor for local coding-agent sessions"
  homepage "https://github.com/broglow/broglow"
  license "MIT"

  keg_only :versioned_formula

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/broglow/broglow/releases/download/v1.6.1/broglow-v1.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "99414280eb10c07c4e722ec0684e6a5b6ae3bf4a36bda9f0a2737c803aa1b2e1"
    end
    on_intel do
      url "https://github.com/broglow/broglow/releases/download/v1.6.1/broglow-v1.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "a5477fb19e300a666e704948674e0f77f8e99b8953ae96c3664d1eece15ceefc"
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
