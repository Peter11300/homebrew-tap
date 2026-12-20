cask "lyricsmarquee" do
  arch arm: "arm64", intel: "x64"

  version "1.3.0"
  sha256 arm:   "f39d313681325898607d8c1877b1bae3bc33f9f5fcad15b52afe91a758f847cd",
         intel: "d35332082b4dcdabcb1139f55234d6fc57afc3c3c67f38612c7a54c2fe913c8d"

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
