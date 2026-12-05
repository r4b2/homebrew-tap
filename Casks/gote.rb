cask "gote" do
  version "1.9.1"
  
  on_intel do
    url "https://github.com/yggdrion/gote/releases/download/v#{version}/gote-macos-amd64.app.zip"
    sha256 "1d21dbf9a5522c90f72b48de3a422611761049258110e08def28bd8fa4797d48"
  end
  
  on_arm do
    url "https://github.com/yggdrion/gote/releases/download/v#{version}/gote-macos-arm64.app.zip"
    sha256 "7976e0ac4b1408781c7298083db46931ff65feecb2d4563c1d5a90f39383c192"
  end
  
  name "Gote"
  desc "Secure note-taking application built with Tauri"
  homepage "https://github.com/yggdrion/gote"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "gote.app"

  zap trash: [
    "~/Library/Application Support/gote",
    "~/Library/Caches/gote",
    "~/Library/Logs/gote",
    "~/Library/Preferences/com.gote.plist",
    "~/Library/Saved Application State/com.gote.savedState",
  ]
end
