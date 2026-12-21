# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "2.2.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.2.0/aiplex_2.2.0_darwin_arm64.tar.gz"
      sha256 "01f4357c14f0187d40ea912f08e0129d7614b381839dee5a247ea726fa6c8783"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.2.0/aiplex_2.2.0_darwin_amd64.tar.gz"
      sha256 "2773722bf3e84478a5471d59d5a12610a3547f661d826befcfeb7d0b3f63f028"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.2.0/aiplex_2.2.0_linux_arm64.tar.gz"
      sha256 "d24ad753ce6965a64078f854401dff30aff43e7272291f4427d74bdf14557f86"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.2.0/aiplex_2.2.0_linux_amd64.tar.gz"
      sha256 "ffabecec4e53bdf6c88b60aa70388b50e95be85a0dba408d69ab9a5b83fc4874"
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
