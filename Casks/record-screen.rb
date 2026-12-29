cask "record-screen" do
  version "0.1.46"
  sha256 "98bc74c3cd6e38a4cd544214d61809f196d2438c09caf96f2ad66b7d3de9c97a"

  url "https://github.com/faker6996/record-screen/releases/download/v0.1.46/Record.Screen_0.1.46_universal.dmg"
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
