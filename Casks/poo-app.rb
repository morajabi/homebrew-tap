# Generated from packaging/homebrew in morajabi/poo for v0.1.26. Do not edit here.
cask "poo-app" do
  version "0.1.26"
  sha256 "c7c8e743f81515f629741fc71e83e322bb10d6c2b96e3d112824ab35218d8229"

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
