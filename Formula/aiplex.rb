# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "2.3.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.1/aiplex_2.3.1_darwin_arm64.tar.gz"
      sha256 "63e1392ffb84b3bf62cb9ffa75acfa73e7509890df0f30591d1bc1dd49a890ac"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.1/aiplex_2.3.1_darwin_amd64.tar.gz"
      sha256 "41ae65cc8c586e9bc1b7c9e6b3bf3da6f94bbb85bc0773099c1464f3e56c7195"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.1/aiplex_2.3.1_linux_arm64.tar.gz"
      sha256 "c1d428ad6bf5cbc0a7c4ea27e5dfa3bcd5435c246b3bc90a0be689f0f5e2b1da"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.1/aiplex_2.3.1_linux_amd64.tar.gz"
      sha256 "daa9867de7f35c9e250b33d17d0053d7a2a59a80f6a5e03993ea36602f7bb6cb"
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
