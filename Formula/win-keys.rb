class WinKeys < Formula
  desc "Keyboard shortcuts for macOS Spaces, Finder and system controls"
  homepage "https://github.com/andrew0928/win-keys"
  url "https://github.com/andrew0928/win-keys/releases/download/v0.3.9/win-keys-v0.3.9-macos-arm64.tar.gz"
  sha256 "7bc7eea2d35e0b1c48683b100de1dccce94da26ab17f6fcf3680b3b29f99a153"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "win-keys"
    doc.install "LICENSE", "RUST-LIBRARY-COPYRIGHT.html", "THIRD-PARTY.txt"
  end

  service do
    run [opt_bin/"win-keys", "run"]
    keep_alive false
    error_log_path var/"log/win-keys.log"
  end

  test do
    assert_equal "win-keys #{version}", shell_output("#{bin}/win-keys --version").strip
    help = shell_output("#{bin}/win-keys --help")
    assert_match "doctor", help
    assert_match "monitors", help
    assert_match "Option+S", help
    assert_match "Option+I", help
    assert_match "Option+A", help
    assert_match "accessibility", shell_output("#{bin}/win-keys --skill")
    assert_match "Andrew Wu", shell_output("#{bin}/win-keys --skill author")
  end
end
