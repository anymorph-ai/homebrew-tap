cask "sneaky" do
  arch arm: "arm64"

  version "0.5.16"
  sha256 "7935c8c45c7d7d245c2ab37808c50fe83e29a174d0ee09efff6fed00145b4c4e"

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
