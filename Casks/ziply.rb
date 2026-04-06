cask "ziply" do
  version "0.1.5"
  sha256 "ab7c9332b0bb4f7d2d1f9e00fe1388a80968fb94f6e72ca7b2e736b5ed4dcd4d"

  url "https://github.com/faker6996/ziply/releases/download/v0.1.5/Ziply_0.1.5_universal.dmg"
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
