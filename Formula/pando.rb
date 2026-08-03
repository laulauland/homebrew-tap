class Pando < Formula
  desc "Isolated copy-on-write workspaces with native jj integration"
  homepage "https://github.com/laulauland/pando"
  url "https://github.com/laulauland/pando/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "16901f95ecb5bcdffeb6a73140da6e7915b97d31b71778f2f933cef7ef5af01a"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/pando/releases/download/v0.4.0"
    sha256 arm64_sequoia: "049eacf1ddaa207fb35386f4716f3668b49d38a4b5e89780b1b0aaa41dc0079e"
    sha256 x86_64_linux: "b67a022bb7e6c242b896bbfe6687a7d55b8cd07770bc2077c7c12703fe235942"
  end

  on_linux do
    resource "boxlite-runtime" do
      url "https://github.com/boxlite-ai/boxlite/releases/download/v0.9.7/boxlite-runtime-v0.9.7-linux-x64-gnu.tar.gz", using: :nounzip
      sha256 "9ae495f55d363e6af04640ab55025ac80b4bf4762e38fa0b8ac80c7604e3148c"
    end
  end

  depends_on "rust" => :build

  def install
    args = std_cargo_args
    if OS.linux?
      ENV["BOXLITE_RUNTIME_URL"] = "file://#{resource("boxlite-runtime").cached_download}"
      args += ["--features", "microvm-boxlite"]
    end
    system "cargo", "install", *args
  end

  test do
    assert_match "pando", shell_output("#{bin}/pando --help")
    assert_match "pando", shell_output("#{bin}/pd --help")
    if OS.linux?
      assert_match "boxlite", shell_output("#{bin}/pando create --help")
    end
  end
end
