# Generated from packaging/homebrew in morajabi/poo for v0.1.30. Do not edit here.
class Poo < Formula
  desc "Safely free disk space eaten by dev builds, worktrees, caches and simulators"
  homepage "https://github.com/morajabi/poo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.30/poo-aarch64-apple-darwin.tar.gz"
      sha256 "d2ee2a2d217e9589cd29447e7b952a1ba848ed9ba6ac9106a4ea9dc68925521e"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.30/poo-x86_64-apple-darwin.tar.gz"
      sha256 "3f2478119a8c609b4f1b24382941779627669ecd39f06c13d056cfc496913a3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.30/poo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a165a296fd2e2aa368f87721092647c36a5097280efe5880ddf98e6ca2512441"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.30/poo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6974e2f934780f7a0de4a83660f3bb32261077268d21b4618c81cc7fc56ac48b"
    end
  end

  def install
    bin.install "poo"
  end

  def caveats
    <<~EOS
      Choose your dev folders:            poo setup
      Teach your coding agents about poo: poo integration install all
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/poo --version")
    system bin/"poo", "mods", "validate", "--text"
  end
end
