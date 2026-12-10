# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.4.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.4.0/aiplex_0.4.0_darwin_arm64.tar.gz"
      sha256 "a015a0802a7aea52667d8c635b48fbe5192983006608ddbd35661780ba68241b"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.4.0/aiplex_0.4.0_darwin_amd64.tar.gz"
      sha256 "dd9ce2bcd2aacd90cfb535ed9bdcefae3008928ccd0cf84deacdf9fcacca2062"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.4.0/aiplex_0.4.0_linux_arm64.tar.gz"
      sha256 "be3082da9cba2493f83fd57cc3796e1c233d7a8cf9b1ed92032785cd08925d03"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.4.0/aiplex_0.4.0_linux_amd64.tar.gz"
      sha256 "f311753dc0c4999fb59e6b0e564c06e1e32f53b72c5cd6497e096fa1a4eddfe6"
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
