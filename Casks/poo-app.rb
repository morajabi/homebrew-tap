# Generated from packaging/homebrew in morajabi/poo for v0.1.25. Do not edit here.
cask "poo-app" do
  version "0.1.25"
  sha256 "490c1cc63ab220a0d50479528943edf3777d293e7db0e2689d90fc725a0aa981"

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
