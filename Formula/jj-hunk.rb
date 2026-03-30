class JjHunk < Formula
  desc "Programmatic hunk selection for jj"
  homepage "https://github.com/laulauland/jj-hunk"
  url "https://github.com/laulauland/jj-hunk/archive/refs/tags/v0.3.3.tar.gz"
  sha256 "c5e9bffbf88ffcf1b6553f115be5c761258fc9438937e97d873e6d6e5d292453"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/jj-hunk/releases/download/v0.3.3"
    sha256 arm64_sequoia: "345d9e357775dc329ae3234d97c34d7fa0e8c37e03833ee7346432cbfbebc735"
    sha256 x86_64_linux: "a052bd86e9c4415ef56f264ffb013950f48502fd8714c77869c9a035d81bfef9"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "jj-hunk", shell_output("#{bin}/jj-hunk --help")
  end
end
