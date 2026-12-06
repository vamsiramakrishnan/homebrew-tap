# Generated from dist's archives and checksums by tools/homebrew_formula.py.
class Branchyard < Formula
  desc "Delegate coding work to agent harnesses on git branches"
  homepage "https://github.com/vamsiramakrishnan/branchyard"
  version "0.6.3"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/vamsiramakrishnan/branchyard/releases/download/v0.6.3"
  target = if OS.mac?
    Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
  else
    Hardware::CPU.arm? ? "aarch64-unknown-linux-musl" : "x86_64-unknown-linux-musl"
  end
  checksums = {
    "aarch64-apple-darwin" => {"branchyard-cli" => "0887959f959ab4a881390e6eeb3b1a6073cf971858cc101878005e7e01a7dfa6", "branchyard-server" => "1c03776c2997bffbe3e053e57b23188f1076e79fdfd8091340169354d925aa43", "branchyard-bridge" => "167a682a6cd2010fda30fab4fa21ff4eb5a56ff83bdab87167f436736f2b4ea2"},
    "x86_64-apple-darwin" => {"branchyard-cli" => "914b1648fcfba11640a53cd33bbcf9d29552423a9d6c34100a440c6fdc1d4bea", "branchyard-server" => "7e9bcbc31244ed22422dfab4349e30e827c948d5fa89c83466b242a91b8f0700", "branchyard-bridge" => "4ce1688cfa50e09f07aa0516f89886552f5a5780b6ae30327609edf0702dc1ba"},
    "aarch64-unknown-linux-musl" => {"branchyard-cli" => "30cce207e7b32400bb3c5ff6a7bf4ee0bfd83a14326e483c57dcd667d520e8eb", "branchyard-server" => "f7e0c59507d834d00d5b605e7c516c84335eab800a19b74283b9daea80f257b8", "branchyard-bridge" => "3fc48608727d0d74d9c873797a74037b5fd451e44165471bf8e6f67208e3b74b"},
    "x86_64-unknown-linux-musl" => {"branchyard-cli" => "55c773431202138d94073c5f43267a98b411ca1f0bfce33400853c973cdaa4c8", "branchyard-server" => "142bfa32533fdf0b73b725a9371189c62675735a5360f831bb43177a8794148b", "branchyard-bridge" => "c12d22add5677d99866f8a098989b63a8dda9328d34f53fcba1b6a66f42a5fc5"}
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
