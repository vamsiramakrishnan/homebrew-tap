# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.8.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.8.0/aiplex_0.8.0_darwin_arm64.tar.gz"
      sha256 "0cdba1739d787f38c4738e0e4ecddf88e418f27f5cff532959e71adba1341cc5"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.8.0/aiplex_0.8.0_darwin_amd64.tar.gz"
      sha256 "531069efbe1a0af309a6eeaa866ba0290723e1383e023dc46d3cd08522fb9e6c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.8.0/aiplex_0.8.0_linux_arm64.tar.gz"
      sha256 "e6d288b090fb82eafa3f2cc1882f9da4b8d302cf68e8f31d04284413844bcd22"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.8.0/aiplex_0.8.0_linux_amd64.tar.gz"
      sha256 "1b9162aa2e1cb8934271b782bba435e3c917e0fa64be24ea6268c896ca72c854"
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
