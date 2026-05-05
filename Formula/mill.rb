class Mill < Formula
  desc "A runtime for executing TypeScript programs that can spawn agents"
  homepage "https://github.com/laulauland/mill"
  url "https://github.com/laulauland/mill/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "164a306441cd32f776aa3205261d6de1fb2a04ac78ec49d886709f46520a7dd0"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/mill/releases/download/v0.2.0"
    sha256 arm64_sequoia: "bcae1a41cf9e8e273fc3a11f57d1aa93c7414777ade18f6188c9da6514025695"
    sha256 x86_64_linux: "cc1fcef29a2ec2e672e6035f5d8f6c30460e75bcf00d6d41cb5f13fcb0348999"
  end

  depends_on "bun" => :build

  def install
    system "bun", "install", "--frozen-lockfile"
    system "bun", "build", "--compile", "packages/cli/src/mill.ts", "--outfile", "mill", "--define", "__MILL_VERSION__=\"#{version}\""
    bin.install "mill"
  end

  test do
    assert_match "mill", shell_output("#{bin}/mill --help")
  end
end
