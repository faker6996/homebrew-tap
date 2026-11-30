cask "record-screen" do
  version "0.1.36"
  sha256 "3027d6bb0c3ca3ae347aee43fd9b26530d7857512f5de1e68d991551ac126621"

  url "https://github.com/faker6996/record-screen/releases/download/v0.1.36/Record.Screen_0.1.36_universal.dmg"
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
