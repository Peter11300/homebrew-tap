cask "lyricsmarquee" do
  arch arm: "arm64", intel: "x64"

  version "2.4.0"
  sha256 arm:   "a99f303be31d624c3e49cd619e4793321ab8431f3e80d2dfe7ddf98c70958443",
         intel: "6caa6b9c43f388b198c555988ed4e376011cb2b0a30abbb0a73116102e1e151c"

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
