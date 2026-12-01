cask "tessh" do
  version "1.2.1,34"
  sha256 "0617b07642e2893d257f9e7ff43ee9ea454fb10f6446f866cb5a00c5cc2de2d8"

  url "https://tessh.dev/updates/mac/Tessh-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Tessh"
  desc "SSH client with synced hosts, device keys and snippets"
  homepage "https://tessh.dev/"

  livecheck do
    skip "Updates itself with Sparkle; this cask follows the DMG on tessh.dev/download"
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Tessh.app"

  zap trash: [
    "~/Library/Application Support/Tessh",
    "~/Library/Caches/dev.tessh.app",
    "~/Library/HTTPStorages/dev.tessh.app",
    "~/Library/Preferences/dev.tessh.app.plist",
    "~/Library/Saved Application State/dev.tessh.app.savedState",
  ]
end
