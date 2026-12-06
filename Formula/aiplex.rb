# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.1.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.1.0/aiplex_0.1.0_darwin_arm64.tar.gz"
      sha256 "9c67da27c32c060b1e8c42f1a01580cf61efadbd355f3454ca2712e6190cb276"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.1.0/aiplex_0.1.0_darwin_amd64.tar.gz"
      sha256 "27cf79ea69dac0c907b7fd39f16966bebfc33a8b14ef51709c4f7c3252fa0ad7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.1.0/aiplex_0.1.0_linux_arm64.tar.gz"
      sha256 "af22c87782566cd3044a31f77e3289cc6ad70ad0cc68fb24e8aa02f8946933cc"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.1.0/aiplex_0.1.0_linux_amd64.tar.gz"
      sha256 "9e79c3859f3c4e62d3547a8284a4c1eeae316edf9b6193f768114c9f33b6f4bb"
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
