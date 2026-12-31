# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "2.5.2"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.2/aiplex_2.5.2_darwin_arm64.tar.gz"
      sha256 "f4c6bfc765c484badf391aee9397e5cb594766d40d85bdaeeaaa7f803c55565d"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.2/aiplex_2.5.2_darwin_amd64.tar.gz"
      sha256 "04a5a69c60babb8018347178af6bd588e5c574840ce780f658bdbdb7b0a228b6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.2/aiplex_2.5.2_linux_arm64.tar.gz"
      sha256 "99523f3817f0c3f572e628f729a0f8a74569ab0365c94b1c78d901b2fac623f9"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.2/aiplex_2.5.2_linux_amd64.tar.gz"
      sha256 "0bfaec84f999eab28677015a06c4e7d211d2c3c19d68117c57ca7df42d62cd80"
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
