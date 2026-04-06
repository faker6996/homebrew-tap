cask "ziply" do
  version "0.1.1"
  sha256 "eb0812fcc3a703090ed2ac5448ad132210a602b8057ca15969ec3a943923bfd1"

  url "https://github.com/faker6996/ziply/releases/download/v0.1.1/Ziply_0.1.1_universal.dmg"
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
