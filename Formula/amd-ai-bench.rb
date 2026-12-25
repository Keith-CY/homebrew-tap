class AmdAiBench < Formula
  desc "Local AI benchmark for AMD Radeon and Ryzen AI systems on Linux"
  homepage "https://ezcook.de/amd-ai-bench/"
  url "https://github.com/Keith-CY/amd-ai-bench/archive/refs/tags/v0.3.3.tar.gz"
  sha256 "339d893418dbf49414ed1d4c4b96219fe8f57817e9b873104be66e4a41ae7d6a"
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
