# Generated from packaging/homebrew in morajabi/poo for v0.1.23. Do not edit here.
class Poo < Formula
  desc "Safely free disk space eaten by dev builds, worktrees, caches and simulators"
  homepage "https://github.com/morajabi/poo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.23/poo-aarch64-apple-darwin.tar.gz"
      sha256 "e63fa7a1dff0635267b58695b05ea0def299ddb80181366d801fd003919b735d"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.23/poo-x86_64-apple-darwin.tar.gz"
      sha256 "47610eaf28fa184a750d684dd7809fffdef205315b49ee005c22fceb3f7d59b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.23/poo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "36a4e55047583f0337b623b826b64ca9f79aafc3f86761e2ddc47ce36a7a0ed2"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.23/poo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "032ced6cd72654e65a8afc952ae056cab367625206799c9c56165557879e2fd2"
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
