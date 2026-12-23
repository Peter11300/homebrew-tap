cask "lyricsmarquee" do
  arch arm: "arm64", intel: "x64"

  version "2.3.0"
  sha256 arm:   "3f253c47b3b891ec5a82bf653b105203c6f4fe55fe71dba370f9e05f79b7b5fd",
         intel: "1ec6e4f55ad50093cf4383580cdacc2b4b25d3a04c33cd0377ca1f5cc3d00b9e"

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
