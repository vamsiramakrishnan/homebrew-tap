# Generated from dist's archives and checksums by tools/homebrew_formula.py.
class Branchyard < Formula
  desc "Delegate coding work to agent harnesses on git branches"
  homepage "https://github.com/vamsiramakrishnan/branchyard"
  version "0.8.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/vamsiramakrishnan/branchyard/releases/download/v0.8.0"
  target = if OS.mac?
    Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
  else
    Hardware::CPU.arm? ? "aarch64-unknown-linux-musl" : "x86_64-unknown-linux-musl"
  end
  checksums = {
    "aarch64-apple-darwin" => {"branchyard-cli" => "6f9267936c4f442dd711e1d92e7bcebc1b10c3f3f18b11817c266558db55998a", "branchyard-server" => "c051a8bed30e6cecfc2d98daa1f0a50901c1b25b87b32d65c769ed4cba0366b3", "branchyard-bridge" => "c3701c4ce9f71f9e044c8e074832d701ba388ab0e039a815749eb246cc79440f"},
    "x86_64-apple-darwin" => {"branchyard-cli" => "3a698f6cb4cc8d6ba5e2060f890eebd9bc3d8284af64b2182184e5cb780e1b44", "branchyard-server" => "8d8d075e09dac03ceecf44188a7ad39902bc14204e0f88e0c07acf07ef508043", "branchyard-bridge" => "886af17773bebad9bbaceabd3c3e33a84b694ed7dd4bd1f6cf5664570d6e0344"},
    "aarch64-unknown-linux-musl" => {"branchyard-cli" => "76db8a2b0b93586f4fde535c9c653c4bd987f8973182fda92e308eb2ece5097e", "branchyard-server" => "296f123761ec4c5e7e5f537a446ab7a7310b5efdb74ac6cf95e898af722a2316", "branchyard-bridge" => "a15d5245fadf2a77bf09a515e4caf7a06e2c0789b440537e078ca49e71df4860"},
    "x86_64-unknown-linux-musl" => {"branchyard-cli" => "7293614f0872bd89231a91f5e751f0c99296da72d838e4e7dc5b3b70c7eae1a4", "branchyard-server" => "26aaded63805247f5829049e56094207b9cd5e8d699ea591e7a6daf8634a4d83", "branchyard-bridge" => "5f143a4954f5d67a092eb4cece4f9f3d5d188b193a5d5802fb7b3a227da97f02"}
  }
  url "#{base}/branchyard-cli-#{target}.tar.gz"
  sha256 checksums.fetch(target).fetch("branchyard-cli")
  ["branchyard-server", "branchyard-bridge"].each do |binary|
    resource binary do
      url "#{base}/#{binary}-#{target}.tar.gz"
      sha256 checksums.fetch(target).fetch(binary)
    end
  end

  depends_on "git"

  def install
    bin.install "by"
    resources.each { |binary| binary.stage { bin.install binary.name } }
    doc.install "README.md" if File.exist?("README.md")
    doc.install "THIRD_PARTY.md"
    (share/"branchyard").install "LICENSE", "licenses"
    generate_completions_from_executable(bin/"by", "completions")
    (man1/"by.1").write Utils.safe_popen_read(bin/"by", "man")
  end

  def caveats
    <<~EOS
      To configure a repository and install harness hooks, run:
        by setup --guided
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/by --version")
    assert_match version.to_s, shell_output("#{bin}/branchyard-server --version")
    assert_match version.to_s, shell_output("#{bin}/branchyard-bridge --version")
    system "git", "init", "-q", testpath/"repo"
    cd testpath/"repo" do
      assert_match(/no recipes/i, shell_output("#{bin}/by recipe list"))
    end
  end
end
