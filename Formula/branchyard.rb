# Generated from dist's archives and checksums by tools/homebrew_formula.py.
class Branchyard < Formula
  desc "Delegate coding work to agent harnesses on git branches"
  homepage "https://github.com/vamsiramakrishnan/branchyard"
  version "0.6.2"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/vamsiramakrishnan/branchyard/releases/download/v0.6.2"
  target = if OS.mac?
    Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
  else
    Hardware::CPU.arm? ? "aarch64-unknown-linux-musl" : "x86_64-unknown-linux-musl"
  end
  checksums = {
    "aarch64-apple-darwin" => {"branchyard-cli" => "8292aaad7f16a9ee854a4e16b282b4d6f99d3f8b189c1b8ab5f0c3310462bd2a", "branchyard-server" => "dfa1b2ae875ef1e3c94ee15c0f66f0e1f6dc132dc3d4635b974f1e830c6161be", "branchyard-bridge" => "cdb9b8c22fa862177ade56be62651ff996915bfaec0958cb7628457172fa7be3"},
    "x86_64-apple-darwin" => {"branchyard-cli" => "abd35bbe71ce8f1ccc918fdbd5ae1a66b4abcc0777eacd7485837c45bb9c70f4", "branchyard-server" => "4a67b0593e6fbef14d837967e654991283e2839e0f82488f2444816e050a32f5", "branchyard-bridge" => "bdc300897dd8651ae1cdb0312b12c013d10ce09a601af971fe4ab5880064fd11"},
    "aarch64-unknown-linux-musl" => {"branchyard-cli" => "570826cb7a923a2a1d2328dfcb2875ffc57dcbc027b233dfd143847747eec920", "branchyard-server" => "42d3920101c427ab423c351401c290760a53ca1a54858fe1a1ad161bcaa44bb7", "branchyard-bridge" => "4e31c8e2143af25a07d9b0957717cf3d81fefbc0742e6a16d6fe75dee9ebee9a"},
    "x86_64-unknown-linux-musl" => {"branchyard-cli" => "e8f33f7e4304c1a3b271dfd26f6d14a5413c6ceb7c7f6e06a1bf7c16e712a573", "branchyard-server" => "eb34ad5292f23bf1701bd3f62b33c8e926a6a0d56b5b0daadf9a461b392fbf61", "branchyard-bridge" => "c369979616b853ba216963ad935b4584aa738ea14212f1a5ecb9191d6fb7c29e"}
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
