# Generated from packaging/homebrew in morajabi/poo for v0.1.28. Do not edit here.
class Poo < Formula
  desc "Safely free disk space eaten by dev builds, worktrees, caches and simulators"
  homepage "https://github.com/morajabi/poo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.28/poo-aarch64-apple-darwin.tar.gz"
      sha256 "3640976b073e992f3f5d724da27ec488a794f763eca07c136060815a1a1a9dfc"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.28/poo-x86_64-apple-darwin.tar.gz"
      sha256 "1d105d404493269cf982451adb0a563b1a74943f7be671f7b0ddb5f6ee453684"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.28/poo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e46bc440f0d6b253cb8e9104758254d69ce2ce032158243644803a4b5bc897d"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.28/poo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e90f15921c30caee77a2152f5e82fc2e5c0b8a2edf9282361172b1cf0a50b027"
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
