class JjHunk < Formula
  desc "Programmatic hunk selection for jj"
  homepage "https://github.com/laulauland/jj-hunk"
  url "https://github.com/laulauland/jj-hunk/archive/refs/tags/v0.5.1.tar.gz"
  sha256 "03d9d2c86a7c607efce4e1b2a936de607a61830069af6ae3147595c1d2688fdf"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/jj-hunk/releases/download/v0.5.1"
    sha256 arm64_sequoia: "d250b8b60fd64634cf62f3593d4240ecadb0bd9bb5cb010b14651e1fd4f49fa4"
    sha256 x86_64_linux: "c4dfc680800698699f5df7182b639dd751556ba94abb0d97bbf019a69ca23a0e"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "jj-hunk", shell_output("#{bin}/jj-hunk --help")
  end
end
