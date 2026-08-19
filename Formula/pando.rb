class Pando < Formula
  desc "Isolated copy-on-write workspaces with native jj integration"
  homepage "https://github.com/laulauland/pando"
  url "https://github.com/laulauland/pando/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "5fe2a25781c38b74ee18d29f809391bb70edaa0787401eeea706504c820e299c"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/pando/releases/download/v0.5.0"
    sha256 arm64_sequoia: "dd187f46f5b60e25c75dc37265ef4b554ef1e42633c97d70ab411293b396acaa"
    sha256 x86_64_linux: "ce90aebe4df854f81bdda2e36ef4006e5987a319d37f1d5d94be4aebf86a0607"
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
