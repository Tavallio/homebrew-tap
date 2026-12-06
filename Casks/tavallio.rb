# frozen_string_literal: true

cask "tavallio" do
  version "0.4.0"
  sha256 "1b1a8763a909edef01979b4ebc8fb25c396c2ad3f9d3028ee285c573e353f8e9"

  url "https://tavallio.ai/downloads/desktop/Tavallio-#{version}-arm64.dmg"
  name "Tavallio"
  desc "Personal AI assistant with app integrations and approval-first safety"
  homepage "https://tavallio.ai/"

  livecheck do
    url "https://tavallio.ai/downloads/desktop/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "Tavallio.app"

  zap trash: [
    "~/Library/Application Support/Tavallio",
    "~/Library/Caches/ai.tavallio.desktop",
    "~/Library/Caches/ai.tavallio.desktop.ShipIt",
    "~/Library/HTTPStorages/ai.tavallio.desktop",
    "~/Library/Preferences/ai.tavallio.desktop.plist",
    "~/Library/Saved Application State/ai.tavallio.desktop.savedState",
  ]
end
