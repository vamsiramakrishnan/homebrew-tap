# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.5.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.5.0/aiplex_0.5.0_darwin_arm64.tar.gz"
      sha256 "75af30b101aa41a7a9fd8243ca32cee9961a0accccdf0d4ed797c5922c0fb16f"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.5.0/aiplex_0.5.0_darwin_amd64.tar.gz"
      sha256 "acbedb00e862dbdf4c56d60f1c226f229841f6498308efd293ed2b99a17f96dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.5.0/aiplex_0.5.0_linux_arm64.tar.gz"
      sha256 "0598536a778462956107571da168e3da6af69de917fc19d6cc5f5f0e39b25027"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.5.0/aiplex_0.5.0_linux_amd64.tar.gz"
      sha256 "1d8a661c45d5c85cfd7dee28976e66c9f1b99ec77ff86ca99ff8a812778178d7"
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
