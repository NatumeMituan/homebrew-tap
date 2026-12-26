class ExplainshellCli < Formula
  desc "Fast, offline-first CLI for explaining shell commands with OS-accurate docs"
  homepage "https://github.com/NatumeMituan/explainshell-cli"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.1.1/explain-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "c8eee39199997974e835d51abd8378e358c5503df451a7aefee0512db3961f61"
    end
    on_intel do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.1.1/explain-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "13bb475c2a45dd5a914148e7e0809deadbeab2440a42c6434d0e01c388675e47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.1.1/explain-v0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "82dc512b2006ad39edcb0a8e06e3ec077ff59685cfe439dfd1011dfc290dedea"
    end
    on_intel do
      url "https://github.com/NatumeMituan/explainshell-cli/releases/download/v0.1.1/explain-v0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9b5f5f2563b08c23a9b2b7d7153d187701ce26e285806e8afd65bdb50d2c839c"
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
