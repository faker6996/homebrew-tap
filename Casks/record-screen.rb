cask "record-screen" do
  version "0.1.39"
  sha256 "3e513b14f5e021bf7c19d64d82cbe455b1c1637bb9414669026f83c22fb16f64"

  url "https://github.com/faker6996/record-screen/releases/download/v0.1.39/Record.Screen_0.1.39_universal.dmg"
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
