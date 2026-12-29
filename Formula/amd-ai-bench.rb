class AmdAiBench < Formula
  desc "Local AI benchmark for AMD Radeon and Ryzen AI systems on Linux"
  homepage "https://ezcook.de/amd-ai-bench/"
  url "https://github.com/Keith-CY/amd-ai-bench/archive/refs/tags/v0.3.7.tar.gz"
  sha256 "5f5be272a0767dd25c575bda4bf7f58cee2b8dedb0f5dc2f01a5b243108315e5"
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
