# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "2.0.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.0.0/aiplex_2.0.0_darwin_arm64.tar.gz"
      sha256 "ad2acc35cc83de784fc13d0f0397e75235b925a9022fcb04f3930b3f3569a750"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.0.0/aiplex_2.0.0_darwin_amd64.tar.gz"
      sha256 "c251d69a07a06545a73879e32b0dbe0a2509fb5f78af005bfced1698b6123cc2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.0.0/aiplex_2.0.0_linux_arm64.tar.gz"
      sha256 "e6dcca2d71e934e8fc61247609980aa57706f0e4b136997b452f974d22d419f2"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.0.0/aiplex_2.0.0_linux_amd64.tar.gz"
      sha256 "044417629c84a06e8475a40c407fb93c4f88d6113c42f6ea6f8ba091f7a36a03"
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
