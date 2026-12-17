# Generated from packaging/homebrew in morajabi/poo for v0.1.29. Do not edit here.
class Poo < Formula
  desc "Safely free disk space eaten by dev builds, worktrees, caches and simulators"
  homepage "https://github.com/morajabi/poo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.29/poo-aarch64-apple-darwin.tar.gz"
      sha256 "e0d4cd6d5cef1793f3a096e7e7fd48f96231a9c27ca5643ede9f46e0d14031d6"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.29/poo-x86_64-apple-darwin.tar.gz"
      sha256 "23aa511faaad6d353edab63655e471b8abb65ab5866842f7ce367e26e9abf75e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.29/poo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a81e98825984d81770f70231a79829a16c5afe7ce09af971b211579d909b06ac"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.29/poo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6450a1f9d0a97478dfc14b47e8d453fc07999c216b1336dae81b80984769d61b"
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
