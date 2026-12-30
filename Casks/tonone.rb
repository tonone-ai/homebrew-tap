cask "tonone" do
  arch arm: "aarch64"

  version "0.3.23"
  sha256 "e9bc6a975f1c6a7c9910c3642ac5968fffb8496d2f63acfa61062b22a7e8a369"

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
