class ExplainshellCli < Formula
  desc "Fast, offline-first CLI for explaining shell commands with OS-accurate docs"
  homepage "https://github.com/NatumeMituan/explainshell-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.1.0/explain-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "be5f9c912e6749823bde9a8362035a4d23f3d9d025b01450bbca25d0c1413ccc"
    end
    on_intel do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.1.0/explain-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "5f862bab2f551a4cc71f0628385046971096d80229bc1e3f821c54e4449ef188"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.1.0/explain-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9295bb37560374d26b08f6389202e8db07aaac74cc084ba6d71b072efb2f87b1"
    end
    on_intel do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.1.0/explain-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d2b924871a80bb1d0e577ec51601760c9427bfd39e5ac3f7abf45d02acafe14d"
    end
  end

  def install
    bin.install "explain"
    man1.install "man/explain.1"
    bash_completion.install "completions/explain.bash" => "explain"
    zsh_completion.install "completions/_explain"
    fish_completion.install "completions/explain.fish"
  end

  test do
    assert_match "explain #{version}", shell_output("#{bin}/explain --version")
  end
end
