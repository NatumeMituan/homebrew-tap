class ExplainshellCli < Formula
  desc "Fast, offline-first CLI for explaining shell commands with OS-accurate docs"
  homepage "https://github.com/NatumeMituan/explainshell-cli"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.3.1/explain-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "282d6b02a909ecb48ce290b5c57c9eacc830253e5d8c94668d1e8a535a65453d"
    end
    on_intel do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.3.1/explain-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "5fd0d840d889b13b82271d2ea7edbeae48ae7883c8f28dbc285f9f60ddb50baa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.3.1/explain-v0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "072e7c010479bca913fb8bd6cd9f169a45aeeeaad990d86373046b8900cc919b"
    end
    on_intel do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.3.1/explain-v0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "35176bc0281f9bc69ae677dbff9b52638b1204b62222edf64f95f452c4573702"
    end
  end

  def install
    bin.install "explain"
    man1.install "man/explain.1"
    bash_completion.install "completions/explain.bash" => "explain"
    zsh_completion.install "completions/_explain"
    fish_completion.install "completions/explain.fish"
  end

  def caveats
    <<~EOS
      To set up shell integration, see:
        https://github.com/NatumeMituan/explainshell-cli#shell-integration
    EOS
  end

  test do
    assert_match "explain #{version}", shell_output("#{bin}/explain --version")
  end
end
