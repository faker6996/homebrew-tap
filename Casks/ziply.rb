cask "ziply" do
  version "0.1.3"
  sha256 "6eb07af85fec9cdc451c6e790d9360e3462f74b171347ea9784b185e133c055e"

  url "https://github.com/faker6996/ziply/releases/download/v0.1.3/Ziply_0.1.3_universal.dmg"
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
