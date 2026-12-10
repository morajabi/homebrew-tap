# Generated from packaging/homebrew in morajabi/poo for v0.1.24. Do not edit here.
class Poo < Formula
  desc "Safely free disk space eaten by dev builds, worktrees, caches and simulators"
  homepage "https://github.com/morajabi/poo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.24/poo-aarch64-apple-darwin.tar.gz"
      sha256 "fe3d3de587a110dc892b6eadad024c4d1cd813d4f36912f9266f4fca3fd6f2f6"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.24/poo-x86_64-apple-darwin.tar.gz"
      sha256 "d91494b95bffadae05cdae8212d0c6c958ff474eed00e93358b42cd984a12f40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.24/poo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "624018e1b296e2183c907d8d621d8bd855a7bf545b89e72efe339493aa6020ba"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.24/poo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5853e30ff64e6c718df2d834669755f576b10954b4f45bf5a7320f4f70356f9e"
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
