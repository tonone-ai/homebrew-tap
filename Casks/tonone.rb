cask "tonone" do
  arch arm: "aarch64"

  version "0.3.41"
  sha256 "6546d162f61f850b11e9cd6861eca4d9cff07b95c33c3f40bf2b747316f27a70"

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
