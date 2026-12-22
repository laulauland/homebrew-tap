class Tandem < Formula
  desc "Headless, self-hosted version control for agent swarms"
  homepage "https://github.com/laulauland/tandem"
  url "https://github.com/laulauland/tandem/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "2ab3b626ee9c0b2821dace3b29fc0577d4fa57141c1ec2beab59e46bfccd99eb"
  license "MIT"

  bottle do
    root_url "https://github.com/laulauland/tandem/releases/download/v0.5.0"
    sha256 arm64_sequoia: "0c64ca28582affb3c5b7b8ff4d5f267beeae8104d077ffe576d01b2ba771e343"
    sha256 x86_64_linux: "e0177d650ae2c417b5ed44218c2d359c7b28d46d57eb4e08c14135873341f845"
    sha256 arm64_linux: "f851c9e77104442faefba51950d10e26b69ac980d693b3493629158ab108d1a8"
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
