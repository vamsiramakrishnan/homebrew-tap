# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "2.1.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.1.0/aiplex_2.1.0_darwin_arm64.tar.gz"
      sha256 "eabe649896c824825088205eafd5ceacbe6ef66fadf13bc91f4e13962b3d5cbe"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.1.0/aiplex_2.1.0_darwin_amd64.tar.gz"
      sha256 "6c982d8dd8c5c2c453a0ea542dc029570ed15381e9ff45f663a5872312c74561"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.1.0/aiplex_2.1.0_linux_arm64.tar.gz"
      sha256 "74ef45c435fc8c75767ffd36a8ec0aa7ef8fd265eb6d88b763c750740176a1b8"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.1.0/aiplex_2.1.0_linux_amd64.tar.gz"
      sha256 "6e961cc05b68b288b764f5e9b6c461d976d2de4babce3919821855855a0501a6"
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
