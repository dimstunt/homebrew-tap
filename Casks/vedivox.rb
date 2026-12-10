# Rendered by `make cask` from packaging/homebrew/vedivox.rb.template — edit the
# template, not this file. Lives in the owner's homebrew-tap.
cask "vedivox" do
  version "0.6.1"
  sha256 "b0304d32104b4e73d163a21737326ecda7e35b4ded8123e9f3d6d40bfb30d919"

  url "https://github.com/dimstunt/vedivox/releases/download/v#{version}/Vedivox-#{version}.zip"
  name "Vedivox"
  desc "Meeting recorder with on-device transcription and speaker recognition"
  homepage "https://github.com/dimstunt/vedivox"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself (Sparkle); `brew upgrade` leaves it alone unless --greedy.
  auto_updates true
  # The app needs macOS 14.4; Homebrew can only say "Sonoma or later".
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Vedivox-#{version}/Vedivox.app"
  # Inside the app, so its own updates bring new commands too.
  binary "#{appdir}/Vedivox.app/Contents/Helpers/vedivox"
  binary "#{appdir}/Vedivox.app/Contents/Helpers/vedivox-mcp"

  # Meetings, audio and voice profiles are the user's data: `brew uninstall
  # --zap` must not delete them. Remove them by hand if you mean it:
  #   ~/Library/Application Support/Vedivox
  #   ~/Library/Preferences/com.dimstunt.Vedivox.plist
  zap trash: [
    "~/Library/Caches/com.dimstunt.Vedivox",
    "~/Library/HTTPStorages/com.dimstunt.Vedivox",
    "~/Library/Saved Application State/com.dimstunt.Vedivox.savedState",
  ]

  caveats <<~EOS
    On first launch Vedivox asks for the microphone, screen and system audio
    recording, and (for dictation) Accessibility. Grant them in
    System Settings → Privacy & Security.

    The Claude Code skills are not installed by the cask. They come as a
    plugin; in Claude Code:
      /plugin marketplace add dimstunt/vedivox
      /plugin install vedivox@vedivox
  EOS
end
