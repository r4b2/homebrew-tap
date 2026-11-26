cask "gote" do
  version "1.7.1"
  
  on_intel do
    url "https://github.com/yggdrion/gote/releases/download/v#{version}/gote-macos-amd64.app.zip"
    sha256 "d50b9da5d4314645476513a2a89876e9b9463fdcf17b1916f53154ffdab40a32"
  end
  
  on_arm do
    url "https://github.com/yggdrion/gote/releases/download/v#{version}/gote-macos-arm64.app.zip"
    sha256 "6711c2da52f1a72c1757eea925660979a38b2e8cbbb7998b14d8a21d927f070a"
  end
  
  name "Gote"
  desc "Secure note-taking application built with Tauri"
  homepage "https://github.com/yggdrion/gote"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false

  app "gote.app"

  zap trash: [
    "~/Library/Application Support/gote",
    "~/Library/Caches/gote",
    "~/Library/Logs/gote",
    "~/Library/Preferences/com.gote.plist",
    "~/Library/Saved Application State/com.gote.savedState",
  ]
end
