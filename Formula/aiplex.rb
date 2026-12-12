# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "1.0.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.0.0/aiplex_1.0.0_darwin_arm64.tar.gz"
      sha256 "20c9bf463ad68cad5c9279a5d80da64dc9ba61fdda924a0ed45b9f9b4679e641"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.0.0/aiplex_1.0.0_darwin_amd64.tar.gz"
      sha256 "826458aecc197ae5be9793767cf20c80d76efeb1dceb93fbbcc1d1ec1b07f090"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.0.0/aiplex_1.0.0_linux_arm64.tar.gz"
      sha256 "5d85112b10f6a9d9a1c2bbcbd96a6c5a12cd6531e100fb564b9be8c38ff98656"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.0.0/aiplex_1.0.0_linux_amd64.tar.gz"
      sha256 "9aaab2fc68666e392824f85f8d20a65a53e70f4838c6d9e17ad71b3c1e2da573"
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
