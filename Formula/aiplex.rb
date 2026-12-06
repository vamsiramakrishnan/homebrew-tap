# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.2.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.2.1/aiplex_0.2.1_darwin_arm64.tar.gz"
      sha256 "bdb82736a0bede2c20abd8cebb52b15d71d33c00eee51ace60f593cf9b49f556"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.2.1/aiplex_0.2.1_darwin_amd64.tar.gz"
      sha256 "7c0ea555e78e6459dfd57fd9cbf39560ec12776e800c8f49258521810f24b00b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.2.1/aiplex_0.2.1_linux_arm64.tar.gz"
      sha256 "833126d43a872c913fb9c092544b882216e4ca83697ced3842a66b85c91d761b"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.2.1/aiplex_0.2.1_linux_amd64.tar.gz"
      sha256 "d7ccf933beaeeed735b4d6c5e324d2e5d18350dd652c258af009e761a39b2022"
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
