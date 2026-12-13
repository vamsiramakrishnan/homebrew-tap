# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "1.2.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.2.0/aiplex_1.2.0_darwin_arm64.tar.gz"
      sha256 "a62ce0b3d4a2f1cfbd35b18dc1af24f71898cd065c89a9b3ff1367fa088d9818"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.2.0/aiplex_1.2.0_darwin_amd64.tar.gz"
      sha256 "d8240a89ecce92166b8754753c76047a2e28786d7a91b289349c44cbd5723252"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.2.0/aiplex_1.2.0_linux_arm64.tar.gz"
      sha256 "ec172e776706d5e611ceae79a238253e7220e5ca25bba056313c1f5bc3679251"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.2.0/aiplex_1.2.0_linux_amd64.tar.gz"
      sha256 "d52cca9e566afda6fd0b19e58ce5465997af7203049782b6974279a8751891c3"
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
