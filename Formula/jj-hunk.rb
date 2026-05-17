class JjHunk < Formula
  desc "Programmatic hunk selection for jj"
  homepage "https://github.com/laulauland/jj-hunk"
  url "https://github.com/laulauland/jj-hunk/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "2147daeafe3d6637c83f141bbc9388614e55f7eb9e0a0479dd0167c565e6777e"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/jj-hunk/releases/download/v0.4.1"
    sha256 arm64_sequoia: "512f4117d0a318b05c1c9d37e9f8c252f963981d76d666782bb82b24d378da15"
    sha256 x86_64_linux: "091071c9f0a346d307d4e7a6db9ce1f8c2eb3db5aabdd166e4ec594074f9cea2"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "jj-hunk", shell_output("#{bin}/jj-hunk --help")
  end
end
