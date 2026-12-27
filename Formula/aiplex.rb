# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "2.3.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.0/aiplex_2.3.0_darwin_arm64.tar.gz"
      sha256 "f5ed63fe17af669dbe13c8020a82fcac24f8ff7c03b5ec31641f668a49ce4da0"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.0/aiplex_2.3.0_darwin_amd64.tar.gz"
      sha256 "7dd419978ff8c9e43aad57b99b57c3dbc2f65f73591df7cb769e8e3e8ee5577b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.0/aiplex_2.3.0_linux_arm64.tar.gz"
      sha256 "599af9531e610d706c421d9981a9a5e7e09bbcb008a34628e303e2f045a70830"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.0/aiplex_2.3.0_linux_amd64.tar.gz"
      sha256 "45aa315b24fe8ac77b98835454b25c2c8d16de70b330d98045e4ff04fd13e72c"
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
