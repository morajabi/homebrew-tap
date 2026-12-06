# Generated from packaging/homebrew in morajabi/poo for v0.1.22. Do not edit here.
cask "poo-app" do
  version "0.1.22"
  sha256 "ccc2c92c52a4e374b7156444b4456db52c888f2882fe747d4a88d1239f7b5388"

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
