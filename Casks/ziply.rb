cask "ziply" do
  version "0.1.8"
  sha256 "9b8288acd402202e5e3b171d7d1f903b3242188b1ea94d743fbd025db410ce4a"

  url "https://github.com/faker6996/ziply/releases/download/v0.1.8/Ziply_0.1.8_universal.dmg"
  name "Ziply"
  desc "Cross-platform archive utility for compressing and extracting files and folders"
  homepage "https://github.com/faker6996/ziply"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  preflight do
    shell_single_quote = lambda do |value|
      quoted = "'#{value.gsub("'", %q('"'"'))}'"
      quoted.gsub("&", "&amp;").gsub("<", "&lt;").gsub(">", "&gt;")
    end

    app_binary = appdir.join("Ziply.app/Contents/MacOS/ziply-desktop").to_s
    resources_dir = staged_path.join("Ziply.app/Contents/Resources/macos-services")

    [
      "extract-with-ziply.workflow",
      "extract-here-with-ziply.workflow",
    ].each do |workflow_name|
      document = resources_dir.join(workflow_name, "Contents", "document.wflow")
      next unless document.exist?

      document.write(
        document.read.gsub("__ZIPLY_EXECUTABLE__", shell_single_quote.call(app_binary)),
      )
    end
  end

  app "Ziply.app"
  artifact "Ziply.app/Contents/Resources/macos-services/extract-with-ziply.workflow",
           target: "~/Library/Services/Extract with Ziply.workflow"
  artifact "Ziply.app/Contents/Resources/macos-services/extract-here-with-ziply.workflow",
           target: "~/Library/Services/Extract here with Ziply.workflow"

  zap trash: [
    "~/Library/Application Support/com.tranvanbach.ziply",
    "~/Library/Caches/com.tranvanbach.ziply",
    "~/Library/Services/Extract with Ziply.workflow",
    "~/Library/Services/Extract here with Ziply.workflow",
    "~/Library/Preferences/com.tranvanbach.ziply.plist",
    "~/Library/Saved Application State/com.tranvanbach.ziply.savedState",
  ]
end
