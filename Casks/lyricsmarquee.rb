cask "lyricsmarquee" do
  arch arm: "arm64", intel: "x64"

  version "2.1.0"
  sha256 arm:   "ed51b39e8526d5be5d55bfd5fd582f1cdc1aabd23aeb185ceee644377d6c2ccc",
         intel: "e4a6c408388e1ddb8cb8a6ffcb9362016f2973d9a9cdbbf986e9d8f427a90b80"

  url "https://github.com/Peter11300/LyricsMarquee/releases/download/v#{version}/LyricsMarquee-#{version}-#{arch}.dmg"
  name "LyricsMarquee"
  desc "Floating & full-screen desktop lyrics overlay with automatic YouTube MV sync"
  homepage "https://peter11300.github.io/LyricsMarquee/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "LyricsMarquee.app"

  zap trash: [
    "~/Library/Application Support/lyrics-marquee",
    "~/Library/Preferences/com.lyricsmarquee.app.plist",
    "~/Library/Saved Application State/com.lyricsmarquee.app.savedState",
  ]

  caveats <<~EOS
    For precise browser sync and audio-based YouTube MV alignment on macOS, you can optionally install:
      brew install media-control yt-dlp ffmpeg
  EOS
end
