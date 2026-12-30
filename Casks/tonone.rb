cask "tonone" do
  arch arm: "aarch64"

  version "0.3.19"
  sha256 "d9a1a9a7338829087d1a6db446459cce96e53bffcf80b350645449e9bcdd79aa"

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
