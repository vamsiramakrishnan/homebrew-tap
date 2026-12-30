# Generated from dist's archives and checksums by tools/homebrew_formula.py.
class Branchyard < Formula
  desc "Delegate coding work to agent harnesses on git branches"
  homepage "https://github.com/vamsiramakrishnan/branchyard"
  version "0.12.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/vamsiramakrishnan/branchyard/releases/download/v0.12.1"
  target = if OS.mac?
    Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
  else
    Hardware::CPU.arm? ? "aarch64-unknown-linux-musl" : "x86_64-unknown-linux-musl"
  end
  checksums = {
    "aarch64-apple-darwin" => {"branchyard-cli" => "af46f349b6e8cb19ffa9fc10684969f5318a960e207a4b785887425ad5af4d47", "branchyard-server" => "241967da8c21749a0528efd28c568e1eacf78c9c4f990a69e2dbb680d186ccd2", "branchyard-bridge" => "17d7d59c9e87c30574d62b027342b67f8b852f9ccdce0ae8ce1e8b4923a87d0e"},
    "x86_64-apple-darwin" => {"branchyard-cli" => "77879c6568e90a3dc0956b75e03d7a0f73e393542198db452991e0eb97510d35", "branchyard-server" => "4517b3dc0ba74dda6343aaffceb413195024e68c649749ec346385e5adf2a39d", "branchyard-bridge" => "e0a34dc366bc2768c5e094cfeec600547fd5bf07630071941f8eb7fc2695ece6"},
    "aarch64-unknown-linux-musl" => {"branchyard-cli" => "3d15e049134ee35c83fca224c0c6dfb76bec9d93ff0fa2c1e7cf3df182199d35", "branchyard-server" => "bc395fda947256e02987fa0261113530a1a3ab4978867634f74dfc8b97b6d1f7", "branchyard-bridge" => "c58545619f81ee27664cb038255b71f22ab45cc6b6ed6ab3069419a2825a341c"},
    "x86_64-unknown-linux-musl" => {"branchyard-cli" => "7c6dc9230d3c209dcdf7a2c53337768763c269f90f4a4ded672447028eff5dfb", "branchyard-server" => "806e8258effafaaeec15c374bb80122d395b91d7f6004a30d5c9fe6b29dc011c", "branchyard-bridge" => "a91981cafa88c9944ff5cda03aef1877d316ead42e5b36200b6227a13e5decb9"}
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
