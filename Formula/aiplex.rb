# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "2.5.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.1/aiplex_2.5.1_darwin_arm64.tar.gz"
      sha256 "1c597c7eeab11cb616f41c1685e61c963ba7ba6039f0325d80a2b43ff3c97120"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.1/aiplex_2.5.1_darwin_amd64.tar.gz"
      sha256 "440f43a18f8f7fc734116b4760f4fce5883d18ac0578db17edea3516a3e9d1c3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.1/aiplex_2.5.1_linux_arm64.tar.gz"
      sha256 "b55d4d8d7dcc39a826ffb4ebc03fe46fb4a4a7616a16ef5e6ee844a246c3de87"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.1/aiplex_2.5.1_linux_amd64.tar.gz"
      sha256 "32b5df81500e6a8c60e55032704c5068daef7f42fc5a6318164025aa0ad83ca5"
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
