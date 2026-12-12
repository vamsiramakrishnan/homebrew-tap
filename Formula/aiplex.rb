# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "1.1.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.1.0/aiplex_1.1.0_darwin_arm64.tar.gz"
      sha256 "ee8d3885e7c08e784c4aec72350b5cf260b5569c72f880b59d79b9ef2f96e351"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.1.0/aiplex_1.1.0_darwin_amd64.tar.gz"
      sha256 "527aca5c85c9437427f897be7cc2964c0357a4946ac50b8f2b75a172eadd3d91"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.1.0/aiplex_1.1.0_linux_arm64.tar.gz"
      sha256 "1dbb6c008d59435360be8499771756e6628af8f213129d011be07b5dae804073"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.1.0/aiplex_1.1.0_linux_amd64.tar.gz"
      sha256 "d117c4eeda4738c24efc861cd65df33f0d6b2a581027ee98d3e3227da34753fa"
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
