cask "copilot-runway" do
  version "1.8.0"
  # CI replaces version and sha256 when it copies this file into the tap.
  sha256 "2a7db5e6ec6d0f56802021c6bffea34a704cb9364980098644961c87ad0f8756"

  url "https://github.com/wilsonfaustino/copilot-runway/releases/download/v#{version}/CopilotRunway-#{version}.zip"
  name "Copilot Runway"
  desc "Menu bar app that shows GitHub Copilot credit runway"
  homepage "https://github.com/wilsonfaustino/copilot-runway"

  depends_on macos: :tahoe

  app "CopilotRunway.app"

  zap trash: [
    "~/.config/copilot-runway",
    "~/Library/Preferences/dev.wilsonfaustino.CopilotRunway.plist",
  ]
end
