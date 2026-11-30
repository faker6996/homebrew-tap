cask "record-screen" do
  version "0.1.37"
  sha256 "11b50f9cdedec718c6f9f6840a0cc30fdeb74ea10693983e5d5ff554afcec7bf"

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
