cask "tonone" do
  arch arm: "aarch64"

  version "0.3.42"
  sha256 "ae3928fd8ba839f63ecb224b822749bf0f69f66972ce2f557481896398dc1105"

  url "https://dl.tonone.ai/app/v#{version}/Tonone_#{version}_#{arch}.dmg"
  name "Tonone"
  desc "140 AI specialists on your Mac with autonomous Goals and zero-knowledge remote"
  homepage "https://tonone.ai"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Tonone.app"

  zap trash: [
    "~/Library/Application Support/ai.tonone.desktop",
    "~/Library/Application Support/ai.tonone.desktop.workspaces",
    "~/Library/Caches/ai.tonone.desktop",
    "~/Library/Preferences/ai.tonone.desktop.plist",
  ]
end
