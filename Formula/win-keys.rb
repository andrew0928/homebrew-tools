class WinKeys < Formula
  desc "Keyboard shortcuts for macOS Spaces, Finder and screen locking"
  homepage "https://github.com/andrew0928/win-keys"
  url "https://github.com/andrew0928/win-keys/releases/download/v0.2.0/win-keys-v0.2.0-macos-arm64.tar.gz"
  sha256 "d204ac53c17853ef5d74a697328f607e269287ba7a3bec9b42d9056b14b06860"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "win-keys"
    doc.install "LICENSE", "RUST-LIBRARY-COPYRIGHT.html"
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
  end
end
