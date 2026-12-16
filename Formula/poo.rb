# Generated from packaging/homebrew in morajabi/poo for v0.1.27. Do not edit here.
class Poo < Formula
  desc "Safely free disk space eaten by dev builds, worktrees, caches and simulators"
  homepage "https://github.com/morajabi/poo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.27/poo-aarch64-apple-darwin.tar.gz"
      sha256 "513960c7f75852983f5ec08a27529978e53fb049cedaebda1c9182b3207ee480"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.27/poo-x86_64-apple-darwin.tar.gz"
      sha256 "3fd21503639cd57a481b5a07c1eb23b1db04c8021a312f0e64772c13aa98ab7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.27/poo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c2833843f2c8b90ae9743cee5065d2165032e9ef1274f497a9b7c994b713313"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.27/poo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d919bd31d9f3259fdfd0e6fc756859495720d8e1b1c9f97c5044e29e3b5ecf1"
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
