class Pando < Formula
  desc "Isolated copy-on-write workspaces with native jj integration"
  homepage "https://github.com/laulauland/pando"
  url "https://github.com/laulauland/pando/archive/refs/tags/v0.2.5.tar.gz"
  sha256 "f249a028fd04499e80c04c39aeb025c0dbef884bdcb9f17add09f6b4251d7835"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/pando/releases/download/v0.2.5"
    sha256 arm64_sequoia: "4ce643d8c270f09283294a14538f3756c61e4db8a8ff623e330d303b7f36d062"
    sha256 x86_64_linux: "1b4633b32f3916e2f934987c1d2d68c777015f64834b4614bb420bf84912a445"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "pando", shell_output("#{bin}/pando --help")
    assert_match "pando", shell_output("#{bin}/pd --help")
  end
end
