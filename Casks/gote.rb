cask "gote" do
  version "1.9.2"
  
  on_intel do
    url "https://github.com/r4b2/gote/releases/download/v#{version}/gote-macos-amd64.app.zip"
    sha256 "282e09b504ae53dfd06979b8146d0010d38d286c5fcc41a3405b44f04a1b7e15"
  end
  
  on_arm do
    url "https://github.com/r4b2/gote/releases/download/v#{version}/gote-macos-arm64.app.zip"
    sha256 "d6eb6efd61bf6b4f054087c5c2185a7f696f8da282e016f930d02140d018a9aa"
  end
  
  name "Gote"
  desc "Secure note-taking application built with Tauri"
  homepage "https://github.com/r4b2/gote"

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
