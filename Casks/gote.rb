cask "gote" do
  version "1.8.1"
  
  on_intel do
    url "https://github.com/yggdrion/gote/releases/download/v#{version}/gote-macos-amd64.app.zip"
    sha256 "843aa328b0bd65550adb0b0d504143ef862baca78d8413a31db35efd9c7a0a4a"
  end
  
  on_arm do
    url "https://github.com/yggdrion/gote/releases/download/v#{version}/gote-macos-arm64.app.zip"
    sha256 "e2d3435695e751224c501e532a647b7e2192bfcf3f23c6bf3e8ecfbeebd4beb8"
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
