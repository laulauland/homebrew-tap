class Tandem < Formula
  desc "jj workspaces over the network — one server, many agents, real files"
  homepage "https://github.com/laulauland/tandem"
  url "https://github.com/laulauland/tandem/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "e834481d9f28d6e80ee8afcb421f037378011679525c93f6e12c842e8cdea870"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/tandem/releases/download/v0.4.0"
    sha256 arm64_sequoia: "5ac83eee474edd4ed97c1a4a019240a8e2d4d3e130e624cd666987a1ed95c3d7"
    sha256 x86_64_linux: "b82b99f1085c2c87a7a24254f77b21d3de62c677eaf7c722b374d87d471b0d35"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "tandem", shell_output("#{bin}/tandem --help")
  end
end
