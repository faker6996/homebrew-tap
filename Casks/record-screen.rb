cask "record-screen" do
  version "0.1.40"
  sha256 "49756f8ed235d9f17fc0bf1c7a76e59b4d90f0e12d34b67da975ec44bebf4f42"

  url "https://github.com/faker6996/record-screen/releases/download/v0.1.40/Record.Screen_0.1.40_universal.dmg"
  name "Record Screen"
  desc "Desktop screen recorder with launcher, HUD, and shortcut-driven capture"
  homepage "https://github.com/faker6996/record-screen"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Record Screen.app"

  zap trash: [
    "~/Library/Application Support/com.tranvanbach.recordscreen",
    "~/Library/Caches/com.tranvanbach.recordscreen",
    "~/Library/Preferences/com.tranvanbach.recordscreen.plist",
    "~/Library/Saved Application State/com.tranvanbach.recordscreen.savedState",
  ]
end
