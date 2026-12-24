class Tandem < Formula
  desc "Headless, self-hosted version control for agent swarms"
  homepage "https://github.com/laulauland/tandem"
  url "https://github.com/laulauland/tandem/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "91183a546c3022f5f133b5b947b613d377272611947bffaa5a2049a87725f568"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/tandem/releases/download/v0.6.0"
    sha256 arm64_sequoia: "ab86fe5acdfb7c9fde973353458cc6d11997ed65ffc020c275ae2968773874ba"
    sha256 x86_64_linux: "022c773ed67938e5e4e70b3f89cb1496ce1802afe85473af4b9b39a4eeb74074"
    sha256 arm64_linux: "0548458c60b15cdf3314369d382d077bf7b1112a86dbc496b54dd5d08ca4f8f7"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--bins", *std_cargo_args(path: "crates/cli")
  end

  test do
    assert_match "tandem", shell_output("#{bin}/tandem --help")
    assert_match "tandem", shell_output("#{bin}/td --help")
  end
end
