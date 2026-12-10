# Generated from packaging/homebrew in morajabi/poo for v0.1.25. Do not edit here.
class Poo < Formula
  desc "Safely free disk space eaten by dev builds, worktrees, caches and simulators"
  homepage "https://github.com/morajabi/poo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.25/poo-aarch64-apple-darwin.tar.gz"
      sha256 "6a99c0e9b9d5236447d3eea0ccc86b30271b0b694a9d35d63b434de001e590fb"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.25/poo-x86_64-apple-darwin.tar.gz"
      sha256 "4e0297125f669a0a4ec92e57f75a2fabc0602208f7a7bf7486b7a25eaf872223"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.25/poo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c560dcc6f643da0ff2fa089e38b3c67adc26df43271e8ca42dadd9fab07ddd13"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.25/poo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8974ff55388c5d5c3426ec0e24bdfdcc36c50c2825f97d426498c38ff0abfe60"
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
