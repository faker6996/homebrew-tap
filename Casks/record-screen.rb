cask "record-screen" do
  version "0.1.41"
  sha256 "08da2ad72ed4ce8f1cdce00761ec2b01b38b716480a31b095ac2bc9c16cfd0e4"

  url "https://github.com/faker6996/record-screen/releases/download/v0.1.41/Record.Screen_0.1.41_universal.dmg"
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
