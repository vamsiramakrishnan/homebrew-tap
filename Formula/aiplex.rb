# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.7.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.7.0/aiplex_0.7.0_darwin_arm64.tar.gz"
      sha256 "13d0e3a17436316b2dda31eee26191760cf0cd5a123b881c4cd6c637a71946a7"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.7.0/aiplex_0.7.0_darwin_amd64.tar.gz"
      sha256 "222d0e5a41dea6bfbcb6868b87f7b6529018fee35962ba6dfd06a74f04a1f9b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.7.0/aiplex_0.7.0_linux_arm64.tar.gz"
      sha256 "9a4cabfc74bd972174bad2492610767741df6e8c8f6cca7a89c1ad8d42961ae6"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.7.0/aiplex_0.7.0_linux_amd64.tar.gz"
      sha256 "2d784990ad3ae066798f3a5679327c623da9af48e930def206dd017f3388c5ce"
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
