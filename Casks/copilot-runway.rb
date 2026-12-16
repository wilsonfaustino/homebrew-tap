cask "copilot-runway" do
  version "1.7.1"
  # CI replaces version and sha256 when it copies this file into the tap.
  sha256 "b3e0c2e41e39ab13f3d237387bb6f49daf1f001345819afdc8008122549bc12b"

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
