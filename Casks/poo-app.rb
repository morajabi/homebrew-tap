# Generated from packaging/homebrew in morajabi/poo for v0.1.23. Do not edit here.
cask "poo-app" do
  version "0.1.23"
  sha256 "a49056061cdd7fb3785356aa2036a61945a9a96cc6e43310597e8ae023579372"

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
