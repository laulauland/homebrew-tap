class Pando < Formula
  desc "Isolated copy-on-write workspaces with native jj integration"
  homepage "https://github.com/laulauland/pando"
  url "https://github.com/laulauland/pando/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "c3f759dfab0ec3c0bf3c3a6dbe6eb86fa91666a386f9556c731c88235307337b"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/pando/releases/download/v0.3.1"
    sha256 arm64_sequoia: "7d4070e8ec9ba04a5ea399b99644e4d9afeab636aab583bb465a39ba5d86c25a"
    sha256 x86_64_linux: "759440d0172a377c6eeae861a2dcc6a3c80b574a9545bf8efbce27f0fe2f22ec"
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
