# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "1.9.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.9.0/aiplex_1.9.0_darwin_arm64.tar.gz"
      sha256 "82091f279e2b43f0fe8ca48c97530459fb8bd0c6b913fae8b70d51535b57811e"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.9.0/aiplex_1.9.0_darwin_amd64.tar.gz"
      sha256 "84d5e8b37b412147e1bd4dbc2a9eba792fc6398040113e7e38f96e6ad0991540"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.9.0/aiplex_1.9.0_linux_arm64.tar.gz"
      sha256 "1d35ce63a0fd9a722ff5f2c543600362b9dcfc20a5ba8391d9d71ef4efc11258"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.9.0/aiplex_1.9.0_linux_amd64.tar.gz"
      sha256 "d2c10cbfe20c5ed8e7fa892d0d63423caebadc3c8df78a340aad46b3202614a2"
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
