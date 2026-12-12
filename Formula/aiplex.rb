# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.9.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.9.0/aiplex_0.9.0_darwin_arm64.tar.gz"
      sha256 "e583ce5754a28f9504360fe2fbff84160af5ddca880cfb9f77b0e448a2f381c7"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.9.0/aiplex_0.9.0_darwin_amd64.tar.gz"
      sha256 "f45381bc97be99a8a10eb422fbf6ed5d2e33993abb5e185c5777c20be8ae43df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.9.0/aiplex_0.9.0_linux_arm64.tar.gz"
      sha256 "b05762d772ced3126705fd6e24f52a3ffe38c56185f1fc3bfce43357c1037f08"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.9.0/aiplex_0.9.0_linux_amd64.tar.gz"
      sha256 "ee96a138cef971f68182d441adceb11338f2605214232055f9b0f008522b7892"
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
