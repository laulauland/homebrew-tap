class JjHunk < Formula
  desc "Programmatic hunk selection for jj"
  homepage "https://github.com/laulauland/jj-hunk"
  url "https://github.com/laulauland/jj-hunk/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "e6ad21c4725d024a849e54557af3a8f5770ef872efb537dc72e69bbb7515c4d8"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/jj-hunk/releases/download/v0.4.0"
    sha256 arm64_sequoia: "037f3c89d56de8e85254f889c1c30cbcfe5fba4341a2e8b661edf0da7608ebca"
    sha256 x86_64_linux: "22bc5c2986e9a67e3b0280da86486d574fcebd3d6363c8d2a78b46d05150fece"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "jj-hunk", shell_output("#{bin}/jj-hunk --help")
  end
end
