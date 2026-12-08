cask "sneaky" do
  arch arm: "arm64"

  version "0.5.31"
  sha256 "94acfc252d60cebc23d662798e37b5bb1ebace596e94e3d4b618aaf865a14db8"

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
