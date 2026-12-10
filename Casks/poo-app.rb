# Generated from packaging/homebrew in morajabi/poo for v0.1.24. Do not edit here.
cask "poo-app" do
  version "0.1.24"
  sha256 "4fb0154dc070cfd3b562b68eeb307eee2e612196fa989d2b9161b783172abe58"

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
