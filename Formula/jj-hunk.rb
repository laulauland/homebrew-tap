class JjHunk < Formula
  desc "Programmatic hunk selection for jj"
  homepage "https://github.com/laulauland/jj-hunk"
  url "https://github.com/laulauland/jj-hunk/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "3e9d517b3b52fa91d5d6549cc605e7adcb29ad672ebac24e1cf28b2e8eac7e93"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/jj-hunk/releases/download/v0.5.0"
    sha256 arm64_sequoia: "7b04c65c807a251b5fb765420e37785496e74c248df1a4ca38614e7ca1bef0cf"
    sha256 x86_64_linux: "3f90f99260f8b3aa1bcc420f6e405547804ce8421259c7517221b584bc350c87"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "jj-hunk", shell_output("#{bin}/jj-hunk --help")
  end
end
