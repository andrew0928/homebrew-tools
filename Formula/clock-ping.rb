class ClockPing < Formula
  desc "Measure a web server's clock offset using the HTTP Date header"
  homepage "https://github.com/andrew0928/WebServerClock"
  url "https://github.com/andrew0928/WebServerClock/releases/download/clock-ping-v0.2.1/clock-ping-v0.2.1-macos-arm64.tar.gz"
  version "0.2.1"
  sha256 "912fd00357085655e03ec2bd725617018c2db038e910681d7d684d9592fe7570"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "clock-ping"
    doc.install "THIRD-PARTY-NOTICES.txt", "RUST-LIBRARY-COPYRIGHT.html"
  end

  test do
    assert_equal "clock-ping 0.2.1", shell_output("#{bin}/clock-ping --version").strip
    assert_match "--min-step-ms", shell_output("#{bin}/clock-ping --help")
  end
end
