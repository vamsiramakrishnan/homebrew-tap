# Generated from dist's archives and checksums by tools/homebrew_formula.py.
class Branchyard < Formula
  desc "Delegate coding work to agent harnesses on git branches"
  homepage "https://github.com/vamsiramakrishnan/branchyard"
  version "0.9.2"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/vamsiramakrishnan/branchyard/releases/download/v0.9.2"
  target = if OS.mac?
    Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
  else
    Hardware::CPU.arm? ? "aarch64-unknown-linux-musl" : "x86_64-unknown-linux-musl"
  end
  checksums = {
    "aarch64-apple-darwin" => {"branchyard-cli" => "141f1e01f4f759c4dd70ca384c8534b0aeb8328b56c661f5bc4c6cac56a79cad", "branchyard-server" => "d5c2a3ed103818de81c80f7fcc89721cabfb64de0505efbce95cb761da830b6b", "branchyard-bridge" => "f8d8ab3b842fd67dd5c8430c2564467e2a04f66cdee9f91dde6d85c593950309"},
    "x86_64-apple-darwin" => {"branchyard-cli" => "4713777324d766b30391b3fbe548561426b0f9939b0500d3835d66386cc1df77", "branchyard-server" => "5fdc289094cb84e912f47b48fca6119e0c91b93f0ceb483de10db04548054544", "branchyard-bridge" => "de0d2d3673e09b587dc031f5a3a17bd5bf6b26bb3e643c56cf20b6610ca65b62"},
    "aarch64-unknown-linux-musl" => {"branchyard-cli" => "3ebffbcc5f2afe90f277e9610ee6a787200ad511cee007754c25155766422a16", "branchyard-server" => "f91c515f87eba1d94815b8710552a9085ac3c6d9affe4be9388503580b51f511", "branchyard-bridge" => "12a0ba20148ac03e0909352223e4d58ec9faa913fd8af146d674c62d569b62b1"},
    "x86_64-unknown-linux-musl" => {"branchyard-cli" => "904304caad8701cc01ef28c9a434f86aa11c176124a41b57438cb97adf3f8299", "branchyard-server" => "1a81c18978acb01b7911033f7449a3fbb5d34ca7835db8f5d31a9b1d0366cea2", "branchyard-bridge" => "cd2924d945dda941dcbe51ad07418a163bb268322366abc2ff2b1bd88953c645"}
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
