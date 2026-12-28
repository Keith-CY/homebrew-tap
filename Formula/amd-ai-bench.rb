class AmdAiBench < Formula
  desc "Local AI benchmark for AMD Radeon and Ryzen AI systems on Linux"
  homepage "https://ezcook.de/amd-ai-bench/"
  url "https://github.com/Keith-CY/amd-ai-bench/archive/refs/tags/v0.3.5.tar.gz"
  sha256 "792f19fa977619ec5cf46d7f7f13163b8d1ab6f2c997ecbe5420b7597ae25201"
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
