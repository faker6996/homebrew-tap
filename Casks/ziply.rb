cask "ziply" do
  version "0.1.6"
  sha256 "687f11fd2e825e72df953c571a4981d10c2d96b56d986ea7adc6099e4fc651f3"

  url "https://github.com/faker6996/ziply/releases/download/v0.1.6/Ziply_0.1.6_universal.dmg"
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
