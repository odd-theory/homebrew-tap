class Throttle < Formula
  desc "Native macOS CLI for simulating constrained network conditions"
  homepage "https://github.com/odd-theory/throttle"
  url "https://github.com/odd-theory/throttle/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f83db5eba00168e4c172a9cf0b76aa2dba66ffc6a7943431f3b9c6deac812d04"
  license "MIT"

  depends_on xcode: ["16.0", :build]

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/throttle"
  end

  test do
    assert_match "WiFi", shell_output("#{bin}/throttle list")
  end
end
