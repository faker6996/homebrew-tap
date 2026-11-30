cask "record-screen" do
  version "0.1.36"
  sha256 "fbf8f427ca4846cfa3217bf286c0a2aae52ce944f45f27fd6b1cdcd2c9bbbf00"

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
