cask "ziply" do
  version "0.1.4"
  sha256 "22e344b4c3e06dad28b7ffddda79dfd19170521acec84f7cc369e91fdb5756f2"

  url "https://github.com/faker6996/ziply/releases/download/v0.1.4/Ziply_0.1.4_universal.dmg"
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
