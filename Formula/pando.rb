class Pando < Formula
  desc "Isolated copy-on-write workspaces with native jj integration"
  homepage "https://github.com/laulauland/pando"
  url "https://github.com/laulauland/pando/archive/refs/tags/v0.2.6.tar.gz"
  sha256 "33d35b923247162aa8e8ff29e763a1cf570ed05e9f3cd4c33f17e2fd70aaef4c"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/pando/releases/download/v0.2.6"
    sha256 arm64_sequoia: "1acc8fab6df50a96cbf163ff50e25aec5fb1070a963871c86e82d36b9561125c"
    sha256 x86_64_linux: "7441814b944e3ecf313513075b05a0213d0f619f4f1f085fb2c556b49114dba2"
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
