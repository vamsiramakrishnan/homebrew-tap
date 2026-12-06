# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.2.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.2.0/aiplex_0.2.0_darwin_arm64.tar.gz"
      sha256 "6d2a1e9723fddffadb0e692a175c15c5e36ea55b7e6ebc7dda4470259445e180"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.2.0/aiplex_0.2.0_darwin_amd64.tar.gz"
      sha256 "ac958d200de5f9a149bb9a2b94a7327670fcd8ef9719800b109dcd5f97181290"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.2.0/aiplex_0.2.0_linux_arm64.tar.gz"
      sha256 "fae999dd7850ef9ee6b882f980c9eadbc16e67a6ff1c5832ec7167711614c29f"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.2.0/aiplex_0.2.0_linux_amd64.tar.gz"
      sha256 "a889d7362f220e2feb601f5f4edfc46673db25bf67430f6a9a5afd5c172f1595"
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
