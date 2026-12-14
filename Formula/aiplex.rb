# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "1.3.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.3.1/aiplex_1.3.1_darwin_arm64.tar.gz"
      sha256 "8dea72f76aa678182e38acbbbd430d3beb8ee2e6152eea4394e4d7ff822f0500"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.3.1/aiplex_1.3.1_darwin_amd64.tar.gz"
      sha256 "36cd66b7ba356bd66ef51684d34fe97717f3a69d7a6ab65df773373b8fcedcb0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.3.1/aiplex_1.3.1_linux_arm64.tar.gz"
      sha256 "ca96266f60e0817e7080142a657f559be4bd2c74ac9a59e445fba7bbf8e9588c"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.3.1/aiplex_1.3.1_linux_amd64.tar.gz"
      sha256 "87991b9811a11dff203daeb67bd0f7fa76f5d17a70a0a91a031f69a745012305"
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
