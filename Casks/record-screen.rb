cask "record-screen" do
  version "0.1.38"
  sha256 "09d0f9e5f5f7e376b304af079e1ca884da10193f318b5232f1bbf1d902d53f6a"

  url "https://github.com/faker6996/record-screen/releases/download/v0.1.38/Record.Screen_0.1.38_universal.dmg"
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
