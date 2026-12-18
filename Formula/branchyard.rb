# Generated from dist's archives and checksums by tools/homebrew_formula.py.
class Branchyard < Formula
  desc "Delegate coding work to agent harnesses on git branches"
  homepage "https://github.com/vamsiramakrishnan/branchyard"
  version "0.10.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/vamsiramakrishnan/branchyard/releases/download/v0.10.0"
  target = if OS.mac?
    Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
  else
    Hardware::CPU.arm? ? "aarch64-unknown-linux-musl" : "x86_64-unknown-linux-musl"
  end
  checksums = {
    "aarch64-apple-darwin" => {"branchyard-cli" => "0923aab70a70829098411aff102ef5a403a7b379f62cc8cf6983f5126756755b", "branchyard-server" => "8e2e9914859ce7b7fa01126808e95a0c93fa9c2fd23275f4defca5fc2df766fa", "branchyard-bridge" => "0455115b30560965bb7043702a4e415e1f1fc44198d4f4483e86a81eb7f246db"},
    "x86_64-apple-darwin" => {"branchyard-cli" => "d01c3e719421fd1713f2771ede8c7a8db71583ab0f7aae321ba32b35c4d6a9ac", "branchyard-server" => "3c4499a6a3f94560e7cd1ccce8037bb78d05798d5f38830ea2469e389c712c04", "branchyard-bridge" => "3fe4a67b2f106ec6dcf63b9fb5bfcab41f6c998c585bf93398954ec4260d5434"},
    "aarch64-unknown-linux-musl" => {"branchyard-cli" => "e228206ad83484b9cafa4dfdb2f419b1eaff81e275ce16fd95bd3ab0950a5308", "branchyard-server" => "f42cbf8dceae94c4e86c4687c9debdcadaad8e0ad67e89ec5d2171074fdcc06f", "branchyard-bridge" => "a52103c6334f260db49d1222bf4646f0eef7df4e631f33ce88f68720223cbff5"},
    "x86_64-unknown-linux-musl" => {"branchyard-cli" => "4011c64a74243cbdb2e1c9f4f04ba3594314c6babd467340e329e66ef10ec465", "branchyard-server" => "d9ab0dc4849b478058ceb282ab67813f7c99505917ff9a1fcc3931a42e70507f", "branchyard-bridge" => "2647ee5ccf3e7c673eeb782054f9467e8e2541de0b59abad8bd1d1a577815a63"}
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
