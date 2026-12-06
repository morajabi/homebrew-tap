# Generated from packaging/homebrew in morajabi/poo for v0.1.21. Do not edit here.
class Poo < Formula
  desc "Safely free disk space eaten by dev builds, worktrees, caches and simulators"
  homepage "https://github.com/morajabi/poo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.21/poo-aarch64-apple-darwin.tar.gz"
      sha256 "59f7cdcb62debd5e820aa731a16eeb7b98ce63022b3ad7df7a6a5a387a2129b5"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.21/poo-x86_64-apple-darwin.tar.gz"
      sha256 "6902b3af0714a77b9b31d0ef2b844ed3bc1bbe4c84f599242f4167d93137b3e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.21/poo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ff44306d7c586835c1369db05845d2b14083da4b49a7417a77c8433e3bed48a"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.21/poo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e2b15d7ee3b5ca187a69440be3d3a26f4020ab535ce8ecc8309ea2ffd6c1216"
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
