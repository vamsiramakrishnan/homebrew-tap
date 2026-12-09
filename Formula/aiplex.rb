# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.3.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.3.1/aiplex_0.3.1_darwin_arm64.tar.gz"
      sha256 "935030e74048b68b6a58673b86d7fbed0cd8bbfe73f035f1eec187b940ff9f4c"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.3.1/aiplex_0.3.1_darwin_amd64.tar.gz"
      sha256 "b32456f3ef27477a79821f2300bd56b142cb9420b1cd004088cd60a9c3fd3e01"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.3.1/aiplex_0.3.1_linux_arm64.tar.gz"
      sha256 "74d68fea4e8b950f17f16d62bfb9fdba2f6a6513714d04b40d4b70cdda7bd003"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.3.1/aiplex_0.3.1_linux_amd64.tar.gz"
      sha256 "82d4a1398b3bb6a130060e838316714a04c4277ce4280350057cf56d156d7695"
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
