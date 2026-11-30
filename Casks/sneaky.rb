cask "sneaky" do
  arch arm: "arm64"

  version "0.5.15"
  sha256 "25d8570fd5caaf14df6bb738c31dafbd2cf2e0a43b566225ed0cdf4cd7649da9"

  url "https://github.com/anymorph-ai/sneaky-releases/releases/download/v#{version}/Sneaky-#{version}-darwin-#{arch}.dmg"
  name "Sneaky"
  desc "Stealth agent browser, persistent multi-profile controller, and Chrome-stack HTTP daemon"
  homepage "https://github.com/anymorph-ai/sneaky-releases"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Sneaky.app"
  binary "#{appdir}/Sneaky.app/Contents/Resources/bin/sneaky"

  zap trash: [
    "~/.sneaky",
    "~/Library/Preferences/ai.anymorph.sneaky.plist",
  ]
end
