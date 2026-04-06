cask "ziply" do
  version "0.1.3"
  sha256 "64a02ebd986ef2df933cf8db01f733668f1ca6a41854efe3afec87f6c3b0d33e"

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
