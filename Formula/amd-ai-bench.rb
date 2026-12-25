class AmdAiBench < Formula
  desc "Local AI benchmark for AMD Radeon and Ryzen AI systems on Linux"
  homepage "https://ezcook.de/amd-ai-bench/"
  url "https://github.com/Keith-CY/amd-ai-bench/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "01653795be6893116a0c573657adf6890bd4c5aec536ec2e83d448b2640c4bed"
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
