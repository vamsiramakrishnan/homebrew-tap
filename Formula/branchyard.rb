# Generated from dist's archives and checksums by tools/homebrew_formula.py.
class Branchyard < Formula
  desc "Delegate coding work to agent harnesses on git branches"
  homepage "https://github.com/vamsiramakrishnan/branchyard"
  version "0.9.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/vamsiramakrishnan/branchyard/releases/download/v0.9.1"
  target = if OS.mac?
    Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
  else
    Hardware::CPU.arm? ? "aarch64-unknown-linux-musl" : "x86_64-unknown-linux-musl"
  end
  checksums = {
    "aarch64-apple-darwin" => {"branchyard-cli" => "929d0ffb9c431648e0da3b863e623a04e4bcc8da97c157377232f362d257230a", "branchyard-server" => "ea74613569c8c62949ce94d49ed2de7b892faf01ca38ef2cd5eec3b59d9012cb", "branchyard-bridge" => "93df06832cc45d87a02e948d4d958515df34fae7ef9941d859c6a5f3a070cbc2"},
    "x86_64-apple-darwin" => {"branchyard-cli" => "bc651d8a91cb4ed9662dc808da23fc06df116861b80b55456ff4589117bac76a", "branchyard-server" => "e58a53a43975db55b9ce5e5006a18e4eb6c16074127ea3926f4f7acccb6dcb6f", "branchyard-bridge" => "f88b4e01b6b6273a86164066840b30f1c580ba703d128eb50ef167160adc6092"},
    "aarch64-unknown-linux-musl" => {"branchyard-cli" => "42a3c1c7c9e0f9eb86e0545011f69fdd7a7417820466e2f01d51c2187d91bcbb", "branchyard-server" => "b5ce18441c6b2ba02f7ff078ed36384b479521bfe701ccc4ac010541310c456e", "branchyard-bridge" => "9e2ce0416276256c98d63df5a94937f35b134bb2d2b53a236fd6c28b03d59320"},
    "x86_64-unknown-linux-musl" => {"branchyard-cli" => "2ea43177b4701bffe2cb5c02ed8b6de342ff460d7bd808a7dea2faa071ff0377", "branchyard-server" => "cfb1ce222208a4954c540b371dc42ff14a4ffdca3147218292fe65ac4442c6a8", "branchyard-bridge" => "6ec5bfb33ea379df78bb9e0d77d2a3daa560c3dca532588afbdf0a24e3c6a5a8"}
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
