# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "2.3.3"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.3/aiplex_2.3.3_darwin_arm64.tar.gz"
      sha256 "0e167cc7864547be95fe0fcbc9bd4368eaa7fe9cb2e1e10560eba0a158768535"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.3/aiplex_2.3.3_darwin_amd64.tar.gz"
      sha256 "4373d732da83e1ce119f030590d743e9bda7c35e65f34edf91d12c76f2091f99"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.3/aiplex_2.3.3_linux_arm64.tar.gz"
      sha256 "dadc9b2511723d08a74a18d3afdd45659b88bf28cbf77858fd5d6a987039d960"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.3.3/aiplex_2.3.3_linux_amd64.tar.gz"
      sha256 "fa07d983f8813b7af367ad756a97645fa237d12a20c049c24eda02855c8163b5"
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
