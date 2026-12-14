cask "copilot-runway" do
  version "1.7.0"
  # CI replaces version and sha256 when it copies this file into the tap.
  sha256 "904d702eacd0ec7de929267bfa76a9ff33c0684f1dda5f818148e4c4520e088d"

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
