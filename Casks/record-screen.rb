cask "record-screen" do
  version "0.1.47"
  sha256 "037094c2506465be7a8c22f2aec2ccb98d93855307e3cb0cb1f7839a01f15e02"

  url "https://github.com/faker6996/record-screen/releases/download/v0.1.47/Record.Screen_0.1.47_universal.dmg"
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
