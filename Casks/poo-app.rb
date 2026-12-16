# Generated from packaging/homebrew in morajabi/poo for v0.1.27. Do not edit here.
cask "poo-app" do
  version "0.1.27"
  sha256 "757aa804e8b60ea2a3c852ebecafc979a0983b29508ef478dce908ea789037cc"

  url "https://github.com/morajabi/poo/releases/download/v#{version}/Poo.app.zip"
  name "Poo"
  desc "Menu bar app to inspect and safely free disk space used by dev tools"
  homepage "https://github.com/morajabi/poo"

  auto_updates true
  depends_on macos: :sequoia

  app "Poo.app"
  binary "#{appdir}/Poo.app/Contents/Resources/bin/poo"

  zap trash: [
    "~/.config/poo",
    "~/.local/state/poo",
  ]
end
