# Generated from dist's archives and checksums by tools/homebrew_formula.py.
class Branchyard < Formula
  desc "Delegate coding work to agent harnesses on git branches"
  homepage "https://github.com/vamsiramakrishnan/branchyard"
  version "0.12.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/vamsiramakrishnan/branchyard/releases/download/v0.12.0"
  target = if OS.mac?
    Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
  else
    Hardware::CPU.arm? ? "aarch64-unknown-linux-musl" : "x86_64-unknown-linux-musl"
  end
  checksums = {
    "aarch64-apple-darwin" => {"branchyard-cli" => "b9ff2dce7bfa35d6ea7552583ace0ed7b5c145665db7cc5040a8df5960f76468", "branchyard-server" => "003248c481450cc920451f3bf1824a9509b093cb733b31fe6b6e0ffa84bc2479", "branchyard-bridge" => "c2f2d85e41c01b808438596a671ec00f4c541fe6028673f978b5a7e772f2bc8e"},
    "x86_64-apple-darwin" => {"branchyard-cli" => "e7beb016904bde1864f335b8c8daa406af347d9cf9b5b035442227310e29d70d", "branchyard-server" => "1c5c136eea6327ab9e053628462e27bec0730a35a84430a63d39649885ffe6a2", "branchyard-bridge" => "39556b85deb96e01c2902ec5f74976ec6996eb1b8e88d62bb02ec5cd80dadd12"},
    "aarch64-unknown-linux-musl" => {"branchyard-cli" => "c7df78e339f9c68cc27845d7bb7830f660b3e7741ddc1a73e7d29cf6b9b361d4", "branchyard-server" => "c95d27207cd2d3eea5bfebb3433642e01ca7c4a7e7071d648c5f8910abc79121", "branchyard-bridge" => "5e0188edabb5bd6de36bb4059fa07966f193597cf8afc1d25a3413f8374d7e4e"},
    "x86_64-unknown-linux-musl" => {"branchyard-cli" => "843a08db81ee9b3b0738381718e11cacce67cf308bccea497b0d44875c2c80d1", "branchyard-server" => "f5634ff11c12e7787b2ad7a2859cfe33d0fdc23edd3f80b4009b81e828680c52", "branchyard-bridge" => "3c17f50deca1f9e445a91490b8964b544856c4dfd824f5b4bffc00ad7e125a47"}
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
