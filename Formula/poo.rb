# Generated from packaging/homebrew in morajabi/poo for v0.1.22. Do not edit here.
class Poo < Formula
  desc "Safely free disk space eaten by dev builds, worktrees, caches and simulators"
  homepage "https://github.com/morajabi/poo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.22/poo-aarch64-apple-darwin.tar.gz"
      sha256 "2273fdd3a053c906c80b6dc27ac3c15e7275aaa39d888298bdbc7d6433cd02c1"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.22/poo-x86_64-apple-darwin.tar.gz"
      sha256 "5977db91b968aca130b58da54ceaf75a9523bfe0f8d3bee8720cee4c44058c50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/morajabi/poo/releases/download/v0.1.22/poo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "76a35035dde61009744beb8cceb59b8cac71a2aee37a9e8e3d39f176feb9a25f"
    end
    on_intel do
      url "https://github.com/morajabi/poo/releases/download/v0.1.22/poo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c08bbf8b5afabc0ad265a174718a1c692a0f0188fd7872f043263731fbca1d81"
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
