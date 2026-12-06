# Generated from packaging/homebrew in morajabi/poo for v0.1.21. Do not edit here.
cask "poo-app" do
  version "0.1.21"
  sha256 "b647c9cf8ca4f054ccbd1763c762e0f19b33f68a60370dec9ee2b5ecd9ced38b"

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
