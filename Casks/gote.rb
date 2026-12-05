cask "gote" do
  version "1.9.0"
  
  on_intel do
    url "https://github.com/yggdrion/gote/releases/download/v#{version}/gote-macos-amd64.app.zip"
    sha256 "4789daf254e56e8f39fd83f9f9793f1efdeadbe087a69da1e8240e78185cf287"
  end
  
  on_arm do
    url "https://github.com/yggdrion/gote/releases/download/v#{version}/gote-macos-arm64.app.zip"
    sha256 "f9b47e77f4f8b56eaf42f5d5be7df8dbe6555029f1725c85e70f25fe0805f22f"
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
