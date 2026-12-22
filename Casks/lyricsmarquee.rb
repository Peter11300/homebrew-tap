cask "lyricsmarquee" do
  arch arm: "arm64", intel: "x64"

  version "2.0.0"
  sha256 arm:   "8fb1e123ab12c0647655e9065a6d945397ca5ca59154ee81cfb0a5b31dc02ed9",
         intel: "ed770266a9257758fb1e36643d1c50aceb9147408d007c25cf3e85b984e8d4d5"

  url "https://github.com/Peter11300/LyricsMarquee/releases/download/v#{version}/LyricsMarquee-#{version}-#{arch}.dmg"
  name "LyricsMarquee"
  desc "Floating & full-screen desktop lyrics overlay with automatic YouTube MV sync"
  homepage "https://peter11300.github.io/LyricsMarquee/"

  livecheck do
    url :url
    strategy :github_latest
  end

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
