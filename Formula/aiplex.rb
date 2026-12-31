# Generated from release checksums.txt by tools/homebrew_formula.py.
class Aiplex < Formula
  desc "Route AI requests, set quotas across providers and track usage"
  homepage "https://github.com/vamsiramakrishnan/aiplex"
  version "2.5.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.0/aiplex_2.5.0_darwin_arm64.tar.gz"
      sha256 "dd84667c9c1e1d3f1a4e7d8efb16364823500b2e3b4b9698d1c4696b720e1142"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.0/aiplex_2.5.0_darwin_amd64.tar.gz"
      sha256 "ec11eccb55a72e530eb5a9353cd4ffe5e0e68eb22b7a2f5dea609943c2876650"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.0/aiplex_2.5.0_linux_arm64.tar.gz"
      sha256 "c55661516081c39ccbc44f64ef9f92848e10304d971a237c923a44ba79f0a431"
    else
      url "https://github.com/vamsiramakrishnan/aiplex/releases/download/v2.5.0/aiplex_2.5.0_linux_amd64.tar.gz"
      sha256 "cb94b2c8c0c314064c36dbbc459e011e3169fee877df5858150a7834c5d36660"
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
