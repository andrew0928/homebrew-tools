class WinKeys < Formula
  desc "Windows-style Finder and lock shortcuts for macOS"
  homepage "https://github.com/andrew0928/win-keys"
  url "https://github.com/andrew0928/win-keys/releases/download/v0.1.0/win-keys-v0.1.0-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "bea29f99810f20b84cb2950ae36779dca16e4fb5abf0920f7694e22d49d8d73c"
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
    assert_match "doctor", shell_output("#{bin}/win-keys --help")
  end
end
