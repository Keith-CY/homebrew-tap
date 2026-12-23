class AmdAiBench < Formula
  desc "Local AI benchmark for AMD Radeon and Ryzen AI systems on Linux"
  homepage "https://ezcook.de/amd-ai-bench/"
  url "https://github.com/Keith-CY/amd-ai-bench/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "a2fefd79fcc617fa09c48820746c2a83d93fc0bc6ea7a63c602e5a6f78761b44"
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
