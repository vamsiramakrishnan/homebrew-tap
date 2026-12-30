# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "2.4.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.4.0/aiplex_2.4.0_darwin_arm64.tar.gz"
      sha256 "1c67ebcce9fb3cae51ee01effb420cf355de58ab424158efc638ea80e93aaf21"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.4.0/aiplex_2.4.0_darwin_amd64.tar.gz"
      sha256 "ed80e95c5c70c139d0ceb7ed12c1817b81b7d779d138decbbdb5c92afff28294"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.4.0/aiplex_2.4.0_linux_arm64.tar.gz"
      sha256 "b5e6eab7c956d6ba3bd169dc004db23c22701824f309286499e19cf07dca1359"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.4.0/aiplex_2.4.0_linux_amd64.tar.gz"
      sha256 "a0e7ee7cffc71fa15a22d31fa22f0739f7c938c4e5b918d250d0e4f043a3733d"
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
