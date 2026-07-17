class Pando < Formula
  desc "Isolated copy-on-write workspaces with native jj integration"
  homepage "https://github.com/laulauland/pando"
  url "https://github.com/laulauland/pando/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "50f458b33120f46566ab928482e7c866c617cbfa69e242e10aea458bda3cd2e9"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/pando/releases/download/v0.3.0"
    sha256 arm64_sequoia: "3b81b5810ae65a80a01db643c09a7e9fb4dc0388676a9855746f86078f6c7fa0"
    sha256 x86_64_linux: "8db3946756161052a62c41f5b7a758e5a0b7fdd85248cbef1b2995c457cd5005"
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
