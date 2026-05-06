class Mill < Formula
  desc "A runtime for executing TypeScript programs that can spawn agents"
  homepage "https://github.com/laulauland/mill"
  url "https://github.com/laulauland/mill/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "116d9b6a0f0a5d19b3f237b69833171e783e438f61dfbe71cffbb5a6f8f5a485"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/mill/releases/download/v0.2.1"
    sha256 arm64_sequoia: "2de8edcd5c125608631fe4395ecf89b3e9eecb73902fb729dc74643b9c20cbc6"
    sha256 x86_64_linux: "d4e0859cdd09c5f62fb38f6743fbc1615402ef7fcd9c8ae3c878444830688518"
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
