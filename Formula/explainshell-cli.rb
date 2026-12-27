class ExplainshellCli < Formula
  desc "Fast, offline-first CLI for explaining shell commands with OS-accurate docs"
  homepage "https://github.com/NatumeMituan/explainshell-cli"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.3.0/explain-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "f202f1c5345d5ebe28a9a68a7482b207622246d4570165d8406a057dd23b95ea"
    end
    on_intel do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.3.0/explain-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "c6591e57d631f6d2949d94596ee2b182d306a661f3bb88a64da17e8bee3d11f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.3.0/explain-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1965bdb6dca0ae38742e871b30bf67a3afbb0d2e019473f1e99617f219005256"
    end
    on_intel do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.3.0/explain-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "93d5fa62ee1697a9b30f9cad6edcb314c7437607c30517b17d73bd5f0defde03"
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
