# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "1.0.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.0.1/aiplex_1.0.1_darwin_arm64.tar.gz"
      sha256 "6bd2b9dccebb0ca5133b14b077f06070826221bd59793e6dd1114292645574c7"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.0.1/aiplex_1.0.1_darwin_amd64.tar.gz"
      sha256 "f0c37c092af65e13f8fee474ccd629ba3d62ee2abf2cd73d9504fe1852b7280f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.0.1/aiplex_1.0.1_linux_arm64.tar.gz"
      sha256 "4cb96398478ee57ef1d500a2b718136fc403a22b0637ebfc6b6f55b62890cd68"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.0.1/aiplex_1.0.1_linux_amd64.tar.gz"
      sha256 "eb14a00d7cfd998ab280f65e2c12ca2ac71496392f2da0bda8d58569e9be3aa7"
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
