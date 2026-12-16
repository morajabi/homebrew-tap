# Generated from packaging/homebrew in morajabi/poo for v0.1.28. Do not edit here.
cask "poo-app" do
  version "0.1.28"
  sha256 "b573ca8cef3aa6c04e2ad9cfe7e8560b6a65dd5ade41c85cd9ae65e2f5874aaa"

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
