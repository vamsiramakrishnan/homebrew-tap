# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "1.3.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.3.0/aiplex_1.3.0_darwin_arm64.tar.gz"
      sha256 "770dc75f2f1a50a3c39f4e8433a57d913cac5cb01d927a516d7e474c2bf2a0cc"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.3.0/aiplex_1.3.0_darwin_amd64.tar.gz"
      sha256 "063febd7e2b3d932729ca7619311443508ed0e1a93e3e35ab52e6f29e9b53e30"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.3.0/aiplex_1.3.0_linux_arm64.tar.gz"
      sha256 "6dabce476eb5bf85e0ac5031c30188feb7951d5b48d14d36f0524f2eff46017d"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.3.0/aiplex_1.3.0_linux_amd64.tar.gz"
      sha256 "30e0720d2d9b9c726dbac375f98feac5f9675f9ecbb608daa409995e33b1a93d"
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
