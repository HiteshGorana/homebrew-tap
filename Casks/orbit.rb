cask "orbit" do
  version "0.1.24"
  sha256 "f6342a386e7744a3b111badc67bbc52a1e4f3af117f0224cd5fb0a5748dd005b"

  url "https://github.com/HiteshGorana/Orbit/releases/download/v#{version}/Orbit.zip"
  name "Orbit"
  desc "Keyboard-driven tiling window manager for macOS"
  homepage "https://github.com/HiteshGorana/Orbit"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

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
