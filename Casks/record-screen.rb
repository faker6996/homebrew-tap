cask "record-screen" do
  version "0.1.37"
  sha256 "f50f6aa11d7b77c0e89d9bab9b24f042ca846b1a2664b6f727d853ef4dc39fb7"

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
