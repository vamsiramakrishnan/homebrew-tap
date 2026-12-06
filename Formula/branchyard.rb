# Generated from dist's archives and checksums by tools/homebrew_formula.py.
class Branchyard < Formula
  desc "Delegate coding work to agent harnesses on git branches"
  homepage "https://github.com/vamsiramakrishnan/branchyard"
  version "0.7.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/vamsiramakrishnan/branchyard/releases/download/v0.7.1"
  target = if OS.mac?
    Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
  else
    Hardware::CPU.arm? ? "aarch64-unknown-linux-musl" : "x86_64-unknown-linux-musl"
  end
  checksums = {
    "aarch64-apple-darwin" => {"branchyard-cli" => "46b6506d74a6ce47115baa25fb2d44d03308552532c746033fe1aecf23c6ee32", "branchyard-server" => "200bb0758772a8cec77ebf2cc0f91ee216d0b18870ab177ab7657c7a57900c6d", "branchyard-bridge" => "e5ef6503ef48427182c0fa092f1d094b03ec12c0a931386f7d1063c6df2ec053"},
    "x86_64-apple-darwin" => {"branchyard-cli" => "9b510ac3a45550430eb4c3beff15f0361faff8f370142d30ec694af2e696edc3", "branchyard-server" => "708843914ec185c94610da7830d30799dffdf8be7f225380ffdf149a022371cb", "branchyard-bridge" => "d8e913d3c45b08d1f7c549d0b6925b5aa34f6bbf0e0ea5cd24c9aa1a5f077cd9"},
    "aarch64-unknown-linux-musl" => {"branchyard-cli" => "714e8d4c341353526747072418a8b4530c5fac3e99fa5f2f5b37e8874e49c2fc", "branchyard-server" => "e5d338b8b78c068b26854d77e4e9b3a90d063b9f4878cace66ec7f81488ee1e2", "branchyard-bridge" => "39f5bd6eb9c4c5fc3c1a8a9aa1b28834819bedde060013e26b83c415f9c10689"},
    "x86_64-unknown-linux-musl" => {"branchyard-cli" => "c1991dce55164d72cbf65b427d538a60900da4cccf424b783761b90b11016bbb", "branchyard-server" => "b0026462f9526d9b0e84e1dac9b6a5511d02af4d2ac365c3ed3dc8abcf55684b", "branchyard-bridge" => "098a598f6b85094bf5d5745d2cb3388b0a3787e9dd6bf8a3a43ac62c2518a285"}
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
