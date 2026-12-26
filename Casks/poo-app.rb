# Generated from packaging/homebrew in morajabi/poo for v0.1.30. Do not edit here.
cask "poo-app" do
  version "0.1.30"
  sha256 "4341ca647085457e2eb5f6849f6c9df46696375031082c4783af22fc4054cc04"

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
