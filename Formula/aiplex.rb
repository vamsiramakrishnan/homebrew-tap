# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.3.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.3.0/aiplex_0.3.0_darwin_arm64.tar.gz"
      sha256 "356a362b8bb530fe35c4ab6040c35c3c908c969e0fd8ef6959b2a0cb99d8d083"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.3.0/aiplex_0.3.0_darwin_amd64.tar.gz"
      sha256 "26ab1622e9af9bea4904f34f1ae096d8873ebaa6094c07532769331b467e3cfe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.3.0/aiplex_0.3.0_linux_arm64.tar.gz"
      sha256 "989d917d398b4de9662843c905e26b503bd8e9f97c05dc6f7f38a5c79220f197"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.3.0/aiplex_0.3.0_linux_amd64.tar.gz"
      sha256 "c68d06f38bbd41a10e243bfff7f453b8d1b026daf6ae12e988f2de4125597fcf"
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
