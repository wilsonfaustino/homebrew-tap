cask "copilot-runway" do
  version "1.7.2"
  # CI replaces version and sha256 when it copies this file into the tap.
  sha256 "fa6eb0313d81c11be4bff21826c9b3c7b4471d04439a0b165850ebd16a0f6f0a"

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
