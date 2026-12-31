cask "record-screen" do
  version "0.1.48"
  sha256 "673a3f0530f2a64410193b9c16d2507fa87ad11a2cab0f3b7d11bfbb51234741"

  url "https://github.com/faker6996/record-screen/releases/download/v0.1.48/Record.Screen_0.1.48_universal.dmg"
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
