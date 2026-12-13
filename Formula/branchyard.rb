# Generated from dist's archives and checksums by tools/homebrew_formula.py.
class Branchyard < Formula
  desc "Delegate coding work to agent harnesses on git branches"
  homepage "https://github.com/vamsiramakrishnan/branchyard"
  version "0.9.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/vamsiramakrishnan/branchyard/releases/download/v0.9.0"
  target = if OS.mac?
    Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
  else
    Hardware::CPU.arm? ? "aarch64-unknown-linux-musl" : "x86_64-unknown-linux-musl"
  end
  checksums = {
    "aarch64-apple-darwin" => {"branchyard-cli" => "89f02e57c04f2c5f998bcc9c94dab6b8886d2e386b73129013c84e175d03baea", "branchyard-server" => "265f11c42f40860e02451c77ed2497d1a4888a6724a2715ad95ef56b471a7375", "branchyard-bridge" => "e4f356f316577da170ee7e301f22fa424ef871326ece425af99b070840ff57b6"},
    "x86_64-apple-darwin" => {"branchyard-cli" => "cd70c859860b896b79beca1ac077811cceb5aff2f39110402ffa7b860e21c9f5", "branchyard-server" => "517c702e2efadca48ce4c0d2da1bcc6879cf2ef9129fc3f7d0e1cbaa22443e4e", "branchyard-bridge" => "c3997959d528fd0e36f00ad34855cd1fc9f66072fb1e0a76bd90128c2388b36b"},
    "aarch64-unknown-linux-musl" => {"branchyard-cli" => "88f10735b0bba685b8b08de6ec1236f7183b65f8a3d8083223e385c409570b70", "branchyard-server" => "5a3cf57f806aec2c0eec0179b64452b133c99ed0a7308ad2efc56595cf275c9f", "branchyard-bridge" => "a63c811c41ba5a7ca67188753cbadd9c61ad4bcc6f0618316847898ea9ba181f"},
    "x86_64-unknown-linux-musl" => {"branchyard-cli" => "07a753d2b9677bf5e89cb65683c63f3cbbc923879733991ad8e1c4fc5dd75d23", "branchyard-server" => "0b0ec7f6355cef36898823f85e95940753d403f570a34b6ed78a3edb748d8841", "branchyard-bridge" => "b88bfeb57d45b0e7de034056f295fed149129260be457ffe65199ba88e0cb77a"}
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
