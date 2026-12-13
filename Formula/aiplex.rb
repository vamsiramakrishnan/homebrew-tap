# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "1.2.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.2.1/aiplex_1.2.1_darwin_arm64.tar.gz"
      sha256 "4c3679d12dd1b49cfd179f6facce2fc96ddad52dc20b708889557b1d94b76ae0"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.2.1/aiplex_1.2.1_darwin_amd64.tar.gz"
      sha256 "fd6b899b2a212eada08d5e97459a9fffd3d1bc4d91f560466b4bc7b7005474a7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.2.1/aiplex_1.2.1_linux_arm64.tar.gz"
      sha256 "12211ebe21614e68c05661eccede2cae739db25445182d6e18dff8d6b33fe8ee"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.2.1/aiplex_1.2.1_linux_amd64.tar.gz"
      sha256 "37421489473696dcd347f0440bd972312a3bd17fd2f86b43d9c5c571c5cb5125"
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
