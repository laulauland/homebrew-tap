class Pando < Formula
  desc "Isolated copy-on-write workspaces with native jj integration"
  homepage "https://github.com/laulauland/pando"
  url "https://github.com/laulauland/pando/archive/refs/tags/v0.2.4.tar.gz"
  sha256 "26f45add0a1c253cb55b290376a1ffe11211fe28965746f77716020fa39d0c28"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/pando/releases/download/v0.2.4"
    sha256 arm64_sequoia: "39d45b19bc9f480875f22884e5fc53f495dec7051a51690b48fab8435185c492"
    sha256 x86_64_linux: "181902f2f2bc69af8828f02568b7901056a75f165a4059a0a3daf1f8e2e4c6c8"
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
