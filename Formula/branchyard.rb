# Generated from dist's archives and checksums by tools/homebrew_formula.py.
class Branchyard < Formula
  desc "Delegate coding work to agent harnesses on git branches"
  homepage "https://github.com/vamsiramakrishnan/branchyard"
  version "0.6.0"
  license "Apache-2.0"

  base = "https://github.com/vamsiramakrishnan/branchyard/releases/download/v0.6.0"
  target = if OS.mac?
    Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
  else
    Hardware::CPU.arm? ? "aarch64-unknown-linux-musl" : "x86_64-unknown-linux-musl"
  end
  checksums = {
    "aarch64-apple-darwin" => {"branchyard-cli" => "5438428131fa18708889fa11efcf9b5af00bce7450174ad4226289ffcd84546f", "branchyard-server" => "d3d78a71e065228f4c10e9d5a7237ce4c3137eb8bebf4a00fed26ad6112fbe41", "branchyard-bridge" => "3cb98366b7ac2e8b6452d24745baf758e7828c5737a711ee57fcebc57a29877d"},
    "x86_64-apple-darwin" => {"branchyard-cli" => "665d86f807a4db2b1782621d2f050d26061558cc811e9ad0f437d90118bb5415", "branchyard-server" => "bc6db0cb2169927ae222f26d2c711ed50ce4cdabaf76f5596f61dc1ef4c520eb", "branchyard-bridge" => "dcca6f57ba87dea99ded8c7529ce5292434bb5df13c928708f39d9ae5f723fb7"},
    "aarch64-unknown-linux-musl" => {"branchyard-cli" => "8a3b6a8f6abf610443947bca744be282f1ec494d4a1f0455a82e407c0be2a28d", "branchyard-server" => "fef632a3776c80c68223ba93377be36bdb6aa87ac64c190c39aedc8608704dfd", "branchyard-bridge" => "24e9ba5fb5330cab72ff430c3eb92dc6628bfa1a9a9cf810df3c702206afe95f"},
    "x86_64-unknown-linux-musl" => {"branchyard-cli" => "977680da2df9fd0e2043bd87800f69af18c75d81b331ee3b8ad118a856b54bfb", "branchyard-server" => "a3f5aef39b72543eea0725dd6ee30b946f5a743f915006b8f25a7cd90faf1586", "branchyard-bridge" => "ed800c9ece91432b0aeff2bfdc053b59417cc49efe95440d672d5708bb5ff1fd"}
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

  test do
    assert_match version.to_s, shell_output("#{bin}/by --version")
    system "git", "init", "-q", testpath/"repo"
    cd testpath/"repo" do
      assert_match(/no recipes/i, shell_output("#{bin}/by recipe list"))
    end
  end
end
