cask "tonone" do
  arch arm: "aarch64"

  version "0.3.15"
  sha256 "5ac432d8bd8a8cd99d2b5c1532f9e911d8ae98bc63cb84d700d66c8fcf19ee03"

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
