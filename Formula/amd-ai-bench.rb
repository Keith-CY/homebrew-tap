class AmdAiBench < Formula
  desc "Local AI benchmark for AMD Radeon and Ryzen AI systems on Linux"
  homepage "https://arena.lapla.si/amd/"
  url "https://github.com/Keith-CY/amd-ai-bench/archive/refs/tags/v0.3.11.tar.gz"
  sha256 "d1723d9f13482c6fbc58884d8392a79a122246996795a591717868d11c873762"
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
