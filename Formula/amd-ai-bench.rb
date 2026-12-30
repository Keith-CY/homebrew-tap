class AmdAiBench < Formula
  desc "Local AI benchmark for AMD Radeon and Ryzen AI systems on Linux"
  homepage "https://arena.lapla.si/amd/"
  url "https://github.com/Keith-CY/amd-ai-bench/archive/refs/tags/v0.3.10.tar.gz"
  sha256 "96535e4dba3b1289c0638e2d514178a51060fafd34a8984d6e42d242223e532a"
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
