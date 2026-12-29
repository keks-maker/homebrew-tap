cask "streaming-hub" do
  version "0.19.0"

  on_arm do
    sha256 "d74fab552292e9d00341046c81f3ed636a408a9ad52e2fcf041d64aee63f0b68"

    url "https://github.com/keks-maker/streaming-hub/releases/download/v#{version}/Streaming.Hub-#{version}-mac.zip"
  end
  on_intel do
    sha256 "a67f025396c1e6be97fed67aac66c58f57c5b1a8012b4a120057ac55789919c3"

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
