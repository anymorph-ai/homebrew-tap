cask "sneaky" do
  arch arm: "arm64"

  version "0.5.50"
  sha256 "d70d1cafec2242e6f3c24ebf2dd3d006f15e71c7dee7c804b973db716a3ef85b"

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
