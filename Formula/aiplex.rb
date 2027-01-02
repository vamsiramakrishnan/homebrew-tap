# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "2.5.3"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.3/aiplex_2.5.3_darwin_arm64.tar.gz"
      sha256 "04d74ac4500c7ea1d04329a418dc9b1c4db27878a15b85e9ce2f8fb0d75b0e9f"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.3/aiplex_2.5.3_darwin_amd64.tar.gz"
      sha256 "2ff922d45a0d2b2db2fdf6823ea71e8d45af9851af4895638569c3fe7fd2a126"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.3/aiplex_2.5.3_linux_arm64.tar.gz"
      sha256 "6f24a35a51d2d1ef82121c4f8ddf6b1b6243cc0d7bf726ade8d356eaab7ce7e0"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.3/aiplex_2.5.3_linux_amd64.tar.gz"
      sha256 "5e6501bd20a26b2f15f43d48d94b0c7b3a55660eef13300d8299edeb5d6ce370"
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
