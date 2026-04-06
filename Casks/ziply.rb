cask "ziply" do
  version "0.1.2"
  sha256 "fc7ed5001447d705ff8ace8695f835f9aabf1f602ffec941117fbbbfdd9997c1"

  url "https://github.com/faker6996/ziply/releases/download/v0.1.2/Ziply_0.1.2_universal.dmg"
  name "Ziply"
  desc "Cross-platform archive utility for compressing and extracting files and folders"
  homepage "https://github.com/faker6996/ziply"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Ziply.app"

  zap trash: [
    "~/Library/Application Support/com.tranvanbach.ziply",
    "~/Library/Caches/com.tranvanbach.ziply",
    "~/Library/Preferences/com.tranvanbach.ziply.plist",
    "~/Library/Saved Application State/com.tranvanbach.ziply.savedState",
  ]
end
