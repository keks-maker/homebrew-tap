cask "streaming-hub" do
  version "0.19.0"

  on_arm do
    sha256 "a23da47d8d89baf9c88fed553be53147b5e241eaf643e15423d1fe5135b9d668"

    url "https://github.com/keks-maker/streaming-hub/releases/download/v#{version}/Streaming.Hub-#{version}-mac.zip"
  end
  on_intel do
    sha256 "e83880ae4aec75c64511021569b1e6809f372092152238b42123f6c89f3b4a61"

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
