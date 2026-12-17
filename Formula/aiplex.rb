# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "1.8.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.8.0/aiplex_1.8.0_darwin_arm64.tar.gz"
      sha256 "b0528780bf85cd77b34eb8ef3608caca2dd987bd8597127f0e0d68d23c4beb23"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.8.0/aiplex_1.8.0_darwin_amd64.tar.gz"
      sha256 "22ce4ab6935291540d705d8a979263819c610c2bae446c4becaa8848c40e576d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.8.0/aiplex_1.8.0_linux_arm64.tar.gz"
      sha256 "b27ad0d3e73c43de35ea53c5ffa547837a8564121567f892b8570d2df349c21f"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.8.0/aiplex_1.8.0_linux_amd64.tar.gz"
      sha256 "40c4793d1c63e06a34f9d31a2ccd52ac2ce0bc611f45bd0070f2294ce63ae838"
    end
  end

  def install
    bin.install "aiplex"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
    generate_completions_from_executable(bin/"aiplex", "completion")
  end

  def caveats
    <<~EOS
      AIPlex ships as a single self-contained binary (`aiplex`), including the
      API server (`aiplex serve`), local mock stack (`aiplex dev`), embedded
      Console (`aiplex console`), and stdio MCP server (`aiplex mcp serve`).

      Quick start (no cloud account required):
        aiplex dev --detach
        eval "$(aiplex dev env)"
        aiplex dev try
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aiplex version")
    assert_match "Run the AIPlex API server", shell_output("#{bin}/aiplex serve --help")
  end
end
