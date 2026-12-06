# Generated from dist's archives and checksums by tools/homebrew_formula.py.
class Branchyard < Formula
  desc "Delegate coding work to agent harnesses on git branches"
  homepage "https://github.com/vamsiramakrishnan/branchyard"
  version "0.7.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/vamsiramakrishnan/branchyard/releases/download/v0.7.0"
  target = if OS.mac?
    Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
  else
    Hardware::CPU.arm? ? "aarch64-unknown-linux-musl" : "x86_64-unknown-linux-musl"
  end
  checksums = {
    "aarch64-apple-darwin" => {"branchyard-cli" => "a78fbb7fda7a9b457db9d22ef921d8d81eece74bf65a4e5952013fedefc08989", "branchyard-server" => "749018df7cb00596542b80a8814331d8f985dcb95b0b22fe566633cc9efac834", "branchyard-bridge" => "608f66593a1133fa9396bbab8e9f31749d270f81ededfd2ac4b8dfe3fc46e6a8"},
    "x86_64-apple-darwin" => {"branchyard-cli" => "9a86877effc3e56e0641b82e10794f993f37e6622c7e9f4ff60ed5ff16447c19", "branchyard-server" => "b79f880af36e827fa16eaf33e04aa8afc06981ce3f0e5bce4a11aa86411e098e", "branchyard-bridge" => "393ce8edfc210b606ffdfbf7d2e01363d8f90ad93db3a69f44279de29050f470"},
    "aarch64-unknown-linux-musl" => {"branchyard-cli" => "1fb748f5cae3f09dd546952a82ab9547437d759862d435ad6abb33696049c88d", "branchyard-server" => "0af32d27aa18426d18252e17ce87e1845b26ab1804a2c17009eaeb1e86f63073", "branchyard-bridge" => "5ba4d94049b6081b3bb647956de5ef1bfb8c1f0b1658b95b60621859026da608"},
    "x86_64-unknown-linux-musl" => {"branchyard-cli" => "931e64a3d324acdd3d0355c0359156465df2c88e5b489ad7088f9075a252b9dc", "branchyard-server" => "edc5d28930fa8870c281fb2e82b73270da8abbed98219a042f7140d755bba0a6", "branchyard-bridge" => "c9281fd39a8043e9e48131c9a718c20cf6e4a01fc9cef169884123dfb1e097d3"}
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
