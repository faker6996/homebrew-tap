cask "record-screen" do
  version "0.1.36"
  sha256 "10267d889f0e472c3c1920c5192e8e5fcb4f1bb63d28685a25b6afd722433396"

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
