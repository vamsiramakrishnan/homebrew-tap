# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.6.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.6.1/aiplex_0.6.1_darwin_arm64.tar.gz"
      sha256 "a38460ec2613520156d02c87f4e90e5e44179bdf2999b76b8eb938dd91bcb654"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.6.1/aiplex_0.6.1_darwin_amd64.tar.gz"
      sha256 "c9c4bb5469ed18cfee8c8e7c669c8ece0e6474e442a3ab20de8c0df79ef6e928"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.6.1/aiplex_0.6.1_linux_arm64.tar.gz"
      sha256 "8313ec059e206b31dd009892fe4d66bfdf3589f1d96b321f08b36a2fa50b38d2"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.6.1/aiplex_0.6.1_linux_amd64.tar.gz"
      sha256 "3ff23bdc6752d9d16f22fb8afc0e21a747abc591cd08100ae36b5a0d2d4671b1"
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
