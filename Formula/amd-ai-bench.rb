class AmdAiBench < Formula
  desc "Local AI benchmark for AMD Radeon and Ryzen AI systems on Linux"
  homepage "https://arena.lapla.si/amd/"
  url "https://github.com/Keith-CY/amd-ai-bench/archive/refs/tags/v0.3.9.tar.gz"
  sha256 "793f55ea30e8f6e4aa5308257c180c776a7f2bb58f8dde6ee9acc08b9ed6bd30"
  license "MIT"
  head "https://github.com/Keith-CY/amd-ai-bench.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aab --version")
    assert_match "dashboard", shell_output("#{bin}/aab demo --help")
  end
end
