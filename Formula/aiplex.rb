# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.6.2"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.6.2/aiplex_0.6.2_darwin_arm64.tar.gz"
      sha256 "ad3653dc9b46bd3defee10833b663c52212189470a1d4bf917e2914f4a84958a"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.6.2/aiplex_0.6.2_darwin_amd64.tar.gz"
      sha256 "69e1780dc682fb196b980f9dbdb1ed5dfe8e5282311f771c7dc2cb0414c25400"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.6.2/aiplex_0.6.2_linux_arm64.tar.gz"
      sha256 "576257bbcbf33904efe909540e586c190ec79b0a7d3e025f38702b7f13f7e310"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.6.2/aiplex_0.6.2_linux_amd64.tar.gz"
      sha256 "de38e75222d9161ca682782f2ff9091cb532d173209465f00b6b684a85a6fce7"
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
