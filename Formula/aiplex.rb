# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "1.6.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.6.0/aiplex_1.6.0_darwin_arm64.tar.gz"
      sha256 "d7622ef65762ff1baa2b982347a7887194a9b7239ef07118bc20cd384f9ac3f6"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.6.0/aiplex_1.6.0_darwin_amd64.tar.gz"
      sha256 "7e8abb7bc93798a7fb94204a7d34282701aa150e3889f9552415f735c371c571"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.6.0/aiplex_1.6.0_linux_arm64.tar.gz"
      sha256 "31bdf56f930970b7b54e9ae4c473652deec77c8aaa8695a50fe356d838f8facd"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.6.0/aiplex_1.6.0_linux_amd64.tar.gz"
      sha256 "ea98254e560724f0c77213f87f4c07095ad945fcb9a2d62e00c59dcf402e4210"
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
