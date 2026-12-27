class ExplainshellCli < Formula
  desc "Fast, offline-first CLI for explaining shell commands with OS-accurate docs"
  homepage "https://github.com/NatumeMituan/explainshell-cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.2.0/explain-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "203b9ee9a6a97a646eaaaab6b436dc73db0424f4cdf4d544372943071be832e0"
    end
    on_intel do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.2.0/explain-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "8dbf02f4f7f11fd8c4aeafea998579827eb9f3acd84e3101c1fec3079e685b2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.2.0/explain-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8480f1eed1a74f3d29fdda68bb5e67d95a723ba479d2efe3961e19d22f3257e7"
    end
    on_intel do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.2.0/explain-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fb7eec7360ca633e3e2c554c2e3e12707cada2c81a72ea6b1e544c93861b485b"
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
      To enable the optional inline command-buffer widget (default key: Alt-E),
      add the line for your shell to your shell config:

        # Zsh (~/.zshrc)
        eval "$(explain init zsh)"

        # Bash 4.0+ (~/.bashrc)
        eval "$(explain init bash)"

        # Fish (~/.config/fish/config.fish)
        explain init fish | source
    EOS
  end

  test do
    assert_match "explain #{version}", shell_output("#{bin}/explain --version")
  end
end
