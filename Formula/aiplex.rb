# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "1.4.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.4.0/aiplex_1.4.0_darwin_arm64.tar.gz"
      sha256 "0842cbf07568fae529b5abe48db86eb221fa5e9388315dcad4a7c052dc5d9e2e"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.4.0/aiplex_1.4.0_darwin_amd64.tar.gz"
      sha256 "6a04250c60461cc8777c6b04f11eb67feb5947022fbf288a5b9d5d14e2d7423b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.4.0/aiplex_1.4.0_linux_arm64.tar.gz"
      sha256 "73cfd2e30d2a23584186d6e80e8f9d1e52563d271115fddd20743c32ab3735af"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v1.4.0/aiplex_1.4.0_linux_amd64.tar.gz"
      sha256 "b29027ae3d465439d7f99cc94dddbcfd368486982f47d33dc33ac33121533a62"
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
