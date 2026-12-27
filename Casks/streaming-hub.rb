cask "streaming-hub" do
  version "0.18.0"

  on_arm do
    sha256 "0ba54939ddb7eeb6ee04fb515fd4507f5e479b70c8dc11aabc613005fcb5b764"

    url "https://github.com/keks-maker/streaming-hub/releases/download/v#{version}/Streaming.Hub-#{version}-mac.zip"
  end
  on_intel do
    sha256 "893fa6c980c926be0c63c365f76cdb556075f3cfa8028e8eb01475dc30c1bf1b"

    url "https://github.com/keks-maker/streaming-hub/releases/download/v#{version}-x64/Streaming.Hub-#{version}-mac-x64.zip"
  end

  name "Streaming Hub"
  desc "Live TV, media libraries, radio, podcasts and streaming services"
  homepage "https://keks-maker.github.io/streaming-hub/"

  # Nur die macOS-arm64-Releases (vX.Y.Z, "Latest"); -x64, -linux, -win und sync-helper-v* werden ignoriert.
  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Streaming Hub.app"

  zap trash: [
    "~/Library/Application Support/Streaming Hub",
    "~/Library/Application Support/streaming-hub",
    "~/Library/Caches/Streaming Hub",
    "~/Library/Logs/Streaming Hub",
    "~/Library/Preferences/com.streaming-hub.app.plist",
    "~/Library/Saved Application State/com.streaming-hub.app.savedState",
  ]
end
