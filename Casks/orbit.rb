cask "orbit" do
  version "0.1.20"
  sha256 "3e2a82720cd8ae2df49df50c1cb03b9b832e36921334fceeb74e83a8342e42b0"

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
