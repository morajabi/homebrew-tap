# Generated from packaging/homebrew in morajabi/poo for v0.1.26. Do not edit here.
class Poo < Formula
  desc "Safely free disk space eaten by dev builds, worktrees, caches and simulators"
  homepage "https://github.com/morajabi/poo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.26/poo-aarch64-apple-darwin.tar.gz"
      sha256 "590db9dbcbe5587b2cbfa2622866fcf0f6cbb6886a21403fcf4c69d1d1346824"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.26/poo-x86_64-apple-darwin.tar.gz"
      sha256 "190819271ca94546982aae9de1c321f63dbfe80818c1200fd017f95a4a7ed548"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.26/poo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c58cd48fb8a94127c15bdd1c6e2993011f230e7a91cf60d72daecc8c4eeef06e"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.26/poo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3afb1ecb5fbdba16dcd91218cb62155bfb007c892e755354a284cc718133e893"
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
