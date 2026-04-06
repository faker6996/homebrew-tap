cask "ziply" do
  version "0.1.7"
  sha256 "3069dbe7ea44762d6e811019f794fc144c6333b263be9bbc4727f740347916b9"

  url "https://github.com/faker6996/ziply/releases/download/v0.1.7/Ziply_0.1.7_universal.dmg"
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
