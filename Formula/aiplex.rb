# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "1.5.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.5.0/aiplex_1.5.0_darwin_arm64.tar.gz"
      sha256 "90f8248a4d1b168e7e0359a942a084831966ee03d51697acd182fadd9dfaeb38"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.5.0/aiplex_1.5.0_darwin_amd64.tar.gz"
      sha256 "a062d128cad092f164dd71ac0755356d32e7b3b0597e4acc98f7eff2a61e7fd9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.5.0/aiplex_1.5.0_linux_arm64.tar.gz"
      sha256 "2aeffeb674e620a8e05f7ed603dc7bbb91c929a3f587cb7486f78f71790a6b0a"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.5.0/aiplex_1.5.0_linux_amd64.tar.gz"
      sha256 "c47cdb978ae558134fb9296bed88882aa5cdc3778272f491ad7290dc4b2fa11c"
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
