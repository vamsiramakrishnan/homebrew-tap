# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.6.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.6.0/aiplex_0.6.0_darwin_arm64.tar.gz"
      sha256 "8bcb97cb732fd11ed9abf05834b518c67c9920df17cfc7cc2a028920a42b5c37"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.6.0/aiplex_0.6.0_darwin_amd64.tar.gz"
      sha256 "074b208ee66ab2d2bac5899c2e85fba80f0cf8eef08e4b5f4ba5b2a50702cf8d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.6.0/aiplex_0.6.0_linux_arm64.tar.gz"
      sha256 "fe638bf62f3380ff26a445a274dd9f33babca3347cf139ac944ed2c91d10ec48"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.6.0/aiplex_0.6.0_linux_amd64.tar.gz"
      sha256 "ced1c6e1bc75556e61d49bb14361867e37244ade3ced563ee9c0c6e44267f296"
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
