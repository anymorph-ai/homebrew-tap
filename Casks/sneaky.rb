cask "sneaky" do
  arch arm: "arm64"

  version "0.5.34"
  sha256 "8ad724ff5fc2aafb29702787b3083d2b98902a44696d9a54707d3d2230b6ecac"

  url "https://github.com/anymorph-ai/sneaky-releases/releases/download/v#{version}/Sneaky-#{version}-darwin-#{arch}.dmg"
  name "Sneaky"
  desc "Stealth agent browser, persistent multi-profile controller, and Chrome-stack HTTP daemon"
  homepage "https://github.com/anymorph-ai/sneaky-releases"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Sneaky.app"
  binary "#{appdir}/Sneaky.app/Contents/Resources/bin/sneaky"

  postflight do
    system_command "#{appdir}/Sneaky.app/Contents/Resources/bin/sneaky",
                   args: ["install", "all", "--if-outdated"],
                   must_succeed: false
  end

  zap trash: [
    "~/.sneaky",
    "~/Library/Preferences/ai.anymorph.sneaky.plist",
  ]
end
