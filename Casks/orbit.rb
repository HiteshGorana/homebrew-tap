cask "orbit" do
  version "0.1.28"
  sha256 "1db42ef7d02730aa8de59d3a91c1ecfde114c586bc8451c71f6a9e750ac79aa5"

  url "https://github.com/HiteshGorana/Orbit/releases/download/v#{version}/Orbit.zip"
  name "Orbit"
  desc "Keyboard-driven tiling window manager for macOS"
  homepage "https://github.com/HiteshGorana/Orbit"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Orbit.app"

  zap trash: [
    "~/.config/orbit",
    "~/Library/Application Support/Orbit",
    "~/Library/Caches/local.orbit.manager",
    "~/Library/Preferences/local.orbit.manager.plist",
  ]

  caveats <<~EOS
    Orbit is locally signed and not notarized by Apple.
    If macOS blocks the first launch, open System Settings → Privacy & Security → Open Anyway.
  EOS
end
