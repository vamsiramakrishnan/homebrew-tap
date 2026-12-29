# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "2.3.2"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.2/aiplex_2.3.2_darwin_arm64.tar.gz"
      sha256 "a6789b1426782d2eada03218ffca1996929f87af6d8894da3069aa7f3d7f6810"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.2/aiplex_2.3.2_darwin_amd64.tar.gz"
      sha256 "7fd581daf34e7353c10b17c30d874d1e681a3980728c348c5e9ba066ff69d248"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.2/aiplex_2.3.2_linux_arm64.tar.gz"
      sha256 "a77f5f2dc676cd277a0bbda551ad7333ec5f5b6037d0b8f3361823381c7df2da"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.2/aiplex_2.3.2_linux_amd64.tar.gz"
      sha256 "48b5a8ba5266821582b266e5d1033b040bc90c52944332f081c7cb3a928cc798"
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
