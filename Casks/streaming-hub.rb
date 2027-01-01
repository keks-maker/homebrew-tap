cask "streaming-hub" do
  version "0.20.0"

  on_arm do
    sha256 "483edbd5182f09f9917590282d683de5e3f76a293de4dee102c94ff3af8489e7"

    url "https://github.com/keks-maker/streaming-hub/releases/download/v#{version}/Streaming.Hub-#{version}-mac.zip"
  end
  on_intel do
    sha256 "49584bba068d996ca5bb8f3de0dfd6675a88a8abaaf94f2448361b2ceb4c08c7"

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
