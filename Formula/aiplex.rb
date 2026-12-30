# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "2.4.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.4.1/aiplex_2.4.1_darwin_arm64.tar.gz"
      sha256 "8491467d58656b9bd897b1efb5abf57ae67e7184bed8e743514f6b8289b2c3ed"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.4.1/aiplex_2.4.1_darwin_amd64.tar.gz"
      sha256 "d6697320a446f995f1517625976976001ac08124b75bdecfb367dcc7c98efcf2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.4.1/aiplex_2.4.1_linux_arm64.tar.gz"
      sha256 "05fdfa0fb1ab978f0bfba6d85938d4a8985f280102bed4515501da6e51900ca2"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.4.1/aiplex_2.4.1_linux_amd64.tar.gz"
      sha256 "d153e14d95c1964c5b06c5b9709abf2961f0fdf486a390ff48df650c76a8bc4a"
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
