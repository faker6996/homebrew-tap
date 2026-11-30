cask "record-screen" do
  version "0.1.37"
  sha256 "df5332025a62d81741cdedb00f0fa9dd2ab1c8342bc5b2bf6aca19c7225f27e0"

  url "https://github.com/faker6996/record-screen/releases/download/v0.1.37/Record.Screen_0.1.37_universal.dmg"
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
