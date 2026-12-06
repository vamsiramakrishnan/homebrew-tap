# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Connect agents, models, tools and coding harnesses (single binary: CLI, API server, local dev stack, Console, MCP)"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "0.1.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.1.1/aiplex_0.1.1_darwin_arm64.tar.gz"
      sha256 "b4de438af87edc4346f089b93de0e5d5636cd0c82ee31549df15d04b5d402a9c"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.1.1/aiplex_0.1.1_darwin_amd64.tar.gz"
      sha256 "0daaad5e803ad289bc3d455704f9879b351ac5f855ceee036a5f774859c2232b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.1.1/aiplex_0.1.1_linux_arm64.tar.gz"
      sha256 "a2e478e06afb4babe88900c35be2ebc99a1eb43123cbab4095b4b6b982e63ff3"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v0.1.1/aiplex_0.1.1_linux_amd64.tar.gz"
      sha256 "35aa3a02084c14efdcc3f15ea536facac38c763f977d2338d5bbec384a3391be"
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
